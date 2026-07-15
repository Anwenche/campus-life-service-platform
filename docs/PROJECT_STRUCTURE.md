# Project Structure

本文档说明当前仓库目录职责。为了不影响老师代码和本地运行，本轮不移动已有 `csi-frontend`、`csi-backend` 和 `MyApplication` 目录。

## Root

```text
.
├── csi-frontend/        # Web 前端
├── csi-backend/         # 后端服务
├── MyApplication/       # HarmonyOS 移动端
├── database/            # 数据库脚本索引和迁移说明
├── deploy/              # 部署模板
├── docs/                # 工程文档
├── scripts/             # 辅助脚本模板
├── screenshots/         # 演示截图
└── .github/             # GitHub 协作模板
```

## Frontend

`csi-frontend/` 包含 Vue3、Vite、Element Plus 前端工程。

重点目录：

- `src/api/`：接口调用封装
- `src/views/`：页面
- `src/components/`：可复用组件
- `src/styles/`：全局样式与设计变量
- `public/`：静态资源

## Backend

`csi-backend/` 包含 Spring Boot 后端工程。

重点目录：

- `src/main/java/`：后端源码
- `src/main/resources/`：配置文件和静态资源
- `src/test/`：测试
- `sql/`：数据库脚本

## Mobile

`MyApplication/` 为 HarmonyOS ArkTS 项目。

## Documentation

`docs/` 存放架构、部署、权限、API、测试和团队协作文档。

## Deployment

`deploy/` 只放部署模板，不直接执行部署。
