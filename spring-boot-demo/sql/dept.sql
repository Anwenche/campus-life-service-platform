create database if not exists mybatis default character set utf8mb4;
use mybatis;

drop table if exists dept;
drop table if exists dept2;

create table dept (
  deptno int primary key auto_increment,
  dname varchar(50) not null,
  loc varchar(50) not null
);

insert into dept (dname, loc) values
('研发部', '北京'),
('测试部', '上海'),
('销售部', '广州');

create table dept2 (
  dept_id int primary key auto_increment,
  dept_name varchar(50) not null,
  dept_loc varchar(50) not null
);

insert into dept2 (dept_name, dept_loc) values
('研发部', '北京'),
('测试部', '上海'),
('销售部', '广州');
