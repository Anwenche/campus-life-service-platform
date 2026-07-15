# 校园服务平台评分缺口审计

审计时间：2026-07-15

审计原则：本文件只记录当前项目可见证据和待验证缺口，不伪造 Git、测试、性能或团队协作数据。

## 总览

当前项目已经从早期 CSI 员工之家扩展为校园便利服务平台，包含 Web 前端、Spring Boot 后端、MySQL 脚本、Redis 缓存、权限、订单、文章、通告、课堂签到和 HarmonyOS 移动端雏形。当前最大得分风险不是“没有功能”，而是：业务闭环需要逐条验收、Git 协作证据不足、地图/AI/真实服务器部署还没有形成可演示闭环。

静态审计预计当前得分：约 63/100。

如果 P0/P1 事项完成并形成演示证据，预计可提升到 78-85 分区间；地图和 AI 做成真实可演示功能后，才有机会冲更高。

## 1. 项目选题与需求分析，5分

满分要求：选题贴近真实场景，角色清晰，需求边界明确，有用户痛点、业务流程和数据对象说明。

当前已经具备：
- 项目定位为校园便利服务平台，覆盖校园服务、订单、文章、通告、课堂签到。
- 三类核心角色：学生、教师、管理员。
- 服务类型覆盖快递代取、食堂帮买、宿舍报修、二手交易、学习互助等。

证据位置：
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/src/views/PublicHome.vue`
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/src/views/Layout.vue`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/controller/CampusServiceOrderController.java`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/controller/CourseAttendanceController.java`

缺失内容：
- 缺少一份面向老师的需求分析文档，系统性说明角色、痛点、用例和边界。
- 仍有底层类名保留 `Employee`、`Department`，虽然展示层已经校园化，但答辩时需要说明兼容原因。

预计当前得分：4/5。

最值得做的改进：
- 新增 `docs/REQUIREMENTS.md`，用校园用户故事描述功能。
- 准备一张业务流程图：游客浏览、注册登录、发布需求、接单处理、评价、课堂签到。

修改风险：低，仅文档和展示层整理。

验收方法：
- 老师能在 3 分钟内看懂项目服务对象、角色权限和核心业务闭环。

## 2. 功能完整与稳定性，30分

满分要求：核心功能完整、流程闭环、权限正确、异常可控、页面刷新和网络失败能处理，后端接口稳定。

当前已经具备：
- 注册、登录、JWT 鉴权。
- 游客可浏览首页、服务、通告、文章，注册后使用订单和签到能力。
- 校园服务订单分页、发布上下文、地址选择、订单状态、评价。
- 常用地址、默认地址、最近订单复用。
- 课程、选课、教师发起签到、学生签到、申诉、签到记录。
- Redis 缓存、限流、Actuator、性能日志、Redisson 配置。
- 当前基线：`csi-frontend` 执行 `npm run build` 通过；`csi-backend` 执行 `mvn test` 通过，6 个测试通过。

证据位置：
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/src/components/ServicePublishDialog.vue`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/controller/CampusAddressController.java`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/controller/CampusServiceOrderController.java`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/service/CourseAttendanceService.java`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/test/java/com/anwenche/csi/GeoDistanceServiceTests.java`

缺失内容：
- 没有完整的端到端流程测试记录。
- 地理定位签到依赖浏览器定位权限，现场演示需要准备可用坐标和备选方案。
- Redis 失败降级需要实测记录。
- 登录过期、重复提交、空数据、网络失败等状态需要系统性验收。
- HarmonyOS 端不是完整校园服务移动端，还需确认是否只作为课程阶段功能展示。

预计当前得分：23/30。

最值得做的改进：
- 按 `CORE_FLOW_TEST_PLAN.md` 逐条录屏或截图。
- 增加最小 E2E 测试或接口脚本，至少覆盖注册登录、下单、订单状态、评价、签到权限。

修改风险：中。流程测试可能发现真实 Bug，需要小步修复。

验收方法：
- 使用学生、教师、管理员三个账号完成核心演示流程。
- 后端对越权访问返回 403，而不是只靠前端隐藏按钮。

## 3. 界面与用户体验，20分

满分要求：界面统一、产品感强、交互成本低、响应式可用、状态反馈完整，移动端适配清楚。

当前已经具备：
- 前端有统一设计 token 和设计系统 CSS。
- 首页、登录、服务列表、发布需求弹窗已经向校园服务平台风格调整。
- 文章图片资源已本地化到 `public/images/articles/`。
- 发布需求支持地址选择、电话自动填充、服务类型动态表单、确认页和成功反馈。

证据位置：
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/src/styles/design-tokens.css`
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/src/styles/design-system.css`
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/src/views/PublicHome.vue`
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/src/components/ServicePublishDialog.vue`
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/public/images/articles/`

缺失内容：
- 部分服务图片仍偏插画化，不是全部真实摄影。
- 移动端响应式和 HarmonyOS 真实适配缺少最终验收记录。
- Skeleton、空状态、错误状态覆盖还需要逐页确认。

预计当前得分：15/20。

最值得做的改进：
- 逐页做 UI 验收截图：游客首页、登录后首页、服务列表、发布需求、我的订单、文章、通告、签到。
- 补齐服务图片真实化、移动端断点和空状态。

修改风险：中。视觉修改容易影响布局，需要构建和截图验证。

验收方法：
- 桌面和移动宽度都能正常浏览，按钮不重叠，关键流程不需要反复手输。

## 4. 展示与团队协作、Git日志，15分

满分要求：GitHub 仓库规范，团队成员用真实账号协作，有 Issue、分支、PR、Review、Commit 和测试证据。

当前已经具备：
- 当前仓库是 Git 仓库。
- 本轮新增协作规范、Issue 模板、PR 模板、分工证据表。

证据位置：
- `git log --oneline -n 20` 当前只显示一个初始提交：`Initial Java course examples`。
- `/Users/anwenchebd0419/Documents/New project 2/CONTRIBUTING.md`
- `/Users/anwenchebd0419/Documents/New project 2/docs/GIT_WORKFLOW.md`
- `/Users/anwenchebd0419/Documents/New project 2/docs/TEAMWORK_EVIDENCE.md`

缺失内容：
- 当前没有可证明团队长期协作的真实 Git 历史。
- 没有真实 GitHub Issue、PR、多人 Review 证据。
- 不能伪造历史提交或冒充其他成员。

预计当前得分：4/15。

最值得做的改进：
- 从今天开始用真实 GitHub 流程补证据：Issue -> feature 分支 -> PR -> Review -> Merge。
- 每个人用自己的 GitHub 账号提交自己负责模块。
- 后续每次功能调整都关联 Issue 和截图。

修改风险：低，但需要真实执行一段时间。

验收方法：
- GitHub 页面能看到分支、PR、Review、Commit、负责人和任务对应关系。

## 5. 技术运用与架构设计，10分

满分要求：技术栈合理，前后端分离，权限、缓存、分页、索引、异常、监控、配置和部署设计清晰。

当前已经具备：
- 前端：Vue 3、Vite、TypeScript、Pinia、Element Plus、Axios。
- 后端：Spring Boot 3、MyBatis-Plus、MySQL、Redis、Redisson、Actuator、JWT、AOP。
- 数据库：多份迁移 SQL，包含服务、订单、地址、课程签到、内容替换、性能索引。
- 性能相关：分页、Redis 缓存、缓存键管理、限流、线程池监控、接口耗时日志。

证据位置：
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/package.json`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/pom.xml`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/service/cache/`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/config/`

缺失内容：
- 架构图和数据库 ER 图需要整理到 README 或 docs。
- 测试覆盖率不高，目前自动化测试只有少量后端测试。
- 后端测试日志显示 MyBatis `StdOutImpl` SQL 控制台输出，生产环境需要确保关闭。

预计当前得分：8/10。

最值得做的改进：
- 增加架构图、接口模块图、数据库 ER 图。
- 增加关键 Service 的单元测试和接口测试。

修改风险：低到中，主要是文档和测试补强。

验收方法：
- README 能清楚解释架构；`npm run build`、`mvn test` 可重复通过。

## 6. 地图、支付等额外功能，10分

满分要求：有真实可交互的加分功能，地图不是文本经纬度，支付不是简单假按钮。

当前已经具备：
- 签到后端具备地理围栏校验和 Haversine 距离计算。
- 服务订单有费用字段和订单状态。

证据位置：
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/service/GeoDistanceService.java`
- `/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/java/com/anwenche/csi/entity/CampusServiceOrder.java`

缺失内容：
- 没有真实地图选点组件。
- 没有地图可视化签到范围。
- 没有支付流程。若做真实支付风险和成本较高。

预计当前得分：2/10。

最值得做的改进：
- 优先做地图能力：服务地址选点、签到地点选点、地理围栏半径展示、学生距离展示。
- 支付建议做“模拟支付状态流转”，明确是课程演示支付，不冒充真实支付。

修改风险：中。地图 SDK 需要网络、Key、备案或域名限制，现场演示要准备降级。

验收方法：
- 页面可看到地图、可选点、可显示半径和距离；支付状态可闭环但标注模拟。

## 7. AI大模型应用，5分

满分要求：AI 与业务直接相关，有后端调用、环境变量密钥、失败降级、用户确认和隐私处理。

当前已经具备：
- 暂未发现真实 AI 功能。

缺失内容：
- AI 智能发布助手尚未实现。
- 没有模型接口、密钥配置、超时和失败降级。

预计当前得分：0/5。

最值得做的改进：
- 先按 `AI_FEATURE_DESIGN.md` 实现“自然语言 -> 结构化发布需求草稿”，用户确认后再发布。

修改风险：中。需要保护密钥和隐私，不能把用户原文长期存库。

验收方法：
- 输入“帮我明天下午把快递从菜鸟驿站送到3号楼”，系统能识别服务类型、地址、时间和备注，并让用户确认。

## 8. 自定义图标与服务器部署，5分

满分要求：Logo、favicon、图标有定制，项目可部署到服务器，Nginx 反代和健康检查完整。

当前已经具备：
- 前端有 favicon。
- 项目已有 Linux 部署相关文档和 Nginx 示例。
- 后端 `application-prod.yml` 支持数据库环境变量。

证据位置：
- `/Users/anwenchebd0419/Documents/New project 2/csi-frontend/public/favicon.ico`
- `/Users/anwenchebd0419/Documents/New project 2/NGINX_CONF_EXAMPLE.conf`
- `/Users/anwenchebd0419/Documents/New project 2/DEPLOY_CHECKLIST.md`
- `/Users/anwenchebd0419/Documents/New project 2/LINUX_DEPLOY_GUIDE.md`

缺失内容：
- 未验证真实服务器访问。
- Logo 和服务图标还可以更统一。
- Redis、JWT、数据库密码等生产配置仍需通过环境变量收口。

预计当前得分：3/5。

最值得做的改进：
- 准备云服务器或实验室服务器部署截图。
- 补 `.env.example` 和 systemd 示例。

修改风险：中。服务器环境和端口、防火墙、MySQL 权限都可能影响演示。

验收方法：
- 老师能通过服务器地址访问前端，后端 `/actuator/health` 返回正常，Nginx `/api` 反代可用。

