<p align="center">
  <img src="branding/logo.svg" width="112" alt="校园便利服务平台 Logo" />
</p>

<h1 align="center">校园便利服务平台</h1>

<p align="center">
  <strong>连接校园需求与服务，让生活更简单。</strong>
</p>

<p align="center">
  <img src="branding/banner.png" alt="校园便利服务平台 GitHub Banner" />
</p>

<p align="center">
  <a href="#-技术栈">技术栈</a> ·
  <a href="#-快速启动">快速启动</a> ·
  <a href="#-主要功能">主要功能</a> ·
  <a href="#-三种角色">角色权限</a> ·
  <a href="#-linux-部署">Linux 部署</a>
</p>

![Java](https://img.shields.io/badge/Java-17-orange?logo=openjdk)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-6DB33F?logo=springboot&logoColor=white)
![Vue3](https://img.shields.io/badge/Vue-3.x-42B883?logo=vuedotjs&logoColor=white)
![Element Plus](https://img.shields.io/badge/Element%20Plus-UI-409EFF)
![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1?logo=mysql&logoColor=white)
![Redis](https://img.shields.io/badge/Redis-cache-DC382D?logo=redis&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue)

> 连接校园需求与服务，让学生、教师和管理员都能更高效地处理校园生活事务。

校园便利服务平台面向高校场景，提供校园服务下单、订单流转、课堂签到、校园通告、社区文章和后台治理能力。项目保留课程要求内容，同时按真实校园服务产品方向整理工程结构，方便团队协作、课程展示和后续部署。

## 📚 目录

- [项目特色](#-项目特色)
- [系统截图](#-系统截图)
- [功能流程图](#-功能流程图)
- [技术栈](#-技术栈)
- [系统架构图](#-系统架构图)
- [数据库 ER 图](#-数据库-er-图)
- [快速启动](#-快速启动)
- [目录结构](#-目录结构)
- [三种角色](#-三种角色)
- [主要功能](#-主要功能)
- [开发环境](#️-开发环境)
- [Linux 部署](#-linux-部署)
- [未来规划](#-未来规划)
- [团队成员](#-团队成员)
- [License](#-license)

## ✨ 项目特色

- 🧑‍🎓 **三种角色**：学生、教师、管理员拥有不同菜单和数据权限。
- 🛒 **校园服务市场**：快递代取、食堂帮买、宿舍报修、二手交易、学习互助等服务。
- 📦 **订单闭环**：发布需求、接单、处理中、完成、评价形成完整流程。
- 📍 **真实课堂签到**：支持课程、签到记录、教师管理和角色化权限。
- 📰 **校园内容运营**：通告、文章、评论内容贴合校园生活。
- ⚙️ **工程化能力**：包含 GitHub 模板、部署模板、团队协作规范和文档目录。

## 📸 系统截图

截图统一放在 `screenshots/`，建议后续补充真实运行截图：

| 首页 | 登录 | 学生端 | 教师端 | 管理员端 |
| --- | --- | --- | --- | --- |
| `screenshots/home.png` | `screenshots/login.png` | `screenshots/student.png` | `screenshots/teacher.png` | `screenshots/admin.png` |

## 🔁 功能流程图

> 占位：后续可将答辩流程图保存为 `screenshots/flow-service-order.png`。

```mermaid
flowchart LR
  Browse["浏览服务"] --> Publish["发布需求"]
  Publish --> Match["接单匹配"]
  Match --> Process["处理中"]
  Process --> Finish["完成服务"]
  Finish --> Review["评价反馈"]
```

## 🧰 技术栈

| 层级 | 技术 |
| --- | --- |
| Web 前端 | Vue 3、TypeScript、Vite、Pinia、Vue Router、Element Plus |
| 后端 | Java 17、Spring Boot 3、MyBatis-Plus、Spring Validation、Spring AOP |
| 数据库 | MySQL、SQL 初始化脚本、迁移脚本、演示数据 |
| 缓存与稳定性 | Redis、Redisson、HikariCP、Actuator、限流与日志 |
| 移动端 | HarmonyOS ArkTS、DevEco Studio |
| 部署 | Nginx、systemd、Docker 模板、Shell 脚本模板 |

## 🧩 系统架构图

```mermaid
flowchart LR
  User["学生 / 教师 / 管理员"] --> Web["Vue3 Web 前端"]
  User --> Harmony["HarmonyOS 移动端"]
  Web --> API["Spring Boot REST API"]
  Harmony --> API
  API --> Auth["JWT 权限校验"]
  API --> Service["业务服务层"]
  Service --> Mapper["MyBatis-Plus Mapper"]
  Mapper --> MySQL["MySQL 数据库"]
  Service --> Redis["Redis 缓存"]
  API --> Monitor["Actuator 监控"]
```

详细设计见 [docs/SYSTEM_ARCHITECTURE.md](docs/SYSTEM_ARCHITECTURE.md)。

## 🗄️ 数据库 ER 图

> 占位：后续可将数据库 ER 图保存为 `screenshots/database-er.png`，数据库说明见 [docs/DATABASE_DESIGN.md](docs/DATABASE_DESIGN.md)。

| 模块 | 主要数据 |
| --- | --- |
| 用户与权限 | 用户、角色、权限、用户角色关系 |
| 校园服务 | 服务分类、服务项目、订单、评价、地址 |
| 内容社区 | 通告、文章、分类、评论 |
| 课堂签到 | 课程、任课教师、选课学生、签到场次、签到记录 |

## 🚀 快速启动

### 1. 启动后端

```bash
cd csi-backend
mvn spring-boot:run
```

后端默认端口：`8080`

### 2. 启动前端

```bash
cd csi-frontend
npm install
npm run dev
```

前端默认地址：`http://127.0.0.1:3000`

### 3. 数据库

SQL 脚本主要保留在 `csi-backend/sql/`。仓库工程化索引见 [database/README.md](database/README.md)。

### 4. HarmonyOS 移动端

使用 DevEco Studio 打开 `MyApplication/`，选择 `entry` 模块和模拟器运行。

## 📁 目录结构

```text
.
├── csi-frontend/        # Vue3 Web 前端
├── csi-backend/         # Spring Boot 后端
├── MyApplication/       # HarmonyOS 移动端
├── database/            # 数据库脚本索引、ER图和迁移说明
├── deploy/              # Nginx、systemd、Docker、Shell 部署模板
├── docs/                # 项目文档、架构、权限、测试和团队协作
├── scripts/             # 构建、运行、清理、发布脚本模板
├── screenshots/         # 展示截图目录
├── .github/             # Issue、PR、安全和支持模板
├── README.md
├── CONTRIBUTING.md
├── CHANGELOG.md
├── LICENSE
└── .gitignore
```

> 说明：当前项目保留 `csi-frontend` 和 `csi-backend` 原目录名，避免移动目录导致老师代码、启动脚本或 IDE 配置失效。

## 👥 三种角色

| 角色 | 定位 | 主要能力 |
| --- | --- | --- |
| 学生 STUDENT | 校园服务使用者 | 浏览服务、发布需求、管理个人订单、参与课程签到 |
| 教师 TEACHER | 课程与服务使用者 | 使用校园服务、管理本人课程、发起签到、查看课程统计 |
| 管理员 ADMIN | 平台治理者 | 管理用户、权限、服务、订单异常、内容和课程治理数据 |

## ✅ 主要功能

- 账号注册、登录、JWT 鉴权
- 校园服务浏览、筛选、详情、发布需求
- 订单创建、接单、处理、完成和评价
- 常用地址、默认地址和历史需求复用
- 校园通告、社区文章、评论
- 课堂签到、签到记录、出勤统计
- 角色权限、后台治理
- Redis 缓存、接口日志和性能文档

## 🛠️ 开发环境

| 工具 | 建议版本 |
| --- | --- |
| JDK | 17+ |
| Maven | 3.8+ |
| Node.js | 18+ |
| MySQL | 8.x |
| Redis | 6.x+ |
| IDE | IntelliJ IDEA、VS Code、DevEco Studio |

## 🐧 Linux 部署

部署模板位于 `deploy/`：

- `deploy/nginx/campus-service.conf`
- `deploy/systemd/campus-backend.service`
- `deploy/docker/Dockerfile.backend`
- `deploy/docker/Dockerfile.frontend`
- `deploy/docker/docker-compose.yml`
- `deploy/shell/deploy-example.sh`

详细说明见 [docs/DEPLOYMENT_GUIDE.md](docs/DEPLOYMENT_GUIDE.md)。

## 🧭 未来规划

- 地图选点、地理围栏可视化和签到距离展示
- AI 智能发布助手
- 更完整的 HarmonyOS 移动端服务下单流程
- 真实支付或模拟支付状态流转
- 自动化测试和线上监控完善

## 🤝 团队成员

| 成员 | 职责 | GitHub |
| --- | --- | --- |
| 待填写 | 待填写 | 待填写 |

团队协作规范见 [CONTRIBUTING.md](CONTRIBUTING.md) 和 [docs/TEAM_DEVELOPMENT_GUIDE.md](docs/TEAM_DEVELOPMENT_GUIDE.md)。

## 📄 License

本项目采用 [MIT License](LICENSE)。课程展示或开源前，请确认图片、字体、演示数据和第三方依赖授权。
