# Deployment Guide

This guide provides a Linux deployment template. It does not replace environment-specific operations.

## 1. Build Frontend

```bash
cd csi-frontend
npm install
npm run build
```

Deploy `csi-frontend/dist/` through Nginx.

## 2. Build Backend

```bash
cd csi-backend
mvn clean package
```

Run the generated JAR:

```bash
java -jar target/*.jar
```

## 3. Environment Variables

Recommended variables:

```bash
export CSI_DB_URL="jdbc:mysql://127.0.0.1:3306/csi_employee?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai"
export CSI_DB_USERNAME="root"
export CSI_DB_PASSWORD="change-me"
export CSI_REDIS_HOST="127.0.0.1"
export CSI_REDIS_PORT="6379"
```

## 4. Nginx

Template:

```text
deploy/nginx/campus-service.conf
```

## 5. systemd

Template:

```text
deploy/systemd/campus-backend.service
```

## 6. Docker

Templates:

```text
deploy/docker/
```

## Verification

- Frontend can open.
- `/api` reverse proxy works.
- Backend health endpoint works if Actuator is enabled.
- Login and key business flows work.
