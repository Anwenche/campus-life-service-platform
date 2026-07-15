package com.example.csi.service;

import jakarta.annotation.Resource;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class ArticleServiceTest {
  @Resource
  private ArticleService articleService;

  @Test
  public void findAll() {
    System.out.println(articleService.list().size());
  }
}
