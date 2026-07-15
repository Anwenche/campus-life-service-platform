package com.example.csi.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.csi.dto.request.EmployeeCreateRequest;
import com.example.csi.dto.request.EmployeeUpdateRequest;
import com.example.csi.dto.response.EmployeeResponse;
import com.example.csi.entity.Employee;

import java.util.List;

/**
 * 员工服务接口
 */
public interface EmployeeService extends IService<Employee> {

  /**
   * 分页查询员工
   */
  IPage<EmployeeResponse> page(Page<Employee> page, String keyword);

  /**
   * 更新员工
   */
  EmployeeResponse update(Long id, EmployeeUpdateRequest request);

  /**
   * 获取所有员工
   */
  List<EmployeeResponse> listAll();

  /**
   * 转换为响应对象
   */
  EmployeeResponse convertToResponse(Employee employee);

  /**
   * 根据用户名查询员工
   */
  Employee getByUsername(String username);
}
