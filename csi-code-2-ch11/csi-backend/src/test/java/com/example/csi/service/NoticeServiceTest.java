package com.example.csi.service;

import jakarta.annotation.Resource;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class NoticeServiceTest {
  @Resource
  private NoticeService noticeService;

  @Test
  public void findAll() {
    System.out.println(noticeService.list().size());
  }
}
