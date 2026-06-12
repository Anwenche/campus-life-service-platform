package com.lansq.spring.di;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

public class DiDemo {
  public static void main(String[] args) {
    ApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
    UserService userService = context.getBean(UserService.class);

    User user = new User();
    user.setName("zhangsan");
    userService.save(user);
  }
}
