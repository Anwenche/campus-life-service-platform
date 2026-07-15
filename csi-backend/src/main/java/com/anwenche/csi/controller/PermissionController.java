package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.entity.EmployeeRole;
import com.anwenche.csi.entity.SysPermission;
import com.anwenche.csi.entity.SysRole;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.mapper.EmployeeRoleMapper;
import com.anwenche.csi.mapper.SysPermissionMapper;
import com.anwenche.csi.mapper.SysRoleMapper;
import com.anwenche.csi.service.PermissionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/permissions")
@Tag(name = "权限管理", description = "角色、权限、用户角色关系相关接口")
public class PermissionController {
  private final PermissionService permissionService;
  private final EmployeeMapper employeeMapper;
  private final SysRoleMapper roleMapper;
  private final SysPermissionMapper permissionMapper;
  private final EmployeeRoleMapper employeeRoleMapper;

  @GetMapping("/me")
  @Operation(summary = "当前登录用户权限", description = "查询当前登录用户拥有的角色和权限码")
  public ResponseEntity<?> me(HttpServletRequest request) {
    Employee employee = employeeMapper.selectById(permissionService.getLoginUserId(request));
    PermissionService.AccessProfile profile = permissionService.getAccessProfile(employee);
    return ResponseEntity.ok(Map.of(
      "isAdmin", profile.isAdmin(),
      "roles", profile.getRoles(),
      "permissions", profile.getPermissions()
    ));
  }

  @GetMapping("/roles")
  @Operation(summary = "角色列表", description = "管理员查看系统角色")
  public ResponseEntity<?> roles(HttpServletRequest request) {
    permissionService.requirePermission(request, "system:permission:view");
    return ResponseEntity.ok(roleMapper.selectList(new LambdaQueryWrapper<SysRole>()
      .orderByAsc(SysRole::getSort)
      .orderByAsc(SysRole::getId)));
  }

  @GetMapping("/list")
  @Operation(summary = "权限列表", description = "管理员查看系统权限码")
  public ResponseEntity<?> permissions(HttpServletRequest request) {
    permissionService.requirePermission(request, "system:permission:view");
    return ResponseEntity.ok(permissionMapper.selectList(new LambdaQueryWrapper<SysPermission>()
      .orderByAsc(SysPermission::getModule)
      .orderByAsc(SysPermission::getSort)
      .orderByAsc(SysPermission::getId)));
  }

  @GetMapping("/employees/{employeeId}/roles")
  @Operation(summary = "用户角色", description = "管理员查看某个校园用户拥有的角色")
  public ResponseEntity<?> employeeRoles(@PathVariable Long employeeId, HttpServletRequest request) {
    permissionService.requirePermission(request, "system:permission:view");
    return ResponseEntity.ok(roleMapper.selectRolesByEmployeeId(employeeId));
  }

  @PutMapping("/employees/{employeeId}/roles")
  @Operation(summary = "设置用户角色", description = "管理员为校园用户分配角色")
  public ResponseEntity<?> updateEmployeeRoles(
    @PathVariable Long employeeId,
    @RequestBody RoleAssignRequest roleAssignRequest,
    HttpServletRequest request
  ) {
    permissionService.requirePermission(request, "system:permission:assign");
    employeeRoleMapper.delete(new LambdaQueryWrapper<EmployeeRole>()
      .eq(EmployeeRole::getEmployeeId, employeeId));
    List<Long> roleIds = roleAssignRequest.getRoleIds() == null ? List.of() : roleAssignRequest.getRoleIds();
    for (Long roleId : roleIds) {
      EmployeeRole employeeRole = new EmployeeRole();
      employeeRole.setEmployeeId(employeeId);
      employeeRole.setRoleId(roleId);
      employeeRoleMapper.insert(employeeRole);
    }
    return ResponseEntity.ok(roleMapper.selectRolesByEmployeeId(employeeId));
  }

  @Data
  public static class RoleAssignRequest {
    private List<Long> roleIds;
  }
}
