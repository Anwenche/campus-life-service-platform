package com.example.csi.service;

import jakarta.annotation.Resource;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class EmployeeServiceTest {
  @Resource
  private EmployeeService employeeService;

  @Test
  public void findAll() {
    System.out.println(employeeService.listAll().size());
  }
}
