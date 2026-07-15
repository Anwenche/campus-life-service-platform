# 校园便利服务平台项目说明（给 GPT 看的上下文）

## 1. 我现在想让你帮我什么

我正在做一个课程项目，主题准备从老师原来的 CSI 员工之家，扩展成“校园便利服务平台”。

我希望你先理解我现在的项目现状，然后帮我从产品设计、功能规划、代码结构、数据库设计、性能、展示答辩几个角度出主意，让这个平台看起来更完整、更专业、更容易得分。

请注意：老师还会继续发代码，所以建议要尽量兼容现有代码，不要完全推翻重做。更适合给我低耦合、逐步扩展、容易接入老师后续代码的方案。

## 2. 老师/课程大概要求

最终需要提交和展示的内容包括：

- 后端项目
- Web 前端项目
- 鸿蒙移动端项目
- 数据库脚本
- 说明文档
- 能正常启动、登录、演示功能

老师已经讲过或项目里已有的基础功能包括：

- 后端启动
- 前端启动
- 登录
- 员工/用户管理
- 部门管理
- 通知公告
- 社区文章
- 考勤/签到
- Knife4j 或接口文档
- 权限控制

我想在这个基础上扩展为校园便利服务平台，方向参考美团一类生活服务平台，但要贴近校园场景。

## 3. 我想做的平台方向

平台定位：

> 面向校园师生的一站式便利服务平台。

核心思路：

- 注册前：只能看平台介绍、热门服务、流程说明。
- 注册后：才能使用真实服务，例如下单、查看订单、维护地址、签到等。
- 管理员：可以维护服务、用户、部门、权限、通告、文章、订单。
- 普通学生：可以浏览服务、下单、查看自己的订单、评价服务。
- 服务人员：可以接单、处理订单。

希望它看起来像一个“校园版美团/校园生活服务平台”，而不是单纯的员工管理系统。

## 4. 当前已经做出来的功能

### 4.1 基础管理类功能

- 登录
- 用户/员工管理
- 部门管理
- 部门人数统计
- 点击部门人数可以查看该部门人员
- 角色/权限管理
- 普通用户和管理员登录后权限不同
- 通知公告列表、详情、管理
- 社区文章列表、详情、编辑
- 考勤统计、考勤记录

### 4.2 校园便利服务扩展

已经初步加入：

- 校园服务列表
- 校园服务详情
- 校园订单列表
- 校园服务订单状态
- 常用地址管理
- 服务评价
- 服务分类示例：
  - 快递到寝
  - 食堂帮买
  - 宿舍报修
  - 二手交易登记
  - 课堂签到协助

### 4.3 注册前/注册后入口

最近新增：

- 公开首页 `/`
  - 未登录用户可以看平台介绍
  - 文案偏校园生活服务平台
  - 展示热门服务、平台能力、业务流程
- 注册页 `/register`
  - 可以注册普通学生账号
  - 注册成功后自动登录
- 登录页 `/login`
- 路由守卫
  - 未登录访问业务页面会跳转登录
  - 已登录访问 `/`、`/login`、`/register` 会跳到系统首页

## 5. 当前技术栈

### 后端

- Java 17
- Spring Boot 3
- Spring MVC
- MyBatis-Plus
- MySQL
- JWT 登录认证
- Knife4j / OpenAPI 接口文档
- Lombok
- 全局异常处理
- 拦截器
- AOP 前置日志
- 定时任务配置

### Web 前端

- Vue 3
- TypeScript
- Vite
- Pinia
- Vue Router
- Element Plus
- Axios

### 移动端

- HarmonyOS / DevEco Studio
- ArkTS / ETS
- 老师还在继续发鸿蒙代码，目前已有登录、个人名片、列表、Tabs、Navigation、文章等内容

## 6. 当前项目结构

主要目录：

```text
csi-backend/
  src/main/java/com/anwenche/csi/
    config/        配置、异常、拦截器、日志、权限拦截等
    controller/    后端接口
    dto/           请求和响应对象
    entity/        数据库实体
    mapper/        MyBatis-Plus Mapper
    service/       业务接口
    service/impl/  业务实现
    util/          JWT、登录用户上下文等工具
  sql/             数据库脚本

csi-frontend/
  src/
    api/           前端接口封装
    router/        路由和登录权限控制
    stores/        Pinia 用户状态
    utils/         Axios 请求封装
    views/         页面

MyApplication/
  鸿蒙移动端项目
```

## 7. 重点源码文件

### 后端重点

- `csi-backend/src/main/java/com/anwenche/csi/controller/AuthController.java`
  - 登录和注册接口
- `csi-backend/src/main/java/com/anwenche/csi/service/impl/EmployeeServiceImpl.java`
  - 登录、注册、用户查询逻辑
- `csi-backend/src/main/java/com/anwenche/csi/service/PermissionService.java`
  - 角色权限相关逻辑
- `csi-backend/src/main/java/com/anwenche/csi/controller/CampusServiceController.java`
  - 校园服务接口
- `csi-backend/src/main/java/com/anwenche/csi/controller/CampusServiceOrderController.java`
  - 校园订单接口
- `csi-backend/src/main/java/com/anwenche/csi/controller/CampusAddressController.java`
  - 常用地址接口
- `csi-backend/src/main/java/com/anwenche/csi/controller/DepartmentController.java`
  - 部门列表、部门人数、部门员工查询

### 前端重点

- `csi-frontend/src/views/PublicHome.vue`
  - 注册前公开首页
- `csi-frontend/src/views/Register.vue`
  - 注册页
- `csi-frontend/src/views/Login.vue`
  - 登录页
- `csi-frontend/src/views/Home.vue`
  - 登录后的首页
- `csi-frontend/src/views/CampusService.vue`
  - 校园服务大厅
- `csi-frontend/src/views/CampusServiceDetail.vue`
  - 服务详情和下单
- `csi-frontend/src/views/CampusOrderList.vue`
  - 订单列表
- `csi-frontend/src/views/CampusAddress.vue`
  - 常用地址管理
- `csi-frontend/src/router/index.ts`
  - 路由守卫
- `csi-frontend/src/stores/user.ts`
  - 登录状态、角色、权限

### SQL 重点

- `csi-backend/sql/csi_employee.sql`
  - 老师基础员工之家数据
- `csi-backend/sql/permission_extension.sql`
  - 角色权限扩展
- `csi-backend/sql/campus_service_extension.sql`
  - 校园服务、订单、评价等扩展
- `csi-backend/sql/campus_service_user_extension.sql`
  - 校园服务用户/地址相关扩展

## 8. 当前验证情况

最近检查过：

- 后端 `mvn -q -DskipTests compile` 可以通过
- 前端 `npm run build` 可以通过
- 注册接口可以成功返回 token 和普通学生权限
- 前端公开页、登录页、注册页都可以访问

本地地址通常是：

- 后端：`http://127.0.0.1:8080`
- 前端：`http://127.0.0.1:3000`
- 前端公开首页：`http://127.0.0.1:3000/`

## 9. 我最希望你帮我分析的问题

请你重点帮我看：

1. 这个平台现在还像不像“员工之家”？要怎么进一步改成真正的校园便利服务平台？
2. 现在已有功能里，哪些最适合展示给老师？
3. 还应该补哪些功能，投入少但加分明显？
4. 数据库表设计是否合理，尤其是服务、订单、评价、权限这几块。
5. 后端接口怎么写更专业、更高性能？
6. 前端页面怎么调整更像真实产品，而不是课程 demo？
7. 注册前/注册后的功能差异还可以怎么做得更明显？
8. 普通学生、服务人员、管理员三个角色应该怎么设计权限？
9. 鸿蒙移动端应该优先接哪些功能，才能和 Web 前端、后端形成闭环？
10. 如果展示答辩，应该用什么演示流程最容易让老师认可？

## 10. 我希望得到的建议风格

请不要只说空话，比如“优化 UI”“提高性能”。

我更需要：

- 具体该加什么页面
- 具体该加什么数据库表或字段
- 具体接口怎么设计
- 哪些文件应该改
- 哪些功能先做、哪些后做
- 哪些功能适合作为加分项
- 哪些地方可能会被老师问到
- 哪些代码质量点能说明项目比较专业

如果你发现现有代码里有明显问题，也请指出来，但建议要尽量保持和老师后续代码兼容。
