# Linux Deployment Guide

本文档说明如何把校园便利服务平台部署到 Ubuntu/CentOS 服务器。示例以 Nginx + Spring Boot JAR + MySQL + Redis 为准。

## 1. 服务器基础环境

推荐版本：

- Linux：Ubuntu 22.04 / CentOS 8+ / Rocky Linux 9+
- Java：17
- Node.js：20.19+ 或 22.12+
- MySQL：8.0
- Redis：6+
- Nginx：1.20+

Ubuntu 示例：

```bash
sudo apt update
sudo apt install -y openjdk-17-jdk nginx mysql-server redis-server
java -version
mysql --version
redis-server --version
nginx -v
```

Node.js 建议使用 nvm 安装，避免系统源版本过低：

```bash
node -v
npm -v
```

## 2. 数据库初始化

创建数据库：

```bash
mysql -uroot -p
```

```sql
CREATE DATABASE IF NOT EXISTS csi_employee
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'campus_user'@'%' IDENTIFIED BY 'change_this_password';
GRANT ALL PRIVILEGES ON csi_employee.* TO 'campus_user'@'%';
FLUSH PRIVILEGES;
```

导入主 SQL：

```bash
cd /opt/campus-service/csi-backend
mysql -ucampus_user -p csi_employee < sql/csi_employee.sql
```

如果需要导入扩展数据，应在主 SQL 之后按老师代码或项目说明导入，例如：

```bash
mysql -ucampus_user -p csi_employee < sql/campus_service_extension.sql
mysql -ucampus_user -p csi_employee < sql/campus_service_user_extension.sql
mysql -ucampus_user -p csi_employee < sql/permission_extension.sql
mysql -ucampus_user -p csi_employee < sql/course_attendance_role_refactor.sql
mysql -ucampus_user -p csi_employee < sql/campus_content_replacement.sql
```

注意：部分脚本包含 `USE csi_employee;`，如果生产数据库名不是 `csi_employee`，需要先统一调整脚本或保持数据库名一致。

## 3. 后端部署

打包：

```bash
cd /opt/campus-service/csi-backend
mvn clean package
```

复制 JAR：

```bash
sudo mkdir -p /opt/campus-service/backend
sudo cp target/csi-backend-0.0.1-SNAPSHOT.jar /opt/campus-service/backend/app.jar
```

生产环境变量示例：

```bash
export SPRING_PROFILES_ACTIVE=prod
export SERVER_PORT=8080
export CSI_DB_URL='jdbc:mysql://127.0.0.1:3306/csi_employee?useSSL=false&serverTimezone=Asia/Shanghai&useUnicode=true&characterEncoding=UTF-8'
export CSI_DB_USERNAME='campus_user'
export CSI_DB_PASSWORD='change_this_password'
export SPRING_DATA_REDIS_HOST='127.0.0.1'
export SPRING_DATA_REDIS_PORT='6379'
export SPRING_DATA_REDIS_PASSWORD=''
export JWT_SECRET='replace_with_a_long_random_secret_at_least_32_chars'
```

启动：

```bash
java -jar /opt/campus-service/backend/app.jar
```

检查：

```bash
curl http://127.0.0.1:8080/actuator/health
```

## 4. systemd 后台运行示例

创建服务文件：

```bash
sudo nano /etc/systemd/system/campus-service-backend.service
```

写入：

```ini
[Unit]
Description=Campus Service Backend
After=network.target mysql.service redis-server.service

[Service]
User=www-data
WorkingDirectory=/opt/campus-service/backend
Environment=SPRING_PROFILES_ACTIVE=prod
Environment=SERVER_PORT=8080
Environment=CSI_DB_URL=jdbc:mysql://127.0.0.1:3306/csi_employee?useSSL=false&serverTimezone=Asia/Shanghai&useUnicode=true&characterEncoding=UTF-8
Environment=CSI_DB_USERNAME=campus_user
Environment=CSI_DB_PASSWORD=change_this_password
Environment=SPRING_DATA_REDIS_HOST=127.0.0.1
Environment=SPRING_DATA_REDIS_PORT=6379
Environment=SPRING_DATA_REDIS_PASSWORD=
Environment=JWT_SECRET=replace_with_a_long_random_secret_at_least_32_chars
ExecStart=/usr/bin/java -jar /opt/campus-service/backend/app.jar
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```

启动：

```bash
sudo systemctl daemon-reload
sudo systemctl enable campus-service-backend
sudo systemctl start campus-service-backend
sudo systemctl status campus-service-backend
```

查看日志：

```bash
journalctl -u campus-service-backend -f
```

## 5. 前端部署

构建：

```bash
cd /opt/campus-service/csi-frontend
npm ci
npm run build
```

发布到 Nginx 目录：

```bash
sudo mkdir -p /var/www/campus-service
sudo rsync -a --delete dist/ /var/www/campus-service/
```

配置 Nginx：

```bash
sudo cp NGINX_CONF_EXAMPLE.conf /etc/nginx/conf.d/campus-service.conf
sudo nginx -t
sudo systemctl reload nginx
```

访问：

```text
http://服务器IP/
```

## 6. 部署目录建议

```text
/opt/campus-service/
├── backend/
│   └── app.jar
├── csi-backend/
│   └── sql/
└── csi-frontend/
    └── dist/

/var/www/campus-service/
└── 前端 dist 静态文件

/data/campus-service/
├── uploads/
└── logs/
```

## 7. 上线后检查

```bash
curl http://127.0.0.1:8080/actuator/health
curl http://127.0.0.1:8080/actuator/metrics
curl http://服务器IP/
```

浏览器检查：

1. 首页能打开。
2. 刷新 `/login`、`/campus-services` 等前端路由不会 404。
3. 登录接口能正常请求 `/api/...`。
4. 文章、通告、校园服务图片能正常加载。
5. 订单、签到、文章、通告页面无接口报错。

## 8. 常见问题

### 刷新页面 404

原因：Vue history 路由需要 Nginx fallback。

处理：确认 Nginx 中有：

```nginx
try_files $uri $uri/ /index.html;
```

### 前端接口 404

原因：Nginx 没有把 `/api` 转发到后端。

处理：确认 Nginx `/api/` location 配置正确，后端 8080 正在运行。

### 后端启动连不上数据库

检查：

```bash
echo $CSI_DB_URL
echo $CSI_DB_USERNAME
mysql -ucampus_user -p csi_employee
```

### 后端启动后 Redis 报错

检查：

```bash
redis-cli ping
echo $SPRING_DATA_REDIS_HOST
```

当前项目有 Redis 异常降级逻辑，但生产环境仍建议正常部署 Redis。
