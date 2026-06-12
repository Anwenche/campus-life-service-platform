package com.lansq.spring.xml;

public class UserDao {
  public void save(User user) {
    user.setId(666L);
    System.out.println("UserDao.save:" + user);
  }
}
