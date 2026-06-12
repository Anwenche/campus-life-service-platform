package com.lansq.spring.xml;

public class UserService {
  private final UserDao userDao;

  public UserService(UserDao userDao) {
    this.userDao = userDao;
  }

  public void save(User user) {
    userDao.save(user);
    System.out.println("发邮件");
  }
}
