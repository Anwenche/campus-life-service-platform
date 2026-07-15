package com.anwenche.csi.controller;

import com.anwenche.csi.dto.request.AttendanceSignRequest;
import com.anwenche.csi.service.CourseAttendanceService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/course-attendance")
@Tag(name = "课程签到", description = "按学生、教师、管理员数据范围管理课程签到")
public class CourseAttendanceController {
  private final CourseAttendanceService courseAttendanceService;

  @GetMapping("/overview")
  @Operation(summary = "角色签到概览", description = "学生、教师和管理员返回不同的签到首页数据")
  public ResponseEntity<?> overview() {
    return ResponseEntity.ok(courseAttendanceService.overview());
  }

  @GetMapping("/courses")
  @Operation(summary = "课程列表", description = "按当前角色的数据范围返回课程")
  public ResponseEntity<?> courses(@RequestParam(defaultValue = "1") Integer pageNum,
                                   @RequestParam(defaultValue = "10") Integer pageSize,
                                   @RequestParam(required = false) String keyword) {
    return ResponseEntity.ok(courseAttendanceService.pageCourses(pageNum, pageSize, keyword));
  }

  @PostMapping("/courses/join")
  @Operation(summary = "课程码加入课程", description = "学生通过课程码加入课程")
  public ResponseEntity<?> joinCourse(@RequestBody Map<String, Object> payload) {
    return ResponseEntity.ok(courseAttendanceService.joinCourse(String.valueOf(payload.getOrDefault("courseCode", ""))));
  }

  @GetMapping("/records")
  @Operation(summary = "签到记录", description = "学生只能查看自己，教师只能查看自己课程，管理员必须从课程进入")
  public ResponseEntity<?> records(@RequestParam(defaultValue = "1") Integer pageNum,
                                   @RequestParam(defaultValue = "10") Integer pageSize,
                                   @RequestParam(required = false) Long courseId,
                                   @RequestParam(required = false) Long studentId) {
    return ResponseEntity.ok(courseAttendanceService.pageRecords(pageNum, pageSize, courseId, studentId));
  }

  @PostMapping("/sessions")
  @Operation(summary = "发起签到", description = "教师只能为自己课程发起签到")
  public ResponseEntity<?> createSession(@RequestBody Map<String, Object> payload) {
    return ResponseEntity.ok(courseAttendanceService.createSession(payload));
  }

  @GetMapping("/sessions")
  @Operation(summary = "签到场次", description = "按角色返回可访问的课程签到场次")
  public ResponseEntity<?> sessions(@RequestParam(defaultValue = "1") Integer pageNum,
                                    @RequestParam(defaultValue = "10") Integer pageSize,
                                    @RequestParam(required = false) Long courseId,
                                    @RequestParam(required = false) Boolean activeOnly) {
    return ResponseEntity.ok(courseAttendanceService.pageSessions(pageNum, pageSize, courseId, activeOnly));
  }

  @PostMapping("/sessions/{id}/sign")
  @Operation(summary = "学生签到", description = "学生只能给自己已加入课程的签到活动签到")
  public ResponseEntity<?> sign(@PathVariable Long id,
                                @RequestBody(required = false) AttendanceSignRequest payload,
                                HttpServletRequest request) {
    return ResponseEntity.ok(courseAttendanceService.sign(id, payload, request));
  }

  @GetMapping("/appeals")
  @Operation(summary = "申诉列表", description = "按角色返回请假和签到申诉")
  public ResponseEntity<?> appeals(@RequestParam(defaultValue = "1") Integer pageNum,
                                   @RequestParam(defaultValue = "10") Integer pageSize,
                                   @RequestParam(required = false) Long courseId) {
    return ResponseEntity.ok(courseAttendanceService.pageAppeals(pageNum, pageSize, courseId));
  }

  @PostMapping("/records/{id}/appeals")
  @Operation(summary = "提交申诉", description = "学生只能对自己的签到记录提交申诉")
  public ResponseEntity<?> submitAppeal(@PathVariable Long id, @RequestBody Map<String, Object> payload) {
    return ResponseEntity.ok(courseAttendanceService.submitAppeal(id, payload));
  }

  @PatchMapping("/appeals/{id}")
  @Operation(summary = "处理申诉", description = "教师处理自己课程申诉，管理员可处理课程治理申诉")
  public ResponseEntity<?> handleAppeal(@PathVariable Long id, @RequestBody Map<String, Object> payload) {
    return ResponseEntity.ok(courseAttendanceService.handleAppeal(id, payload));
  }

  @PatchMapping("/records/{id}")
  @Operation(summary = "修改签到记录", description = "管理员修改必须填写原因，教师只能修改自己课程记录")
  public ResponseEntity<?> updateRecord(@PathVariable Long id, @RequestBody Map<String, Object> payload) {
    return ResponseEntity.ok(courseAttendanceService.updateRecord(id, payload));
  }
}
