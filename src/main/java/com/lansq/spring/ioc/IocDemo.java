package com.lansq.spring.ioc;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

public class IocDemo {
  public static void main(String[] args) {
    ApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);

    UserDao userDao1 = (UserDao) context.getBean("userDao");
    UserDao userDao2 = context.getBean(UserDao.class);

    System.out.println(userDao1 == userDao2);
  }
}
