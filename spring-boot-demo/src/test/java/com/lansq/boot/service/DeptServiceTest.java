package com.lansq.boot.service;

import com.lansq.boot.entity.Dept;
import jakarta.annotation.Resource;
import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.List;

@Disabled("需要先启动 MySQL，并执行 sql/dept.sql 后再手动运行")
@SpringBootTest
public class DeptServiceTest {
  @Resource
  private DeptService deptService;

  @Test
  public void testList() {
    List<Dept> list = deptService.list();
    for (Dept dept : list) {
      System.out.println(dept);
    }
  }

  @Test
  public void testGet() {
    Dept dept = deptService.getById(1L);
    System.out.println(dept);
  }

  @Test
  public void testSave() {
    Dept dept = new Dept(null, "部门1", "海南");
    boolean saved = deptService.save(dept);
    System.out.println(saved);
  }

  @Test
  public void testUpdate() {
    Dept dept = new Dept(4, "部门2", "广州");
    deptService.updateById(dept);
  }

  @Test
  public void testDelete() {
    deptService.removeById(4);
  }
}
