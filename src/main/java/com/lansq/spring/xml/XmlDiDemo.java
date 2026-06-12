package com.lansq.spring.xml;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

public class XmlDiDemo {
  public static void main(String[] args) {
    ApplicationContext context = new ClassPathXmlApplicationContext("spring-beans.xml");
    UserService userService = context.getBean(UserService.class);

    User user = new User();
    user.setName("lisi");
    userService.save(user);
  }
}
