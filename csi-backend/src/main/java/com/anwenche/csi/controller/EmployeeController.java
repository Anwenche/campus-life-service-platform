package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.service.EmployeeService;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.service.cache.HomeCacheInvalidationService;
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

import java.util.List;

@Slf4j
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/employees")
@Tag(name = "校园用户管理", description = "校园用户相关接口")
public class EmployeeController {
  private final EmployeeService employeeService;
  private final PermissionService permissionService;
  private final HomeCacheInvalidationService homeCacheInvalidationService;

  /**
   * 按照指定条件分页获取校园用户
   * POST /api/employees/page
   * @param pageRequest:{"pageNum":1,"pageSize":10,"keyword":""}
   */
  @PostMapping("/page")
  @Operation(summary = "分页查询", description = "根据条件分页获取校园用户信息")
  public ResponseEntity<?> page(@RequestBody EmployeePageRequest pageRequest, HttpServletRequest request) {
    QueryWrapper<Employee> queryWrapper = new QueryWrapper<>();
    queryWrapper.orderByDesc("e.id");

    String keyword = pageRequest.getKeyword();
    if (StringUtils.hasText(keyword)) {
      queryWrapper.and(wrapper -> wrapper
        .like("e.username", keyword)
        .or()
        .like("e.email", keyword));
    }

    Long departmentId = pageRequest.getDepartmentId();
    if (departmentId != null) {
      queryWrapper.eq("e.department_id", departmentId);
    }

    if (!currentUserIsAdmin(request)) {
      queryWrapper.eq("e.id", getLoginUserId(request));
    }

    Page<Employee> page = employeeService.selectEmployeePage(
      PageUtils.page(pageRequest.getPageNum(), pageRequest.getPageSize()),
      queryWrapper
    );
    return ResponseEntity.ok(page);
  }

  /**
   * 获取所有校园用户列表
   * GET /api/employees/list
   */
  @GetMapping("/list")
  @Operation(summary = "校园用户列表", description = "获取所有校园用户")
  public ResponseEntity<?> list(HttpServletRequest request) {
    log.debug("list");
    if (!currentUserIsAdmin(request)) {
      Employee employee = employeeService.getById(getLoginUserId(request));
      return ResponseEntity.ok(employee == null ? List.of() : List.of(employee));
    }
    return ResponseEntity.ok(employeeService.page(PageUtils.page(1, PageUtils.MAX_PAGE_SIZE)).getRecords());
  }

  /**
   * 获取校园用户总数
   * GET /api/employees/count
   */
  @GetMapping("/count")
  @Operation(summary = "校园用户总数", description = "获取校园用户总数")
  public ResponseEntity<?> count() {
    return ResponseEntity.ok(employeeService.count());
  }

  /**
   * 获取指定id的校园用户
   * GET /api/employees/{id}
   */
  @GetMapping("/{id}")
  @Operation(summary = "获取校园用户详情", description = "根据ID获取校园用户详细信息")
  public ResponseEntity<?> get(@PathVariable Long id, HttpServletRequest request) {
    Employee employee = employeeService.getById(id);
    if(employee == null){
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "此校园用户不存在");
    }
    if (!currentUserIsAdmin(request) && !id.equals(getLoginUserId(request))) {
      throw new BusinessException(HttpStatus.FORBIDDEN.value(), "没有权限访问此校园用户");
    }
    return ResponseEntity.ok(employee);
  }

  /**
   * 保存校园用户
   * POST /api/employees
   * @param employee:{"username":"xxx","password":"xxx"}
   */
  @PostMapping
  @Operation(summary = "保存校园用户", description = "保存校园用户详细信息")
  public ResponseEntity<?> save(@RequestBody Employee employee, HttpServletRequest request) {
    requireAdmin(request);
    employee.setAvatar("https://api.dicebear.com/7.x/avataaars/svg?seed=" + employee.getUsername());
    boolean saved = employeeService.save(employee);
    if(saved){
      permissionService.ensureDefaultRole(employee.getId());
      homeCacheInvalidationService.evictStatistics();
      return ResponseEntity.ok("保存成功");
    }else{
      return ResponseEntity.ok("保存失败");
    }
  }

  /**
   * 修改校园用户
   * PUT /api/employees/{id}
   * @param id:id
   * @param employee:{"username":"xxx","password":"xxx"}
   */
  @PutMapping("/{id}")
  @Operation(summary = "修改校园用户", description = "修改校园用户详细信息")
  public ResponseEntity<?> update(@PathVariable Long id,@RequestBody Employee employee, HttpServletRequest request) {
    if (!currentUserIsAdmin(request) && !id.equals(getLoginUserId(request))) {
      throw new BusinessException(HttpStatus.FORBIDDEN.value(), "没有权限修改此校园用户");
    }
    employee.setId(id);
    boolean updated = employeeService.updateById(employee);
    if(updated){
      return ResponseEntity.ok("修改成功");
    }else{
      return ResponseEntity.ok("修改失败");
    }
  }

  /**
   * 删除校园用户
   * DELETE /api/employees/{id}
   * @param id:{"username":"xxx","password":"xxx"}
   */
  @DeleteMapping("/{id}")
  @Operation(summary = "删除校园用户", description = "根据ID删除校园用户")
  public ResponseEntity<?> delete(@PathVariable Long id, HttpServletRequest request) {
    requireAdmin(request);
    Employee employee = employeeService.getById(id);
    if(employee == null){
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "此校园用户不存在");
    }
    employeeService.removeById(id);
    homeCacheInvalidationService.evictStatistics();
    return ResponseEntity.ok("删除成功");
  }

  /**
   * 批量删除
   * POST /api/employees/deleteByIds
   * @param ids:校园用户ID集合
   */
  @PostMapping("/deleteByIds")
  @Operation(summary = "批量删除校园用户", description = "批量删除校园用户数据")
  public ResponseEntity<?> deleteByIds(@RequestBody List<Long> ids, HttpServletRequest request) {
    requireAdmin(request);
    employeeService.removeBatchByIds(ids);
    homeCacheInvalidationService.evictStatistics();
    return ResponseEntity.ok("批量删除成功");
  }

  /**
   * 切换校园用户状态
   * PUT /api/employees/status/{id}
   * @param id:校园用户ID
   */
  @PutMapping("/status/{id}")
  @Operation(summary = "切换校园用户状态", description = "切换校园用户状态-禁用-正常")
  public ResponseEntity<?> toggleStatus(@PathVariable Long id, HttpServletRequest request) {
    requireAdmin(request);
    Employee employee = employeeService.getById(id);
    if (employee == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "此校园用户不存在");
    }
    employee.setStatus(employee.getStatus() == 1 ? 0 : 1);
    employeeService.updateById(employee);
    return ResponseEntity.ok("状态切换成功");
  }

  private void requireAdmin(HttpServletRequest request) {
    permissionService.requirePermission(request, "system:employee:manage");
  }

  private boolean currentUserIsAdmin(HttpServletRequest request) {
    return permissionService.currentUserIsAdmin(request);
  }

  private Long getLoginUserId(HttpServletRequest request) {
    return permissionService.getLoginUserId(request);
  }

  public static class EmployeePageRequest {
    private Integer pageNum = 1;
    private Integer pageSize = 10;
    private String keyword;
    private Long departmentId;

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

    public Long getDepartmentId() {
      return departmentId;
    }

    public void setDepartmentId(Long departmentId) {
      this.departmentId = departmentId;
    }
  }
}
