package com.example.csi.service.impl;

import com.example.csi.common.exception.BusinessException;
import com.example.csi.dto.request.LoginRequest;
import com.example.csi.dto.response.LoginResponse;
import com.example.csi.entity.Employee;
import com.example.csi.service.AuthService;
import com.example.csi.service.EmployeeService;
import com.example.csi.util.JwtUtil;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

/**
 * 认证服务实现类
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {

  private final EmployeeService employeeService;
  private final JwtUtil jwtUtil;

  @Override
  public LoginResponse login(LoginRequest request) {
    // 查询用户
    Employee employee = employeeService.getByUsername(request.getUsername());
    if (employee == null) {
      throw BusinessException.of("用户名或密码错误");
    }

    // 验证密码（演示用明文比对，实际应使用BCrypt）
    if (!request.getPassword().equals(employee.getPassword())) {
      throw BusinessException.of("用户名或密码错误");
    }

    // 检查用户状态
    if (employee.getStatus() != 1) {
      throw BusinessException.of("用户已被禁用");
    }

    // 生成Token
    String token = jwtUtil.generateToken(employee.getId(), employee.getUsername());

    // 判断是否为管理员（职位或姓名包含"管理员"或"Admin"）
    boolean isAdmin = false;
    if (employee.getPosition() != null) {
        isAdmin = employee.getPosition().contains("管理员") ||
                  employee.getPosition().equalsIgnoreCase("Admin");
    }
    if (!isAdmin && employee.getRealName() != null) {
        isAdmin = employee.getRealName().contains("管理员") ||
                  employee.getRealName().equalsIgnoreCase("Admin");
    }

    return LoginResponse.builder()
            .token(token)
            .userId(employee.getId())
            .username(employee.getUsername())
            .realName(employee.getRealName())
            .email(employee.getEmail())
            .avatar(employee.getAvatar())
            .departmentId(employee.getDepartmentId())
            .position(employee.getPosition())
            .isAdmin(isAdmin)
            .build();
  }

  @Override
  public boolean validateToken(String token) {
    return jwtUtil.validateToken(token);
  }

  @Override
  public Long getUserIdFromToken(String token) {
    return jwtUtil.getUserIdFromToken(token);
  }
}