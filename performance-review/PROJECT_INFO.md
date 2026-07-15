# 校园便利服务平台项目说明

## 1. 项目定位

本项目是在 CSI 员工之家课程代码基础上扩展出来的校园便利服务平台。系统保留老师要求的登录、通告、文章、考勤签到、部门/员工管理等基础模块，同时增加校园服务相关功能，用来模拟学生注册后发布需求、选择服务、提交订单、处理订单和评价服务的完整流程。

未登录用户只能浏览平台介绍和入口；登录后才能使用校园服务、订单、地址、文章、通告、考勤等具体功能。

## 2. 技术栈

### Web 前端

- Vue 3
- TypeScript
- Vite
- Vue Router
- Pinia
- Axios
- Element Plus
- Lucide Vue 图标

### 后端

- Java 17
- Spring Boot 3.3.1
- Spring MVC
- Spring Validation
- Spring AOP
- MyBatis-Plus 3.5.7
- MySQL Connector/J
- HikariCP 数据库连接池
- JWT 登录认证
- Knife4j / OpenAPI 接口文档

### 数据库

- MySQL
- 默认数据库名：`csi_employee`
- SQL 文件位于：`csi-backend/sql`

## 3. 目录结构

```text
campus-service-performance-review/
├── PROJECT_INFO.md
├── PERFORMANCE_BASELINE.md
├── csi-frontend/
│   ├── index.html
│   ├── package.json
│   ├── package-lock.json
│   ├── vite.config.ts
│   ├── tsconfig.json
│   ├── tsconfig.app.json
│   ├── tsconfig.node.json
│   └── src/
│       ├── api/
│       ├── assets/
│       ├── router/
│       ├── stores/
│       ├── utils/
│       └── views/
└── csi-backend/
    ├── pom.xml
    ├── sql/
    └── src/
        └── main/
            ├── java/com/anwenche/csi/
            │   ├── config/
            │   ├── controller/
            │   ├── dto/
            │   ├── entity/
            │   ├── mapper/
            │   ├── service/
            │   └── util/
            └── resources/
```

## 4. 启动方式

### 4.1 数据库

1. 启动 MySQL。
2. 创建数据库：

```sql
CREATE DATABASE csi_employee DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

3. 按顺序导入 `csi-backend/sql` 里的 SQL 文件。建议先导入基础表和数据，再导入扩展功能：

```text
csi_employee.sql
adjust_employee_department_positions.sql
permission_extension.sql
campus_service_extension.sql
campus_service_user_extension.sql
refresh_attendance_records_for_all_employees.sql
```

4. 检查 `csi-backend/src/main/resources/application-dev.yml`，确认 MySQL 用户名和密码和本机一致。

### 4.2 后端

进入后端目录：

```bash
cd csi-backend
mvn spring-boot:run
```

默认端口：

```text
http://localhost:8080
```

如果 Knife4j 已启用，可访问：

```text
http://localhost:8080/doc.html
```

### 4.3 前端

进入前端目录：

```bash
cd csi-frontend
npm install
npm run dev
```

默认访问：

```text
http://127.0.0.1:3000
```

生产构建检查：

```bash
npm run build
```

## 5. 已实现功能模块

- 注册前首页：展示校园便利服务平台介绍、登录/注册入口、服务能力和流程。
- 用户注册与登录：注册普通学生账号，登录后进入系统。
- JWT 认证：前端请求自动带 Token，后端拦截校验。
- 权限控制：管理员和普通用户看到的菜单、页面权限不同。
- 员工/用户管理：支持分页、搜索、部门筛选、状态切换、批量删除等。
- 部门管理：支持部门分页、搜索、人数统计，并能查看部门下人员。
- 通知通告：支持公告列表、详情、新建、编辑、发布。
- 社区文章：支持文章列表、热门文章、详情、评论、发布和点赞。
- 考勤签到：支持当前用户签到、签退、考勤记录和本月统计。
- 校园服务：支持跑腿、报修、代办、二手交易、学习互助等服务类型。
- 服务订单：支持创建订单、查看订单、状态流转和订单统计。
- 地址管理：支持维护校园地址、默认地址设置。
- 服务评价：支持对完成的服务进行评价。

## 6. 当前已知问题

- 前端使用 Element Plus，构建产物中 Element Plus 相关 CSS 和 JS 体积较大，后续可做按需引入和进一步拆包。
- 首页存在外部图片资源，首屏速度会受网络影响，后续建议改为本地压缩图或稳定 CDN。
- 部分搜索使用 `LIKE` 模糊查询，数据量变大后可能需要全文索引或更精确的组合索引。
- 评论按文章查询接口存在一次性返回列表的情况，评论量大时建议分页。
- 订单统计当前通过多次 `selectCount` 计算，数据量大或并发高时建议聚合 SQL、缓存或定时统计表。
- 当前项目没有发现 Dockerfile、docker-compose.yml、nginx 配置文件，后续部署时可补充。
- 当前仍是课程项目结构，部分 Controller 中直接调用 Mapper，后续工程化优化可把复杂业务进一步下沉到 Service 层。

## 7. 本次静态检查结果

```text
前端：npm run build 通过
后端：mvn -q -DskipTests compile 通过
```
