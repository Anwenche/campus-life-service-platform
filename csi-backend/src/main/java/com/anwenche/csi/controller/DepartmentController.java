package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.entity.Department;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.service.DepartmentService;
import com.anwenche.csi.service.EmployeeService;
import com.anwenche.csi.util.PageUtils;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

@Slf4j
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/departments")
@Tag(name = "学院与组织管理", description = "学院与校园组织相关接口")
public class DepartmentController {
  private final DepartmentService departmentService;
  private final EmployeeService employeeService;

  /**
   * 按照指定条件分页获取学院与组织
   * POST /api/departments/page
   */
  @PostMapping("/page")
  @Operation(summary = "分页查询", description = "根据条件分页获取学院与组织信息")
  public ResponseEntity<?> page(@RequestBody DepartmentPageRequest pageRequest, HttpServletRequest request) {
    requireAdmin(request);
    LambdaQueryWrapper<Department> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.orderByDesc(Department::getSort, Department::getId);

    String keyword = pageRequest.getKeyword();
    if (StringUtils.hasText(keyword)) {
      queryWrapper.like(Department::getName, keyword);
    }

    Page<Department> page = departmentService.page(
      PageUtils.page(pageRequest.getPageNum(), pageRequest.getPageSize()),
      queryWrapper
    );
    fillEmployeeCount(page.getRecords());
    return ResponseEntity.ok(page);
  }

  /**
   * 获取所有学院与组织列表
   * GET /api/departments/list
   */
  @GetMapping("/list")
  @Operation(summary = "学院与组织列表", description = "获取所有学院与组织")
  public ResponseEntity<?> list(HttpServletRequest request) {
    requireAdmin(request);
    List<Department> departments = departmentService.page(PageUtils.page(1, PageUtils.MAX_PAGE_SIZE)).getRecords();
    fillEmployeeCount(departments);
    return ResponseEntity.ok(departments);
  }

  /**
   * 获取指定id的学院或组织
   * GET /api/departments/{id}
   */
  @GetMapping("/{id}")
  @Operation(summary = "获取学院与组织详情", description = "根据ID获取学院或组织详细信息")
  public ResponseEntity<?> get(@PathVariable Long id, HttpServletRequest request) {
    requireAdmin(request);
    Department department = departmentService.getById(id);
    if (department == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "此学院或组织不存在");
    }
    fillEmployeeCount(department);
    return ResponseEntity.ok(department);
  }

  /**
   * 保存学院或组织
   * POST /api/departments
   */
  @PostMapping
  @Operation(summary = "保存学院与组织", description = "保存学院或组织详细信息")
  public ResponseEntity<?> save(@RequestBody Department department, HttpServletRequest request) {
    requireAdmin(request);
    departmentService.save(department);
    return ResponseEntity.ok("保存成功");
  }

  /**
   * 修改学院或组织
   * PUT /api/departments/{id}
   */
  @PutMapping("/{id}")
  @Operation(summary = "修改学院与组织", description = "修改学院或组织详细信息")
  public ResponseEntity<?> update(@PathVariable Long id, @RequestBody Department department, HttpServletRequest request) {
    requireAdmin(request);
    department.setId(id);
    departmentService.updateById(department);
    return ResponseEntity.ok("修改成功");
  }

  /**
   * 删除学院或组织
   * DELETE /api/departments/{id}
   */
  @DeleteMapping("/{id}")
  @Operation(summary = "删除学院与组织", description = "根据ID删除学院或组织")
  public ResponseEntity<?> delete(@PathVariable Long id, HttpServletRequest request) {
    requireAdmin(request);
    Department department = departmentService.getById(id);
    if (department == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "此学院或组织不存在");
    }
    departmentService.removeById(id);
    return ResponseEntity.ok("删除成功");
  }

  /**
   * 批量删除学院或组织
   * POST /api/departments/deleteByIds
   */
  @PostMapping("/deleteByIds")
  @Operation(summary = "批量删除学院与组织", description = "批量删除学院或组织数据")
  public ResponseEntity<?> deleteByIds(@RequestBody List<Long> ids, HttpServletRequest request) {
    requireAdmin(request);
    departmentService.removeBatchByIds(ids);
    return ResponseEntity.ok("批量删除成功");
  }

  private void requireAdmin(HttpServletRequest request) {
    Employee employee = employeeService.getById(getLoginUserId(request));
    if (!isAdmin(employee)) {
      throw new BusinessException(HttpStatus.FORBIDDEN.value(), "没有权限操作");
    }
  }

  private Long getLoginUserId(HttpServletRequest request) {
    Object userId = request.getAttribute("loginUserId");
    if (userId instanceof Number number) {
      return number.longValue();
    }
    return -1L;
  }

  private void fillEmployeeCount(List<Department> departments) {
    List<Long> departmentIds = departments.stream()
      .map(Department::getId)
      .filter(Objects::nonNull)
      .toList();

    if (departmentIds.isEmpty()) {
      return;
    }

    QueryWrapper<Employee> wrapper = new QueryWrapper<>();
    wrapper.select("department_id", "COUNT(*) AS employee_count")
      .in("department_id", departmentIds)
      .groupBy("department_id");

    Map<Long, Long> countMap = new HashMap<>();
    employeeService.listMaps(wrapper).forEach(row -> {
      Object departmentId = row.get("department_id");
      Object employeeCount = row.get("employee_count");
      if (departmentId instanceof Number id && employeeCount instanceof Number count) {
        countMap.put(id.longValue(), count.longValue());
      }
    });

    departments.forEach(department -> department.setEmployeeCount(
      countMap.getOrDefault(department.getId(), 0L)
    ));
  }

  private void fillEmployeeCount(Department department) {
    if (department.getId() == null) {
      department.setEmployeeCount(0L);
      return;
    }

    Long employeeCount = employeeService.count(
      new LambdaQueryWrapper<Employee>().eq(Employee::getDepartmentId, department.getId())
    );
    department.setEmployeeCount(employeeCount);
  }

  private boolean isAdmin(Employee employee) {
    if (employee == null) {
      return false;
    }
    String position = employee.getPosition();
    if (position != null && (position.contains("管理员") || position.equalsIgnoreCase("Admin"))) {
      return true;
    }
    String realName = employee.getRealName();
    return realName != null && (realName.contains("管理员") || realName.equalsIgnoreCase("Admin"));
  }

  public static class DepartmentPageRequest {
    private Integer pageNum = 1;
    private Integer pageSize = 10;
    private String keyword;

    public Integer getPageNum() {
      return PageUtils.pageNum(pageNum);
    }

    public void setPageNum(Integer pageNum) {
      this.pageNum = pageNum;
    }

    public Integer getPageSize() {
      return PageUtils.pageSize(pageSize);
    }

    public void setPageSize(Integer pageSize) {
      this.pageSize = pageSize;
    }

    public String getKeyword() {
      return keyword;
    }

    public void setKeyword(String keyword) {
      this.keyword = keyword;
    }
  }
}
