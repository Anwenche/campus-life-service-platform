DROP DATABASE IF EXISTS joyfresh;
CREATE DATABASE joyfresh DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE joyfresh;

CREATE TABLE users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
  username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  password VARCHAR(255) NOT NULL COMMENT '密码',
  email VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  phone VARCHAR(20) DEFAULT NULL COMMENT '手机号',
  role VARCHAR(20) NOT NULL DEFAULT 'USER' COMMENT '角色: ADMIN/USER',
  status TINYINT NOT NULL DEFAULT 1 COMMENT '状态: 1启用,0禁用',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) COMMENT='用户表';

CREATE TABLE categories (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
  name VARCHAR(50) NOT NULL COMMENT '分类名称',
  parent_id BIGINT NOT NULL DEFAULT 0 COMMENT '父分类ID',
  sort_order INT NOT NULL DEFAULT 0 COMMENT '排序序号',
  status TINYINT NOT NULL DEFAULT 1 COMMENT '状态: 1启用,0禁用',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX idx_parent_id (parent_id),
  INDEX idx_sort_order (sort_order)
) COMMENT='商品分类表';

CREATE TABLE products (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '商品ID',
  name VARCHAR(200) NOT NULL COMMENT '商品名称',
  category_id BIGINT NOT NULL COMMENT '分类ID',
  price DECIMAL(10,2) NOT NULL COMMENT '销售价格',
  original_price DECIMAL(10,2) DEFAULT NULL COMMENT '原价',
  stock INT NOT NULL DEFAULT 0 COMMENT '库存数量',
  description TEXT DEFAULT NULL COMMENT '商品描述',
  images VARCHAR(500) DEFAULT NULL COMMENT '商品图片',
  status TINYINT NOT NULL DEFAULT 1 COMMENT '状态: 1上架,0下架',
  sort_order INT NOT NULL DEFAULT 0 COMMENT '排序序号',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(id),
  INDEX idx_category_id (category_id),
  INDEX idx_status (status),
  INDEX idx_sort_order (sort_order),
  INDEX idx_name (name)
) COMMENT='商品表';

CREATE TABLE addresses (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '地址ID',
  user_id BIGINT NOT NULL COMMENT '用户ID',
  name VARCHAR(50) NOT NULL COMMENT '收货人姓名',
  phone VARCHAR(20) NOT NULL COMMENT '收货人电话',
  province VARCHAR(50) DEFAULT NULL COMMENT '省份',
  city VARCHAR(50) DEFAULT NULL COMMENT '城市',
  district VARCHAR(50) DEFAULT NULL COMMENT '区县',
  detail VARCHAR(200) DEFAULT NULL COMMENT '详细地址',
  is_default TINYINT NOT NULL DEFAULT 0 COMMENT '是否默认: 1默认,0非默认',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  CONSTRAINT fk_addresses_user FOREIGN KEY (user_id) REFERENCES users(id),
  INDEX idx_user_id (user_id)
) COMMENT='收货地址表';

CREATE TABLE carts (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '购物车ID',
  user_id BIGINT NOT NULL COMMENT '用户ID',
  product_id BIGINT NOT NULL COMMENT '商品ID',
  quantity INT NOT NULL DEFAULT 1 COMMENT '商品数量',
  selected TINYINT NOT NULL DEFAULT 1 COMMENT '是否选中: 1选中,0未选中',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  CONSTRAINT fk_carts_user FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_carts_product FOREIGN KEY (product_id) REFERENCES products(id),
  UNIQUE KEY uk_user_product (user_id, product_id),
  INDEX idx_user_id (user_id),
  INDEX idx_product_id (product_id)
) COMMENT='购物车表';

CREATE TABLE orders (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '订单ID',
  user_id BIGINT NOT NULL COMMENT '用户ID',
  order_no VARCHAR(50) NOT NULL UNIQUE COMMENT '订单号',
  total_amount DECIMAL(10,2) NOT NULL COMMENT '总金额',
  status VARCHAR(20) NOT NULL DEFAULT 'PENDING' COMMENT '订单状态',
  pay_type VARCHAR(20) DEFAULT NULL COMMENT '支付方式',
  address_id BIGINT DEFAULT NULL COMMENT '地址ID',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  CONSTRAINT fk_orders_user FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_orders_address FOREIGN KEY (address_id) REFERENCES addresses(id),
  INDEX idx_user_id (user_id),
  INDEX idx_status (status),
  INDEX idx_created_at (created_at)
) COMMENT='订单表';

CREATE TABLE order_items (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '明细ID',
  order_id BIGINT NOT NULL COMMENT '订单ID',
  product_id BIGINT NOT NULL COMMENT '商品ID',
  price DECIMAL(10,2) NOT NULL COMMENT '商品价格',
  quantity INT NOT NULL DEFAULT 1 COMMENT '商品数量',
  CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(id),
  CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(id),
  INDEX idx_order_id (order_id),
  INDEX idx_product_id (product_id)
) COMMENT='订单明细表';

INSERT INTO users (username, password, email, phone, role, status) VALUES
('admin', '123456', 'admin@joyfresh.com', '13800138000', 'ADMIN', 1),
('user1', '123456', 'user1@joyfresh.com', '13800138001', 'USER', 1);

INSERT INTO categories (name, parent_id, sort_order, status) VALUES
('蔬菜水果', 0, 1, 1),
('肉禽蛋奶', 0, 2, 1),
('粮油调味', 0, 3, 1),
('新鲜蔬菜', 1, 1, 1),
('时令水果', 1, 2, 1);

INSERT INTO products (name, category_id, price, original_price, stock, description, images, status, sort_order) VALUES
('有机西红柿', 4, 12.80, 15.00, 100, '新鲜有机西红柿', 'tomato.jpg', 1, 1),
('海南香蕉', 5, 8.90, 10.00, 80, '香甜软糯的时令香蕉', 'banana.jpg', 1, 2),
('土鸡蛋', 2, 19.90, 23.00, 60, '新鲜土鸡蛋', 'egg.jpg', 1, 3);

INSERT INTO addresses (user_id, name, phone, province, city, district, detail, is_default) VALUES
(2, '张三', '13800138001', '海南省', '海口市', '美兰区', '人民路 100 号', 1);

INSERT INTO carts (user_id, product_id, quantity, selected) VALUES
(2, 1, 2, 1),
(2, 2, 1, 1);

INSERT INTO orders (user_id, order_no, total_amount, status, pay_type, address_id) VALUES
(2, 'JF202606290001', 25.60, 'PENDING', 'WECHAT', 1);

INSERT INTO order_items (order_id, product_id, price, quantity) VALUES
(1, 1, 12.80, 2);
