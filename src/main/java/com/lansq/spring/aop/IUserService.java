package com.lansq.spring.aop;

public interface IUserService {
  void save(User user);

  User get(Long id);
}
