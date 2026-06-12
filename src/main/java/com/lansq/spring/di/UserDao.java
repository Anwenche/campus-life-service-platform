package com.lansq.spring.di;

import org.springframework.stereotype.Repository;

@Repository
public class UserDao {
  public void save(User user) {
    System.out.println("传入的user对象:" + user);
    user.setId(666L);
    System.out.println("模拟数据库插入后有主键值:" + user);
  }
}
