# 乐鲜生活社区电商数据库 ER 图

本节课数据库按照老师 PDF 设计，共 7 张核心表：

- `users`：用户表
- `categories`：商品分类表
- `products`：商品表
- `carts`：购物车表
- `orders`：订单表
- `order_items`：订单明细表
- `addresses`：收货地址表

## 表关系

```mermaid
erDiagram
  users ||--o{ carts : "加入购物车"
  users ||--o{ orders : "下单"
  users ||--o{ addresses : "维护地址"
  categories ||--o{ products : "包含商品"
  products ||--o{ carts : "被加入"
  products ||--o{ order_items : "形成明细"
  orders ||--o{ order_items : "包含明细"
  addresses ||--o{ orders : "配送地址"

  users {
    bigint id PK
    varchar username
    varchar password
    varchar email
    varchar phone
    varchar role
    tinyint status
    datetime created_at
    datetime updated_at
  }

  categories {
    bigint id PK
    varchar name
    bigint parent_id
    int sort_order
    tinyint status
    datetime created_at
    datetime updated_at
  }

  products {
    bigint id PK
    varchar name
    bigint category_id FK
    decimal price
    decimal original_price
    int stock
    text description
    varchar images
    tinyint status
    int sort_order
    datetime created_at
    datetime updated_at
  }

  carts {
    bigint id PK
    bigint user_id FK
    bigint product_id FK
    int quantity
    tinyint selected
    datetime created_at
    datetime updated_at
  }

  orders {
    bigint id PK
    bigint user_id FK
    varchar order_no
    decimal total_amount
    varchar status
    varchar pay_type
    bigint address_id FK
    datetime created_at
    datetime updated_at
  }

  order_items {
    bigint id PK
    bigint order_id FK
    bigint product_id FK
    decimal price
    int quantity
  }

  addresses {
    bigint id PK
    bigint user_id FK
    varchar name
    varchar phone
    varchar province
    varchar city
    varchar district
    varchar detail
    tinyint is_default
    datetime created_at
    datetime updated_at
  }
```

## 关系说明

1. 一个用户可以有多个收货地址、多个订单、多个购物车记录。
2. 一个分类可以包含多个商品，商品通过 `category_id` 关联分类。
3. 购物车用 `user_id + product_id` 做唯一索引，避免同一个用户重复加入同一个商品。
4. 一个订单可以包含多个订单明细，订单明细保存商品下单时的价格和数量。
5. 订单通过 `address_id` 关联收货地址。
