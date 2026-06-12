package com.lansq.boot.controller;

import com.lansq.boot.entity.User;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
public class HelloController {
  @GetMapping("/hi")
  public String hi(String name) {
    return "hi," + name;
  }

  @GetMapping("/list")
  public List<User> list() {
    return List.of(
        new User(1L, "test1", 20),
        new User(2L, "test2", 21)
    );
  }
}
