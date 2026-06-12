package com.lansq.spring.xml;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

public class XmlIocDemo {
  public static void main(String[] args) {
    ApplicationContext context = new ClassPathXmlApplicationContext("spring-beans.xml");

    User user1 = (User) context.getBean("xmlUser");
    User user2 = context.getBean(User.class);

    System.out.println(user1 == user2);
    System.out.println(user1);
  }
}
