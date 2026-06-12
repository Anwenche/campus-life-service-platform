package com.example.csi;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.example.csi.mapper")
public class CsiApplication {

  public static void main(String[] args) {
    SpringApplication.run(CsiApplication.class, args);
    System.out.println("启动成功");
  }

}
