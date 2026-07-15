# 校园内容替换报告

## 数据来源检查

现有企业化内容主要来自 `/Users/anwenchebd0419/Documents/New project 2/csi-backend/sql/csi_employee.sql`：

- `notice` 表中存在员工、公司、培训、体检、假期等企业员工系统通告。
- `article` 表中存在 Vue3、Spring Boot、MySQL、Docker、产品经理、职场沟通等技术或企业办公文章。
- `article_category` 表中存在技术分享、Java开发、Docker、数据库、产品设计、人力资源等分类。
- `comment` 表中存在围绕技术文章、职场文章的评论。
- 文章旧封面使用外部 Unsplash 链接，和校园生活服务平台定位不匹配。

本次新增脚本为 `/Users/anwenchebd0419/Documents/New project 2/csi-backend/sql/campus_content_replacement.sql`，只替换通告、文章、评论、文章分类及必要的校园发布/作者账号，不删除订单、服务、地址、部门和考勤数据。

## 删除的企业内容

脚本会删除以下明显企业化内容：

- 企业员工通告：员工体检、公司培训、技术部总结、企业节假日活动等。
- 技术类文章：Vue3、Spring Boot、MySQL索引、Docker教程等。
- 企业办公文章：产品经理工作、职场沟通、工作效率提升等。
- 技术/企业分类：技术分享、Java开发、前端开发、数据库、Docker、职场心得、产品设计、人力资源。
- 与以上文章绑定的旧评论。

## 新增内容数量

- 校园通告：20 条。
- 校园文章：30 条。
- 校园评论：120 条。
- 校园文章分类：8 个。
- 校园发布人/作者账号：18 个，用于保证 `author_id` 和 `user_id` 有效。

## 分类分布

|分类|数量说明|
|-|-|
|校园生活|宿舍、地址、体育场地、雨天出行等|
|学习互助|图书馆、复习、资料共享、互助需求等|
|社团活动|招新体验、活动报名提醒等|
|志愿服务|志愿活动纪实、公益时长记录等|
|二手经验|闲置交易、毕业季物品处理等|
|新生指南|新生入住准备等|
|实习就业|兼职辨别、简历准备等|
|生活攻略|跑腿、报修、快递、评价、签到等|

## 图片来源与本地路径

本次不再依赖外部图片链接，已生成本地压缩 JPEG 场景封面，并同步放入：

- 后端静态目录：`/Users/anwenchebd0419/Documents/New project 2/csi-backend/src/main/resources/static/campus-content`
- 前端静态目录：`/Users/anwenchebd0419/Documents/New project 2/csi-frontend/public/campus-content`

图片文件包括：

- `article-placeholder.jpg`
- `campus-library.jpg`
- `campus-dorm.jpg`
- `campus-canteen.jpg`
- `campus-express.jpg`
- `campus-stadium.jpg`
- `campus-club.jpg`
- `campus-volunteer.jpg`
- `campus-study.jpg`
- `campus-market.jpg`
- `campus-career.jpg`

SQL 中封面路径统一使用 `/campus-content/xxx.jpg`。前端开发服务器可从 `public` 目录读取，后端也可从 Spring Boot `static` 目录读取，避免外链失效。

## 数据一致性

- 文章分类全部使用本脚本内固定 ID，确保分类存在。
- 通告发布人和文章作者均使用已插入的校园身份账号。
- 评论全部关联本脚本新增文章，评论用户也为有效校园账号。
- 发布时间均早于或等于 2026-07-13。
- 点赞数均小于浏览量。
- 通告和文章状态均为已发布。
- 脚本使用事务和异常处理，执行失败会回滚。

## SQL执行结果

已在本地 MySQL 数据库 `csi_employee` 执行成功：

```bash
mysql -uroot csi_employee < /Users/anwenchebd0419/Documents/New\ project\ 2/csi-backend/sql/campus_content_replacement.sql
```

执行后核验结果：

|数据项|数量|
|-|-:|
|通告 notice|20|
|文章 article|30|
|评论 comment|120|
|文章分类 article_category|8|

企业化内容关键词复查：

|检查项|结果|
|-|-:|
|技术/企业文章关键词残留|0|
|企业员工通告关键词残留|0|
|点赞数大于浏览量|0|
|未来时间文章|0|
|未来时间通告|0|
|未来时间评论|0|
|文章正文低于 500 字|0|
|文章摘要不在 40-80 字范围|0|

文章长度复查：正文最短 521 字、最长 590 字；摘要最短 41 字、最长 57 字。

## 页面验证结果

后端当前接口需要登录 token，本次使用 `Anwenche / 123456` 登录后进行验证。

- `/notices?pageNum=1&pageSize=3`：返回 20 条通告总数，首条为“关于校园网络设备维护的通知”，发布人为“信息化中心”。
- `/notices/930001`：通告详情可正常返回，浏览量会递增。
- `/articles?pageNum=1&pageSize=3`：返回 30 条文章总数，封面路径为本地 `/campus-content/xxx.jpg`。
- `/articles/940001`：文章详情可正常返回，标题为“新生宿舍入住准备清单”。
- `/articles?keyword=图书馆&pageNum=1&pageSize=5`：搜索可返回图书馆相关文章。
- `/articles?categoryId=92002&pageNum=1&pageSize=5`：分类筛选可返回“学习互助”文章。
- `/articles?pageNum=2&pageSize=10`：分页可正常返回第二页数据。
- 前端执行 `npm run build` 成功，页面代码可以正常构建。

说明：当前后端 `NoticeController` 只提供 `type` 筛选，没有 `keyword` 搜索参数；通告搜索如需后端支持，需要另行增加接口参数。本次按“不改接口路径和页面功能”的要求，没有改动通告接口协议。
