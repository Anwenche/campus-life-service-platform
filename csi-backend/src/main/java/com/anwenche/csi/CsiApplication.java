package com.anwenche.csi;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

// 开启定时任务注解
//@EnableScheduling
@SpringBootApplication
@MapperScan("com.anwenche.csi.mapper")
public class CsiApplication {

  public static void main(String[] args) {
    SpringApplication.run(CsiApplication.class, args);
    System.out.println("启动成功");
  }

}
