# 真实课堂签到校验设计

## 签到模式

- `LOCATION`：仅校验位置。
- `CODE`：仅校验动态签到码。
- `QR_CODE`：按短期码模式预留。
- `LOCATION_AND_CODE`：同时校验位置和动态签到码。

## 时间窗口

- `startTime`：开始签到时间。
- `normalDeadline`：正常签到截止时间。
- `lateDeadline`：迟到提示截止时间。
- `endTime`：最终结束时间。

状态判断：

- 当前时间早于 `startTime`：不允许签到。
- 当前时间晚于 `endTime`：不允许签到。
- 当前时间不晚于 `normalDeadline`：记录为 `PRESENT`。
- 当前时间晚于 `normalDeadline` 且未超过 `endTime`：记录为 `LATE`。

## 校验顺序

1. 校验当前用户是否为学生。
2. 查询签到活动。
3. 校验活动状态。
4. 校验时间窗口。
5. 校验学生是否加入课程。
6. 校验是否重复签到。
7. 如需要定位，校验定位参数。
8. 如需要定位，校验定位精度。
9. 后端用 Haversine 算法计算距离。
10. 如需要签到码，校验动态码和过期时间。
11. 写入签到记录。

## 距离计算

使用 `GeoDistanceService` 单独封装 Haversine 算法，输入课堂坐标和学生坐标，输出米。

已覆盖单元测试：

- 同一地点距离为 0。
- 范围内距离小于 100 米。
- 范围外距离大于 1000 米。
- 非法经纬度抛出异常。

## 动态签到码

由 `DynamicAttendanceCodeService` 生成 6 位数字码。

- 服务端保存哈希。
- 默认 60 秒有效。
- 前端只提交学生输入的码。
- 后端进行常量时间比较。
- 错误或过期统一返回 `INVALID_CODE`。

## 数据库迁移脚本

脚本位置：

`csi-backend/sql/attendance_realism_upgrade.sql`

已直接导入本地 `csi_employee` 数据库。

演示数据：

- `真实课堂签到演示-金融学导论`：`LOCATION_AND_CODE`，状态 `OPEN`。
- `真实课堂签到演示-大学生心理健康`：`LOCATION`，状态 `SCHEDULED`。
- `真实课堂签到演示-青年志愿服务活动`：`CODE`，状态 `CLOSED`。

