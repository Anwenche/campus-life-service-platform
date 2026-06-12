create database if not exists mybatis default character set utf8mb4;
use mybatis;

drop table if exists emp;
drop table if exists dept;

create table dept (
  id bigint primary key auto_increment,
  name varchar(50) not null
);

create table emp (
  id bigint primary key auto_increment,
  name varchar(50) not null,
  salary decimal(10, 2) not null,
  dept_id bigint
);

insert into dept (name) values
('开发部'),
('测试部');

insert into emp (name, salary, dept_id) values
('张三', 5000.00, 1),
('李四', 6500.00, 1),
('王五', 8000.00, 2),
('赵六', 9000.00, null);
