# 自定义图标与服务器部署评分清单

目标：对应 5 分“自定义图标与服务器部署”，保证不是只在本机 localhost 演示。

## 当前已有内容

- 前端存在 `csi-frontend/public/favicon.ico`。
- 根目录已有 `NGINX_CONF_EXAMPLE.conf`。
- 已有部署相关文档：`DEPLOY_CHECKLIST.md`、`LINUX_DEPLOY_GUIDE.md`、`PRODUCTION_REVIEW.md`。
- 后端存在 `application-prod.yml`，数据库地址支持环境变量。
- 前端构建通过，`dist` 可作为 Nginx 静态资源。
- 后端测试通过，可继续执行 `mvn clean package` 生成 JAR。

## 必须补齐

1. 真实服务器访问证据
   - 服务器 IP 或域名。
   - 前端页面截图。
   - `/api` 反向代理可用截图。
   - `/actuator/health` 健康检查截图。

2. 生产环境配置
   - 数据库地址、账号、密码使用环境变量。
   - Redis 地址和密码使用环境变量。
   - JWT 密钥使用环境变量。
   - 不提交真实密码。

3. Nginx 验证
   - Vue history fallback。
   - `/api/` 反向代理到后端。
   - gzip 开启。
   - 静态资源缓存。

4. 图标和品牌
   - favicon 已有，但建议增加统一 Logo。
   - 服务分类图标建议统一风格，不再混用模板图。

## 建议命令

前端构建：
```bash
cd csi-frontend
npm ci
npm run build
```

后端打包：
```bash
cd csi-backend
mvn clean package
java -jar target/csi-backend-0.0.1-SNAPSHOT.jar --spring.profiles.active=prod
```

健康检查：
```bash
curl http://127.0.0.1:8080/actuator/health
```

## 验收表

|项目|当前状态|验收方式|
|-|-|-|
|favicon|已有|浏览器标签显示|
|Logo|部分已有|首页和后台一致|
|前端构建|已通过|`npm run build`|
|后端测试|已通过|`mvn test`|
|Nginx部署|待服务器验证|访问服务器地址|
|API反代|待服务器验证|前端登录和接口请求|
|健康检查|本地可测，服务器待测|`/actuator/health`|
|敏感配置|需最终检查|不提交真实密码|

