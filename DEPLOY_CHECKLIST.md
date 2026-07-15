# Linux Production Deployment Checklist

本清单用于校园便利服务平台部署到 Ubuntu/CentOS 等 Linux 服务器前检查。检查范围为当前主项目：

- 前端：`csi-frontend`
- 后端：`csi-backend`
- 数据库脚本：`csi-backend/sql`

## 结论

当前项目具备部署到 Linux 的基础条件：前端可以构建出 `dist`，后端可以打包出可运行 JAR，数据库脚本整体使用 MySQL 与 `utf8mb4`。但不能直接把本地开发配置搬到服务器就运行，必须补齐生产环境变量、Nginx 配置、数据库/Redis 配置和部署目录清理。

## 前端检查

| 检查项 | 结果 | 说明 |
| --- | --- | --- |
| 是否写死 `localhost` 或 `127.0.0.1` | 通过，有说明 | `csi-frontend/vite.config.ts` 中 `/api` 代理到 `http://localhost:8080`，仅用于本地开发。生产环境前端请求使用 `/api`，由 Nginx 反向代理到后端。 |
| 是否存在 Windows/Mac 绝对路径 | 通过 | 当前前端源码未发现 `/Users/...`、`C:\...` 等本机路径。 |
| import 文件大小写 | 通过 | 已执行脚本检查 `src` 下相对 import，结果：`CASE_IMPORT_OK checked=38`。 |
| `npm run build` | 通过 | 构建成功。 |
| `dist` 是否可由 Nginx 部署 | 通过 | `dist` 约 5.8 MB，可复制到 Nginx 静态目录。 |
| 路由刷新 | 需要 Nginx 配置 | 前端使用 `createWebHistory`，Nginx 必须配置 `try_files $uri $uri/ /index.html;`。 |
| 图片资源路径 | 基本通过 | 本地图片会进入 `dist`。仍建议把 `CampusServiceDetail.vue` 中的外部兜底图片本地化，避免服务器无法访问外链时图片失效。 |

## 后端检查

| 检查项 | 结果 | 说明 |
| --- | --- | --- |
| `application.yml` 是否支持环境变量 | 部分支持 | `application-prod.yml` 已支持数据库环境变量，但 Redis 与 JWT 建议显式加入生产环境变量配置。 |
| 数据库地址是否可配置 | 通过 | 生产环境可通过 `CSI_DB_URL`、`CSI_DB_USERNAME`、`CSI_DB_PASSWORD` 配置。 |
| Redis 地址是否可配置 | 可配置但建议增强 | Spring Boot 可通过 `SPRING_DATA_REDIS_HOST`、`SPRING_DATA_REDIS_PORT`、`SPRING_DATA_REDIS_PASSWORD` 覆盖；建议写入 `application-prod.yml`，更清楚。 |
| 是否存在硬编码路径 | 通过 | 后端源码与资源目录未发现本地绝对路径。 |
| 是否存在 Windows 文件分隔符 | 通过 | 未发现必须依赖 Windows 路径的代码。 |
| `mvn clean package` | 通过 | 打包成功，测试 2 个，通过 2 个。 |
| JAR 是否可直接运行 | 通过，需生产配置 | 已生成 Spring Boot 可执行 JAR，运行时需要 Java 17 与生产环境变量。 |

## 数据库检查

| 检查项 | 结果 | 说明 |
| --- | --- | --- |
| SQL 是否兼容 Linux MySQL | 基本通过 | SQL 使用 MySQL 语法，Linux MySQL 可执行。 |
| 表名大小写 | 需保持一致 | Linux MySQL 可能区分表名大小写。当前脚本表名整体为小写下划线风格，风险较低。 |
| 编码 | 基本通过 | 主 SQL 使用 `utf8mb4`。部分表使用 `utf8mb4_0900_ai_ci`，如果服务器是 MySQL 8 正常；如果是 MySQL 5.7 或 MariaDB，需改为 `utf8mb4_unicode_ci`。 |
| 初始化 SQL 是否可执行 | 需按顺序执行 | `csi_employee.sql` 为主初始化脚本，扩展脚本依赖主库和主表，应在主脚本之后执行。 |

## Redis 检查

| 检查项 | 结果 | 说明 |
| --- | --- | --- |
| Redis 异常是否降级 | 基本通过 | 缓存服务和限流服务有异常兜底逻辑，Redis 异常时可以降级到 MySQL 或本地限流。 |
| 是否允许完全关闭缓存 | 需改进 | 当前没有清晰的 `cache.enabled=false` 开关。生产建议部署 Redis；如果要允许无 Redis 运行，需要增加显式配置。 |

## Linux 兼容检查

| 检查项 | 结果 | 说明 |
| --- | --- | --- |
| 文件大小写 | 通过 | 前端 import 大小写检查通过。 |
| 文件权限 | 需部署时设置 | Linux 上 JAR、Nginx 静态目录、日志目录需要由运行用户可读写。 |
| shell 脚本 | 无核心依赖 | 当前部署不依赖项目内 shell 脚本。 |
| 日志目录 | 需清理和配置 | 本地存在 `logs/app.log`、`jmeter.log`、`file.log` 等，不应进入生产包。 |
| 上传目录 | 需确认 | 若后续加入上传功能，应使用可配置目录，例如 `/data/campus-service/uploads`。 |
| 临时文件目录 | 需确认 | 临时文件应使用系统临时目录或可配置目录，不要写入源码目录。 |

## 安全检查

| 检查项 | 结果 | 说明 |
| --- | --- | --- |
| 数据库密码 | 需处理 | 测试和开发配置中有本地数据库账号密码示例，生产必须使用环境变量。 |
| Redis 密码 | 需处理 | 生产 Redis 密码应通过环境变量配置。 |
| JWT 密钥 | 必须修改 | 当前默认 JWT secret 写在配置文件中，生产必须改为环境变量。 |
| `.env` 或生产配置 | 建议增加 | 建议提供 `.env.example` 或更完整的 `application-prod.yml`，真实 `.env` 不提交。 |

## 部署前必须完成

1. 使用 `prod` profile 启动后端，不要使用默认 `dev` profile。
2. 配置生产数据库、Redis、JWT 密钥环境变量。
3. 配置 Nginx 静态资源、`/api` 反向代理和前端 history fallback。
4. 不要把 `node_modules`、`target`、`dist` 源目录、日志文件、`dump.rdb`、JMeter 日志上传到生产服务器。
5. 在 Linux MySQL 中确认字符集为 `utf8mb4`，并按顺序导入 SQL。
6. 使用 Java 17 运行后端 JAR。

## 建议优化

1. 把外部兜底图片改成本地图片。
2. 在 `application-prod.yml` 中显式增加 Redis 和 JWT 环境变量写法。
3. 增加 `.env.example`，只提交变量名，不提交真实密码。
4. 增加 systemd 或 Docker Compose 部署文件。
5. 增加上传目录、日志目录配置项，避免写入项目源码目录。
6. 对生产构建后的前端静态资源开启 gzip 与长期缓存。
