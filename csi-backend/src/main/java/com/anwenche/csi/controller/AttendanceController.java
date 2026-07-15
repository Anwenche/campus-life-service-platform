package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.dto.response.AttendanceResponse;
import com.anwenche.csi.entity.Attendance;
import com.anwenche.csi.service.AttendanceService;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.util.LoginUserHolder;
import com.anwenche.csi.util.PageUtils;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 校园签到控制器。
 */
@RestController
@RequestMapping("/api/attendances")
@RequiredArgsConstructor
@Tag(name = "校园签到", description = "课堂、活动、讲座与志愿服务签到接口")
public class AttendanceController {
  private final AttendanceService attendanceService;
  private final PermissionService permissionService;

  @GetMapping
  @Operation(summary = "分页查询签到", description = "分页查询课堂、活动与讲座签到记录")
  public ResponseEntity<Map<String, Object>> page(
    @RequestParam(defaultValue = "1") Integer pageNum,
    @RequestParam(defaultValue = "10") Integer pageSize,
    @RequestParam(required = false) Long employeeId,
    @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate startDate,
    @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate endDate) {

    Long queryEmployeeId = currentUserIsAdmin() ? employeeId : LoginUserHolder.getLoginResponseId();
    Page<Attendance> page = PageUtils.page(pageNum, pageSize);
    IPage<AttendanceResponse> result = attendanceService.page(page, queryEmployeeId, startDate, endDate);

    Map<String, Object> response = new HashMap<>();
    response.put("records", result.getRecords());
    response.put("total", result.getTotal());
    response.put("pageNum", result.getCurrent());
    response.put("pageSize", result.getSize());
    return ResponseEntity.ok(response);
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取签到详情", description = "根据ID获取签到详情")
  public ResponseEntity<AttendanceResponse> getById(@PathVariable Long id) {
    Attendance attendance = attendanceService.getById(id);
    if (attendance == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "签到记录不存在");
    }
    checkOwnerOrAdmin(attendance.getEmployeeId());
    return ResponseEntity.ok(attendanceService.convertToResponse(attendance));
  }

  @PostMapping
  @Operation(summary = "创建签到记录", description = "创建签到记录")
  public ResponseEntity<AttendanceResponse> create(@RequestBody Attendance attendance) {
    requireAdmin();
    attendanceService.save(attendance);
    return ResponseEntity.status(HttpStatus.CREATED).body(attendanceService.convertToResponse(attendance));
  }

  @PutMapping("/{id}")
  @Operation(summary = "更新签到记录", description = "更新签到记录")
  public ResponseEntity<AttendanceResponse> update(@PathVariable Long id, @RequestBody Attendance attendance) {
    requireAdmin();
    attendance.setId(id);
    attendanceService.updateById(attendance);
    return ResponseEntity.ok(attendanceService.convertToResponse(attendanceService.getById(id)));
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除签到记录", description = "删除签到记录")
  public ResponseEntity<Void> delete(@PathVariable Long id) {
    requireAdmin();
    attendanceService.removeById(id);
    return ResponseEntity.noContent().build();
  }

  @GetMapping("/current-month/{employeeId}")
  @Operation(summary = "获取当月签到", description = "获取签到人当月签到记录")
  public ResponseEntity<List<AttendanceResponse>> getCurrentMonthRecords(@PathVariable Long employeeId) {
    checkOwnerOrAdmin(employeeId);
    return ResponseEntity.ok(attendanceService.getCurrentMonthRecords(employeeId));
  }

  @PostMapping("/check-in/{employeeId}")
  @Operation(summary = "签到", description = "校园用户签到")
  public ResponseEntity<AttendanceResponse> checkIn(@PathVariable Long employeeId) {
    checkOwnerOrAdmin(employeeId);
    return ResponseEntity.ok(attendanceService.checkIn(employeeId));
  }

  @PostMapping("/check-out/{employeeId}")
  @Operation(summary = "签退", description = "校园用户签退")
  public ResponseEntity<AttendanceResponse> checkOut(@PathVariable Long employeeId) {
    checkOwnerOrAdmin(employeeId);
    return ResponseEntity.ok(attendanceService.checkOut(employeeId));
  }

  private void checkOwnerOrAdmin(Long employeeId) {
    if (currentUserIsAdmin() || employeeId.equals(LoginUserHolder.getLoginResponseId())) {
      return;
    }
    throw new BusinessException(HttpStatus.FORBIDDEN.value(), "没有权限操作");
  }

  private void requireAdmin() {
    if (!currentUserIsAdmin()) {
      throw new BusinessException(HttpStatus.FORBIDDEN.value(), "没有权限操作");
    }
  }

  private boolean currentUserIsAdmin() {
    return permissionService.isAdmin(LoginUserHolder.getLoginResponseId());
  }
}
