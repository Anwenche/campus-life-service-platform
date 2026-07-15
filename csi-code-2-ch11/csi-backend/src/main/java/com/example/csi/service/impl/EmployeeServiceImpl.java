package com.example.csi.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.csi.common.exception.BusinessException;
import com.example.csi.dto.request.EmployeeUpdateRequest;
import com.example.csi.dto.response.EmployeeResponse;
import com.example.csi.entity.Department;
import com.example.csi.entity.Employee;
import com.example.csi.mapper.DepartmentMapper;
import com.example.csi.mapper.EmployeeMapper;
import com.example.csi.service.EmployeeService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.List;
import java.util.stream.Collectors;

/**
 * 员工服务实现类
 */
@Slf4j
@Service
public class EmployeeServiceImpl extends ServiceImpl<EmployeeMapper, Employee> implements EmployeeService {

  private final DepartmentMapper departmentMapper;

  public EmployeeServiceImpl(DepartmentMapper departmentMapper) {
    this.departmentMapper = departmentMapper;
  }

  @Override
  public IPage<EmployeeResponse> page(Page<Employee> page, String keyword) {
    LambdaQueryWrapper<Employee> queryWrapper = new LambdaQueryWrapper<>();
    if (StringUtils.hasText(keyword)) {
      queryWrapper.like(Employee::getUsername, keyword)
              .or().like(Employee::getRealName, keyword)
              .or().like(Employee::getEmail, keyword);
    }
    queryWrapper.orderByDesc(Employee::getCreatedAt);

    IPage<Employee> employeePage = this.page(page, queryWrapper);
    return employeePage.convert(this::convertToResponse);
  }

  @Override
  public EmployeeResponse update(Long id, EmployeeUpdateRequest request) {
    Employee employee = this.getById(id);
    if (employee == null) {
      throw BusinessException.of("员工不存在");
    }

    if (StringUtils.hasText(request.getUsername())) {
      employee.setUsername(request.getUsername());
    }
    if (StringUtils.hasText(request.getPassword())) {
      employee.setPassword(request.getPassword());
    }
    if (StringUtils.hasText(request.getRealName())) {
      employee.setRealName(request.getRealName());
    }
    if (StringUtils.hasText(request.getEmail())) {
      employee.setEmail(request.getEmail());
    }
    if (StringUtils.hasText(request.getPhone())) {
      employee.setPhone(request.getPhone());
    }
    if (StringUtils.hasText(request.getAvatar())) {
      employee.setAvatar(request.getAvatar());
    }
    if (request.getDepartmentId() != null) {
      employee.setDepartmentId(request.getDepartmentId());
    }
    if (StringUtils.hasText(request.getPosition())) {
      employee.setPosition(request.getPosition());
    }
    if (request.getStatus() != null) {
      employee.setStatus(request.getStatus());
    }

    this.updateById(employee);
    return convertToResponse(employee);
  }

  @Override
  public List<EmployeeResponse> listAll() {
    List<Employee> employees = this.list();
    return employees.stream()
            .map(this::convertToResponse)
            .collect(Collectors.toList());
  }

  @Override
  public Employee getByUsername(String username) {
    return baseMapper.selectByUsername(username);
  }

  @Override
  public EmployeeResponse convertToResponse(Employee employee) {
    String departmentName = null;
    if (employee.getDepartmentId() != null) {
      Department department = departmentMapper.selectById(employee.getDepartmentId());
      if (department != null) {
        departmentName = department.getName();
      }
    }

    return EmployeeResponse.builder()
            .id(employee.getId())
            .username(employee.getUsername())
            .realName(employee.getRealName())
            .email(employee.getEmail())
            .phone(employee.getPhone())
            .avatar(employee.getAvatar())
            .departmentId(employee.getDepartmentId())
            .departmentName(departmentName)
            .position(employee.getPosition())
            .status(employee.getStatus())
            .createdAt(employee.getCreatedAt())
            .updatedAt(employee.getUpdatedAt())
            .build();
  }
}
