package com.example.csi.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.csi.dto.response.AttendanceResponse;
import com.example.csi.entity.Attendance;
import com.example.csi.service.AttendanceService;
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
 * 考勤控制器
 */
@RestController
@RequestMapping("/api/attendances")
@RequiredArgsConstructor
@Tag(name = "考勤管理", description = "考勤记录管理相关接口")
public class AttendanceController {

  private final AttendanceService attendanceService;

  @GetMapping
  @Operation(summary = "分页查询考勤", description = "分页查询考勤记录")
  public ResponseEntity<Map<String, Object>> page(
          @RequestParam(defaultValue = "1") Integer pageNum,
          @RequestParam(defaultValue = "10") Integer pageSize,
          @RequestParam(required = false) Long employeeId,
          @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate startDate,
          @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate endDate) {

    Page<Attendance> page = new Page<>(pageNum, pageSize);
    IPage<AttendanceResponse> result = attendanceService.page(page, employeeId, startDate, endDate);

    Map<String, Object> response = new HashMap<>();
    response.put("records", result.getRecords());
    response.put("total", result.getTotal());
    response.put("pageNum", result.getCurrent());
    response.put("pageSize", result.getSize());

    return ResponseEntity.ok(response);
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取考勤详情", description = "根据ID获取考勤详情")
  public ResponseEntity<AttendanceResponse> getById(@PathVariable Long id) {
    Attendance attendance = attendanceService.getById(id);
    if (attendance == null) {
      return ResponseEntity.notFound().build();
    }
    return ResponseEntity.ok(attendanceService.convertToResponse(attendance));
  }

  @PostMapping
  @Operation(summary = "创建考勤记录", description = "创建考勤记录")
  public ResponseEntity<AttendanceResponse> create(@RequestBody Attendance attendance) {
    attendanceService.save(attendance);
    return ResponseEntity.status(HttpStatus.CREATED).body(attendanceService.convertToResponse(attendance));
  }

  @PutMapping("/{id}")
  @Operation(summary = "更新考勤记录", description = "更新考勤记录")
  public ResponseEntity<AttendanceResponse> update(@PathVariable Long id, @RequestBody Attendance attendance) {
    attendance.setId(id);
    attendanceService.updateById(attendance);
    return ResponseEntity.ok(attendanceService.convertToResponse(attendanceService.getById(id)));
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除考勤记录", description = "删除考勤记录")
  public ResponseEntity<Void> delete(@PathVariable Long id) {
    attendanceService.removeById(id);
    return ResponseEntity.noContent().build();
  }

  @GetMapping("/current-month/{employeeId}")
  @Operation(summary = "获取当月考勤", description = "获取员工当月考勤记录")
  public ResponseEntity<List<AttendanceResponse>> getCurrentMonthRecords(@PathVariable Long employeeId) {
    List<AttendanceResponse> list = attendanceService.getCurrentMonthRecords(employeeId);
    return ResponseEntity.ok(list);
  }

  @PostMapping("/check-in/{employeeId}")
  @Operation(summary = "打卡上班", description = "员工打卡上班")
  public ResponseEntity<AttendanceResponse> checkIn(@PathVariable Long employeeId) {
    AttendanceResponse response = attendanceService.checkIn(employeeId);
    return ResponseEntity.ok(response);
  }

  @PostMapping("/check-out/{employeeId}")
  @Operation(summary = "打卡下班", description = "员工打卡下班")
  public ResponseEntity<AttendanceResponse> checkOut(@PathVariable Long employeeId) {
    AttendanceResponse response = attendanceService.checkOut(employeeId);
    return ResponseEntity.ok(response);
  }
}
