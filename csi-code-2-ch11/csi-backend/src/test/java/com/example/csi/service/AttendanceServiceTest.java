package com.example.csi.service;

import jakarta.annotation.Resource;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class AttendanceServiceTest {
  @Resource
  private AttendanceService attendanceService;

  @Test
  public void findAll() {
    System.out.println(attendanceService.list().size());
  }
}
