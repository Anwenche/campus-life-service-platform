package com.lansq.boot.controller;

import com.lansq.boot.entity.Dept;
import com.lansq.boot.service.DeptService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequiredArgsConstructor
public class DeptController {
  private final DeptService deptService;

  @GetMapping("/dept")
  public List<Dept> list() {
    return deptService.list();
  }
}
