package com.example.csi.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.csi.dto.request.EmployeeCreateRequest;
import com.example.csi.dto.request.EmployeeUpdateRequest;
import com.example.csi.dto.response.EmployeeResponse;
import com.example.csi.entity.Employee;
import com.example.csi.service.EmployeeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 员工控制器
 */
@RestController
@RequestMapping("/api/employees")
@RequiredArgsConstructor
@Tag(name = "员工管理", description = "员工信息管理相关接口")
public class EmployeeController {

  private final EmployeeService employeeService;

  @GetMapping
  @Operation(summary = "分页查询员工", description = "分页查询员工列表")
  public ResponseEntity<Map<String, Object>> page(
          @RequestParam(defaultValue = "1") Integer pageNum,
          @RequestParam(defaultValue = "10") Integer pageSize,
          @RequestParam(required = false) String keyword) {

    Page<Employee> page = new Page<>(pageNum, pageSize);
    IPage<EmployeeResponse> result = employeeService.page(page, keyword);

    Map<String, Object> response = new HashMap<>();
    response.put("records", result.getRecords());
    response.put("total", result.getTotal());
    response.put("pageNum", result.getCurrent());
    response.put("pageSize", result.getSize());

    return ResponseEntity.ok(response);
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取员工详情", description = "根据ID获取员工详情")
  public ResponseEntity<EmployeeResponse> getById(@PathVariable Long id) {
    Employee employee = employeeService.getById(id);
    if (employee == null) {
      return ResponseEntity.notFound().build();
    }
    return ResponseEntity.ok(employeeService.convertToResponse(employee));
  }

  @PostMapping
  @Operation(summary = "创建员工", description = "创建新员工")
  public ResponseEntity<EmployeeResponse> create(@Valid @RequestBody EmployeeCreateRequest request) {
    Employee employee = Employee.builder()
            .username(request.getUsername())
            .password(request.getPassword())
            .realName(request.getRealName())
            .email(request.getEmail())
            .phone(request.getPhone())
            .avatar(request.getAvatar())
            .departmentId(request.getDepartmentId())
            .position(request.getPosition())
            .status(request.getStatus())
            .build();
    employeeService.save(employee);
    return ResponseEntity.status(HttpStatus.CREATED).body(employeeService.convertToResponse(employee));
  }

  @PutMapping("/{id}")
  @Operation(summary = "更新员工", description = "更新员工信息")
  public ResponseEntity<EmployeeResponse> update(
          @PathVariable Long id,
          @Valid @RequestBody EmployeeUpdateRequest request) {
    EmployeeResponse response = employeeService.update(id, request);
    return ResponseEntity.ok(response);
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除员工", description = "删除员工")
  public ResponseEntity<Void> delete(@PathVariable Long id) {
    employeeService.removeById(id);
    return ResponseEntity.noContent().build();
  }

  @GetMapping("/list")
  @Operation(summary = "获取所有员工", description = "获取所有员工列表")
  public ResponseEntity<List<EmployeeResponse>> listAll() {
    List<EmployeeResponse> list = employeeService.listAll();
    return ResponseEntity.ok(list);
  }
}
