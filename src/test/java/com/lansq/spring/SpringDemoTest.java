package com.lansq.spring;

import com.lansq.spring.di.UserService;
import com.lansq.spring.ioc.UserDao;
import org.junit.Test;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

import static org.junit.Assert.assertSame;
import static org.junit.Assert.assertNotNull;

public class SpringDemoTest {
  @Test
  public void iocContainerCreatesSingletonBean() {
    ApplicationContext context = new AnnotationConfigApplicationContext(com.lansq.spring.ioc.SpringConfig.class);

    UserDao userDao1 = (UserDao) context.getBean("userDao");
    UserDao userDao2 = context.getBean(UserDao.class);

    assertSame(userDao1, userDao2);
  }

  @Test
  public void annotationDiInjectsUserDaoIntoUserService() {
    ApplicationContext context = new AnnotationConfigApplicationContext(com.lansq.spring.di.SpringConfig.class);

    UserService userService = context.getBean(UserService.class);

    assertNotNull(userService);
  }

  @Test
  public void xmlConfigCreatesUserAndInjectsService() {
    ApplicationContext context = new ClassPathXmlApplicationContext("spring-beans.xml");

    com.lansq.spring.xml.User user = context.getBean(com.lansq.spring.xml.User.class);
    com.lansq.spring.xml.UserService userService = context.getBean(com.lansq.spring.xml.UserService.class);

    assertNotNull(user);
    assertNotNull(userService);
  }
}
