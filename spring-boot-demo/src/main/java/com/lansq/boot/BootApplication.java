package com.lansq.boot;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.lansq.boot.mapper")
public class BootApplication {
  public static void main(String[] args) {
    SpringApplication.run(BootApplication.class, args);
    System.out.println("Spring Boot 启动成功");
  }
}
