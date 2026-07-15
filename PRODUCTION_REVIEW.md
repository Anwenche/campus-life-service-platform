# Production Readiness Review

## Review Scope

本次只做 Linux 生产环境部署兼容性检查，不修改业务功能，不重构代码。

检查对象：

- `csi-frontend`
- `csi-backend`
- `csi-backend/sql`

## Executive Summary

当前项目可以部署到 Linux，但不是“零配置直接上线”状态。前端和后端构建检查已经通过，说明工程本身具备上线基础；但生产部署前必须处理环境变量、Nginx、JWT 密钥、Redis 配置和部署包清理。

推荐结论：

- 本地开发环境：可运行。
- Linux 测试服务器：可以部署，按 `LINUX_DEPLOY_GUIDE.md` 配置即可。
- 真实生产环境：需要先完成“必须修改项”。

## Verification Evidence

| 项目 | 命令或检查 | 结果 |
| --- | --- | --- |
| 前端构建 | `npm run build` | 通过 |
| 前端产物 | `csi-frontend/dist` | 约 5.8 MB，可由 Nginx 部署 |
| 前端 import 大小写 | 自定义脚本检查 `src` 相对 import | 通过，`CASE_IMPORT_OK checked=38` |
| 后端打包 | `mvn clean package` | 通过 |
| 后端测试 | Maven 测试 | 2 个测试，通过 2 个 |
| 后端 JAR | `target/csi-backend-0.0.1-SNAPSHOT.jar` | 约 63 MB，可执行 Spring Boot JAR |
| 数据库编码 | SQL 扫描 | 主脚本与扩展脚本整体使用 `utf8mb4` |

## Current Strengths

1. 前端没有把接口域名写死到业务代码里，统一使用 `/api`，适合 Nginx 反向代理。
2. 前端 history 路由清晰，只需要 Nginx fallback。
3. 后端已存在 `application-prod.yml`，数据库连接支持环境变量。
4. 后端 Maven 打包成功，JAR 可部署。
5. Redis 缓存和限流代码有异常兜底，Redis 出问题时不会把所有业务直接拖死。
6. SQL 主体使用 MySQL、InnoDB、`utf8mb4`，适合 Linux MySQL。

## Must Fix Before Production

### 1. 不要使用默认开发 profile

当前 `application.yaml` 默认：

```yaml
spring:
  profiles:
    active: dev
```

生产必须设置：

```bash
SPRING_PROFILES_ACTIVE=prod
```

否则会使用开发配置，例如 SQL 控制台输出、本地数据库默认值等。

### 2. JWT 密钥必须环境变量化

当前默认 JWT secret 写在配置文件中。生产环境必须使用长随机密钥：

```bash
JWT_SECRET=replace_with_a_long_random_secret_at_least_32_chars
```

建议后续把 `application-prod.yml` 明确改成：

```yaml
jwt:
  secret: ${JWT_SECRET}
```

### 3. Redis 生产配置需要显式化

当前 Redis 可以通过 Spring Boot 环境变量覆盖，但 `application-prod.yml` 没有显式写出来。建议补充：

```yaml
spring:
  data:
    redis:
      host: ${SPRING_DATA_REDIS_HOST:127.0.0.1}
      port: ${SPRING_DATA_REDIS_PORT:6379}
      password: ${SPRING_DATA_REDIS_PASSWORD:}
```

### 4. Nginx 必须配置 history fallback

前端使用 Vue history 路由。没有 fallback 时，刷新 `/login`、`/campus-services` 会 404。

必须配置：

```nginx
location / {
    try_files $uri $uri/ /index.html;
}
```

### 5. Nginx 必须代理 `/api`

生产环境前端通过 `/api` 访问后端，必须配置：

```nginx
location /api/ {
    proxy_pass http://127.0.0.1:8080;
}
```

### 6. 部署包必须清理本地文件

以下内容不应进入生产部署包：

- `node_modules`
- `target`
- `dist` 源目录备份
- `.git`
- `.idea`
- `logs/app.log`
- `file.log`
- `jmeter.log`
- `csi-backend/dump.rdb`
- 临时截图、大文件测试产物

### 7. MySQL 版本需要确认

主 SQL 中部分表使用 `utf8mb4_0900_ai_ci`。这是 MySQL 8 的排序规则。

如果服务器是 MySQL 5.7 或 MariaDB，可能会导入失败，需要统一改为：

```sql
utf8mb4_unicode_ci
```

## Recommended Improvements

### 1. 增加 `.env.example`

用于告诉部署者需要哪些变量，但不提交真实密码。

建议包含：

```bash
SPRING_PROFILES_ACTIVE=prod
CSI_DB_URL=
CSI_DB_USERNAME=
CSI_DB_PASSWORD=
SPRING_DATA_REDIS_HOST=
SPRING_DATA_REDIS_PORT=
SPRING_DATA_REDIS_PASSWORD=
JWT_SECRET=
```

### 2. 完善 `application-prod.yml`

把数据库、Redis、JWT、日志级别都显式写成生产配置，减少部署时猜测。

### 3. 图片兜底本地化

`CampusServiceDetail.vue` 中存在外部图片兜底链接。生产环境建议改成本地静态图片，避免外网访问失败导致页面图片异常。

### 4. 增加 systemd 或 Docker Compose

目前可以手动部署，但为了课堂展示和后续服务器部署，建议增加：

- `deploy/systemd/campus-service-backend.service`
- 或 `docker-compose.yml`

### 5. 日志与上传目录独立

后续如果有上传功能，不要写入项目源码目录。建议：

```text
/data/campus-service/uploads
/data/campus-service/logs
```

并通过配置文件控制。

### 6. 前端包体积后续可优化

Element Plus 和 vendor chunk 较大，但当前不是阻塞项。后续如果追求首屏速度，可以继续做：

- 路由懒加载
- 组件按需加载检查
- 图片懒加载
- gzip/brotli

## Risk Assessment

| 风险 | 等级 | 说明 |
| --- | --- | --- |
| 生产仍使用 dev profile | 高 | 会带来开发日志、本地配置和性能问题。 |
| JWT secret 写在配置文件 | 高 | 生产环境安全风险。 |
| Nginx 未配置 fallback | 高 | 刷新前端路由会 404。 |
| Redis 未正确配置 | 中 | 缓存和限流效果下降，可能出现日志报错。 |
| MySQL 版本不兼容 `utf8mb4_0900_ai_ci` | 中 | 老版本 MySQL/MariaDB 导入可能失败。 |
| 外部图片链接 | 低 | 只影响兜底图片显示。 |

## Final Verdict

### 当前项目是否可以直接部署到 Linux？

可以部署，但不能直接使用本地开发配置上线。必须使用生产环境变量、Nginx 配置和正确的数据库初始化流程。

### 必须修改或配置

1. 设置 `SPRING_PROFILES_ACTIVE=prod`。
2. 设置生产数据库环境变量。
3. 设置 Redis 环境变量。
4. 设置生产 JWT secret。
5. 配置 Nginx 静态资源、`/api` 代理和 history fallback。
6. 清理部署包中的日志、缓存和构建中间产物。
7. 确认 MySQL 版本和字符集兼容。

### 建议优化

1. 增加 `.env.example`。
2. 完善 `application-prod.yml`。
3. 把外部兜底图片本地化。
4. 增加 systemd 或 Docker Compose。
5. 独立配置日志和上传目录。
6. 后续做前端首屏性能优化。
