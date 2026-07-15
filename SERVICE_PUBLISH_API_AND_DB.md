# 发布需求接口和数据库变更说明

## 新增接口

### 获取发布上下文

`GET /api/campus-service-orders/publish-context?serviceId={serviceId}`

作用：

- 返回当前用户常用地址。
- 返回默认地址。
- 返回校园公共地点。
- 返回手机号候选项。
- 返回最近3条同类订单。

权限：

- 需要 `campus:order:create`。

数据范围：

- 只返回当前用户自己的地址、电话和历史订单。

## 扩展订单创建接口

原接口保持不变：

`POST /api/campus-service-orders`

新增可选字段：

- `pickupAddressId`
- `deliveryAddressId`
- `timePreference`
- `servicePayload`

后端仍使用当前登录用户作为订单归属，不信任前端传入的 `userId`。

## 数据库迁移

迁移文件：

`csi-backend/sql/service_publish_ux_upgrade.sql`

### campus_address

新增字段：

- `campus_name`
- `address_tag`
- `usage_count`
- `last_used_at`

新增索引：

- `idx_address_user_usage(user_id, status, is_default, usage_count, last_used_at)`

### campus_service_order

新增字段：

- `pickup_address_id`
- `delivery_address_id`
- `time_preference`
- `service_payload`

新增索引：

- `idx_order_user_service_time(user_id, service_id, created_at)`
- `idx_order_address(pickup_address_id, delivery_address_id)`

## 已执行结果

已在本地数据库 `csi_employee` 执行：

```bash
mysql -uroot csi_employee < csi-backend/sql/service_publish_ux_upgrade.sql
```

验证结果：

- `campus_service_order.service_payload` 字段存在。
- `campus_address.campus_name` 字段存在。
- `idx_order_user_service_time` 和 `idx_order_address` 索引存在。

## 兼容性说明

新增字段均为可空字段或有默认值，不影响旧订单数据。旧前端如果仍只提交原字段，后端接口路径和基础流程仍保持兼容。
