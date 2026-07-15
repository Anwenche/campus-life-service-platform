package com.anwenche.csi.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.entity.EmployeeRole;
import com.anwenche.csi.entity.SysPermission;
import com.anwenche.csi.entity.SysRole;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.mapper.EmployeeRoleMapper;
import com.anwenche.csi.mapper.SysPermissionMapper;
import com.anwenche.csi.mapper.SysRoleMapper;
import jakarta.servlet.http.HttpServletRequest;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class PermissionService {
  public static final String ADMIN_ROLE = "ADMIN";
  public static final String SERVICE_PROVIDER_ROLE = "SERVICE_PROVIDER";
  public static final String STUDENT_ROLE = "STUDENT";
  public static final String TEACHER_ROLE = "TEACHER";

  private final EmployeeMapper employeeMapper;
  private final SysRoleMapper roleMapper;
  private final SysPermissionMapper permissionMapper;
  private final EmployeeRoleMapper employeeRoleMapper;

  @Transactional(readOnly = true)
  public AccessProfile getAccessProfile(Employee employee) {
    AccessProfile profile = new AccessProfile();
    if (employee == null || employee.getId() == null) {
      return profile;
    }
    List<SysRole> roles = roleMapper.selectRolesByEmployeeId(employee.getId());
    List<SysPermission> permissions = permissionMapper.selectPermissionsByEmployeeId(employee.getId());
    Set<String> roleCodes = new HashSet<>(roles.stream().map(SysRole::getRoleCode).toList());
    Set<String> permissionCodes = new HashSet<>(permissions.stream().map(SysPermission::getPermissionCode).toList());

    if (looksLikeAdmin(employee)) {
      roleCodes.add(ADMIN_ROLE);
      permissionCodes.add("*");
    }
    profile.setRoles(roleCodes.stream().sorted().toList());
    profile.setPermissions(permissionCodes.stream().sorted().toList());
    profile.setAdmin(roleCodes.contains(ADMIN_ROLE) || permissionCodes.contains("*"));
    return profile;
  }

  @Transactional(readOnly = true)
  public boolean hasPermission(Long employeeId, String permissionCode) {
    Employee employee = employeeMapper.selectById(employeeId);
    AccessProfile profile = getAccessProfile(employee);
    return profile.isAdmin() || profile.getPermissions().contains(permissionCode);
  }

  @Transactional(readOnly = true)
  public boolean hasRole(Long employeeId, String roleCode) {
    Employee employee = employeeMapper.selectById(employeeId);
    AccessProfile profile = getAccessProfile(employee);
    return profile.isAdmin() || profile.getRoles().contains(roleCode);
  }

  @Transactional(readOnly = true)
  public boolean isAdmin(Long employeeId) {
    Employee employee = employeeMapper.selectById(employeeId);
    return getAccessProfile(employee).isAdmin();
  }

  @Transactional(readOnly = true)
  public boolean currentUserIsAdmin(HttpServletRequest request) {
    Employee employee = employeeMapper.selectById(getLoginUserId(request));
    return getAccessProfile(employee).isAdmin();
  }

  public void requirePermission(HttpServletRequest request, String permissionCode) {
    if (!hasPermission(getLoginUserId(request), permissionCode)) {
      throw new BusinessException(HttpStatus.FORBIDDEN.value(), "没有权限操作");
    }
  }

  @Transactional
  public void ensureDefaultRole(Long employeeId) {
    if (employeeId == null) {
      return;
    }
    Long count = employeeRoleMapper.selectCount(new LambdaQueryWrapper<EmployeeRole>()
      .eq(EmployeeRole::getEmployeeId, employeeId));
    if (count != null && count > 0) {
      return;
    }
    SysRole studentRole = roleMapper.selectOne(new LambdaQueryWrapper<SysRole>()
      .eq(SysRole::getRoleCode, STUDENT_ROLE)
      .last("LIMIT 1"));
    if (studentRole == null) {
      return;
    }
    EmployeeRole employeeRole = new EmployeeRole();
    employeeRole.setEmployeeId(employeeId);
    employeeRole.setRoleId(studentRole.getId());
    employeeRoleMapper.insert(employeeRole);
  }

  public Long getLoginUserId(HttpServletRequest request) {
    Object userId = request.getAttribute("loginUserId");
    if (userId instanceof Number number) {
      return number.longValue();
    }
    return -1L;
  }

  private boolean looksLikeAdmin(Employee employee) {
    String position = employee.getPosition();
    if (position != null && (position.contains("管理员") || position.equalsIgnoreCase("Admin"))) {
      return true;
    }
    String realName = employee.getRealName();
    return realName != null && (realName.contains("管理员") || realName.equalsIgnoreCase("Admin"));
  }

  @Data
  public static class AccessProfile {
    private boolean admin;
    private List<String> roles = List.of();
    private List<String> permissions = List.of();
  }
}
