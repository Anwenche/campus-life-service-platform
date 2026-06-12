package com.lansq.spring.aop;

import org.junit.jupiter.api.Test;
import org.springframework.aop.support.AopUtils;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class UserServiceAopTest {
  @Test
  public void aopProxyWrapsServiceMethods() {
    ApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
    IUserService userService = context.getBean(IUserService.class);

    assertTrue(AopUtils.isAopProxy(userService));

    User user = new User();
    user.setName("xxx");

    userService.save(user);
    assertEquals(100L, user.getId());

    User found = userService.get(100L);
    assertEquals("xxxx", found.getName());
  }
}
