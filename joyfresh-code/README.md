# 乐鲜生活社区电商 ch02

本目录根据老师资料 `ch02-乐鲜生活社区电商-项目需求-数据库ER图.zip` 整理。

## 本节课主要内容

这节不是直接写完整三端项目，而是先确定项目整体需求、技术架构和数据库 ER 图。

项目包含三个端：

- 后端：Spring Boot 3.3.1 + MyBatis Plus + MySQL + JWT + Knife4j
- 管理后台：Vue 3 + TypeScript + Vite + Pinia + Axios
- 鸿蒙移动端：HarmonyOS NEXT + ArkUI + ETS

## 核心业务模块

- 用户认证：登录、注册、用户信息
- 商品管理：商品列表、商品详情、分类查询、搜索、增删改
- 分类管理：商品分类的增删改查
- 购物车：添加商品、修改数量、移除商品、全选/取消全选
- 订单管理：创建订单、查看订单、更新订单状态
- 地址管理：维护用户收货地址

## 已完成内容

- 解压老师资料到 `lexian-ch02`
- 整理数据库建表脚本：`database/schema.sql`
- 整理数据库 ER 图说明：`database/ER图.md`

## 数据库初始化

如果本机已经安装 MySQL 8，可以执行：

```bash
mysql -uroot -p < database/schema.sql
```

脚本会创建数据库 `joyfresh`，并创建 7 张核心表：

- `users`
- `categories`
- `products`
- `addresses`
- `carts`
- `orders`
- `order_items`

同时会插入少量测试数据，方便后面继续写后端接口。
