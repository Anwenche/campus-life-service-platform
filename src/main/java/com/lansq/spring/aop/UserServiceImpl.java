package com.lansq.spring.aop;

import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements IUserService {
  @Override
  public void save(User user) {
    user.setId(100L);
    System.out.println("真实业务方法:" + user);
  }

  @Override
  public User get(Long id) {
    return new User(id, "xxxx");
  }
}
