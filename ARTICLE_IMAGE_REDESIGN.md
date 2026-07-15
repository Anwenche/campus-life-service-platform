# 社区文章图片资源重构

## 修改目标

将社区文章从旧的占位图、重复模板图和外链头像，调整为本地真实校园摄影资源。文章列表和详情页同步增加发布时间、阅读时间、作者头像和分类标签，让社区内容更像真实运营中的校园服务平台。

## 图片资源

- 新增目录：`csi-frontend/public/images/articles/`
- 文章封面：30 张
- 默认封面：`default-campus.webp`
- 作者头像：10 张
- 默认头像：`default-campus-avatar.webp`
- 图片规格：全部文章封面统一为 `1280x720`，比例为 `16:9`
- 图片格式：WebP
- 运行方式：前端运行时只读取本地 `/images/articles/...`，不依赖网络外链

## 主题匹配

图片按文章主题分配，例如：

- 新生宿舍入住准备清单：宿舍照片
- 如何高效使用校园图书馆：图书馆照片
- 食堂错峰就餐攻略：食堂照片
- 体育场地预约经验分享：操场照片
- 校园公益活动记录：志愿活动照片
- 课堂签到入口使用说明：教室照片

## 页面增强

文章卡片新增：

- 分类标签
- 发布时间
- 阅读时间
- 作者头像
- 作者名称
- 阅读量和点赞量

文章详情页新增：

- 16:9 大图展示
- 分类标签覆盖层
- 作者头像
- 阅读时间
- 更清晰的文章元信息

## 修改文件

- `csi-frontend/src/views/ArticleList.vue`
- `csi-frontend/src/views/ArticleDetail.vue`
- `csi-frontend/src/views/Home.vue`
- `csi-frontend/src/api/article.ts`
- `csi-backend/src/main/java/com/anwenche/csi/controller/ArticleController.java`
- `csi-backend/sql/article_image_redesign.sql`
- `csi-frontend/public/images/articles/*`

## 数据库脚本

新增 `csi-backend/sql/article_image_redesign.sql`，用于更新文章封面和作者头像路径。该脚本只更新文章图片与作者头像，不修改文章正文、评论、订单和服务数据。

## 验证项

- 文章封面数量：30
- 文章封面唯一数量：30
- 文章封面尺寸：全部为 `1280x720`
- 本地失败兜底：已增加默认校园封面
- 作者头像失败兜底：已增加默认校园头像
- 静态资源访问：`/images/articles/01-dorm-checklist.webp` 返回 `200 OK`
- 数据库脚本：已导入 `csi_employee`
- Redis缓存：已清理 `campus:*` 缓存
- 前端构建：`npm run build` 通过
- 后端测试：`mvn test` 通过
- 后端打包：`mvn package -DskipTests` 通过
- 后端运行：已重启到最新 `csi-backend-0.0.1-SNAPSHOT.jar`，`/actuator/health` 返回 `UP`

## 说明

本次只调整社区文章图片资源、文章展示信息和作者头像返回字段，不改变文章接口路径、评论逻辑、订单逻辑和服务逻辑。
