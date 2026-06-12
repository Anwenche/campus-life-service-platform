package com.lansq.spring;

import com.lansq.spring.di.SpringConfig;
import com.lansq.spring.di.User;
import com.lansq.spring.di.UserService;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;

@SpringJUnitConfig(SpringConfig.class)
public class UserServiceSpringTest {
  private static final Logger logger = LogManager.getLogger(UserServiceSpringTest.class);

  @Autowired
  private UserService userService;

  @Autowired
  private UserService userService2;

  @Test
  public void springTestInjectsBeanAndLog4j2PrintsLogs() {
    User user = new User();
    user.setName("zhangwan");

    userService.save(user);

    assertEquals(666L, user.getId());
    assertSame(userService, userService2);

    logger.debug("===========测试日志debug级别打印===========");
    logger.info("===========测试日志info级别打印===========");
    logger.warn("===========测试日志warn级别打印===========");
    logger.error("===========测试日志error级别打印===========");
  }
}
