package com.lansq.spring.di;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserService {
  @Autowired
  private UserDao userDao;

  public void save(User user) {
    System.out.println("注册");
    userDao.save(user);
    System.out.println("发邮件");
    System.out.println("发短信");
  }
}
