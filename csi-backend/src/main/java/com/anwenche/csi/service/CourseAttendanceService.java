package com.anwenche.csi.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.dto.request.AttendanceSignRequest;
import com.anwenche.csi.entity.AttendanceAppeal;
import com.anwenche.csi.entity.AttendanceOperationLog;
import com.anwenche.csi.entity.AttendanceRecord;
import com.anwenche.csi.entity.AttendanceSession;
import com.anwenche.csi.entity.Course;
import com.anwenche.csi.entity.CourseEnrollment;
import com.anwenche.csi.entity.CourseTeacher;
import com.anwenche.csi.entity.Department;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.mapper.AttendanceAppealMapper;
import com.anwenche.csi.mapper.AttendanceOperationLogMapper;
import com.anwenche.csi.mapper.AttendanceRecordMapper;
import com.anwenche.csi.mapper.AttendanceSessionMapper;
import com.anwenche.csi.mapper.CourseEnrollmentMapper;
import com.anwenche.csi.mapper.CourseMapper;
import com.anwenche.csi.mapper.CourseTeacherMapper;
import com.anwenche.csi.mapper.DepartmentMapper;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.util.LoginUserHolder;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CourseAttendanceService {
  private static final int DEFAULT_PAGE_SIZE = 10;
  private static final int MAX_PAGE_SIZE = 100;
  private static final Set<String> LOCATION_MODES = Set.of("LOCATION", "LOCATION_AND_CODE");
  private static final Set<String> CODE_MODES = Set.of("CODE", "QR_CODE", "LOCATION_AND_CODE");
  private static final Set<String> VALID_SESSION_STATUS = Set.of(
    "DRAFT", "SCHEDULED", "OPEN", "PAUSED", "CLOSED", "CANCELLED"
  );
  private static final Set<String> VALID_RECORD_STATUS = Set.of(
    "PRESENT", "LATE", "ABSENT", "LEAVE", "EXCUSED", "PENDING_REVIEW"
  );

  private final PermissionService permissionService;
  private final CourseMapper courseMapper;
  private final CourseTeacherMapper courseTeacherMapper;
  private final CourseEnrollmentMapper enrollmentMapper;
  private final AttendanceSessionMapper sessionMapper;
  private final AttendanceRecordMapper recordMapper;
  private final AttendanceAppealMapper appealMapper;
  private final AttendanceOperationLogMapper operationLogMapper;
  private final EmployeeMapper employeeMapper;
  private final DepartmentMapper departmentMapper;
  private final GeoDistanceService geoDistanceService;
  private final DynamicAttendanceCodeService dynamicAttendanceCodeService;

  @Transactional(readOnly = true)
  public Map<String, Object> overview() {
    Long currentUserId = currentUserId();
    if (isAdmin(currentUserId)) {
      return adminOverview();
    }
    if (isTeacher(currentUserId)) {
      return teacherOverview(currentUserId);
    }
    return studentOverview(currentUserId);
  }

  @Transactional(readOnly = true)
  public Map<String, Object> pageCourses(Integer pageNum, Integer pageSize, String keyword) {
    Long currentUserId = currentUserId();
    List<Long> scopedCourseIds = scopedCourseIds(currentUserId);
    if (!isAdmin(currentUserId) && scopedCourseIds.isEmpty()) {
      return emptyPage(pageNum, pageSize);
    }

    LambdaQueryWrapper<Course> wrapper = new LambdaQueryWrapper<Course>()
      .orderByDesc(Course::getStatus)
      .orderByDesc(Course::getCreatedAt);
    if (!isAdmin(currentUserId)) {
      wrapper.in(Course::getId, scopedCourseIds);
    }
    if (StringUtils.hasText(keyword)) {
      wrapper.and(w -> w.like(Course::getCourseName, keyword.trim())
        .or()
        .like(Course::getCourseCode, keyword.trim())
        .or()
        .like(Course::getCollegeName, keyword.trim()));
    }

    Page<Course> page = courseMapper.selectPage(new Page<>(safePageNum(pageNum), safePageSize(pageSize)), wrapper);
    List<Map<String, Object>> records = attachCourseTeachers(page.getRecords());
    return pageResult(page.getCurrent(), page.getSize(), page.getTotal(), records);
  }

  @Transactional(readOnly = true)
  public Map<String, Object> pageRecords(Integer pageNum, Integer pageSize, Long courseId, Long studentId) {
    Long currentUserId = currentUserId();
    LambdaQueryWrapper<AttendanceRecord> wrapper = new LambdaQueryWrapper<AttendanceRecord>()
      .orderByDesc(AttendanceRecord::getSignInTime)
      .orderByDesc(AttendanceRecord::getCreatedAt);

    if (isAdmin(currentUserId)) {
      if (courseId == null) {
        throw forbidden("管理员请从课程详情进入签到明细");
      }
      wrapper.eq(AttendanceRecord::getCourseId, courseId);
    } else if (isTeacher(currentUserId)) {
      List<Long> courseIds = teacherCourseIds(currentUserId);
      if (courseIds.isEmpty()) {
        return emptyPage(pageNum, pageSize);
      }
      if (courseId != null) {
        requireCourseInScope(courseId, courseIds, "不能查看其他教师的课程签到");
        wrapper.eq(AttendanceRecord::getCourseId, courseId);
      } else {
        wrapper.in(AttendanceRecord::getCourseId, courseIds);
      }
    } else {
      wrapper.eq(AttendanceRecord::getStudentId, currentUserId);
      if (courseId != null) {
        wrapper.eq(AttendanceRecord::getCourseId, courseId);
      }
    }

    if (studentId != null && (isAdmin(currentUserId) || isTeacher(currentUserId))) {
      wrapper.eq(AttendanceRecord::getStudentId, studentId);
    }

    Page<AttendanceRecord> page = recordMapper.selectPage(new Page<>(safePageNum(pageNum), safePageSize(pageSize)), wrapper);
    List<Map<String, Object>> records = attachRecordDisplay(page.getRecords());
    return pageResult(page.getCurrent(), page.getSize(), page.getTotal(), records);
  }

  @Transactional(readOnly = true)
  public Map<String, Object> pageSessions(Integer pageNum, Integer pageSize, Long courseId, Boolean activeOnly) {
    Long currentUserId = currentUserId();
    List<Long> courseIds = scopedCourseIds(currentUserId);
    LambdaQueryWrapper<AttendanceSession> wrapper = new LambdaQueryWrapper<AttendanceSession>()
      .orderByDesc(AttendanceSession::getStartTime);

    if (!isAdmin(currentUserId)) {
      if (courseIds.isEmpty()) {
        return emptyPage(pageNum, pageSize);
      }
      if (courseId != null) {
        requireCourseInScope(courseId, courseIds, "不能查看其他课程的签到场次");
        wrapper.eq(AttendanceSession::getCourseId, courseId);
      } else {
        wrapper.in(AttendanceSession::getCourseId, courseIds);
      }
    } else if (courseId != null) {
      wrapper.eq(AttendanceSession::getCourseId, courseId);
    }

    if (Boolean.TRUE.equals(activeOnly)) {
      wrapper.eq(AttendanceSession::getStatus, "OPEN");
    }

    Page<AttendanceSession> page = sessionMapper.selectPage(new Page<>(safePageNum(pageNum), safePageSize(pageSize)), wrapper);
    Map<Long, Course> courseMap = courseMap(page.getRecords().stream().map(AttendanceSession::getCourseId).toList());
    List<Map<String, Object>> records = page.getRecords().stream()
      .map(session -> sessionDisplay(session, courseMap, currentUserId))
      .toList();
    return pageResult(page.getCurrent(), page.getSize(), page.getTotal(), records);
  }

  @Transactional(readOnly = true)
  public Map<String, Object> pageAppeals(Integer pageNum, Integer pageSize, Long courseId) {
    Long currentUserId = currentUserId();
    LambdaQueryWrapper<AttendanceAppeal> wrapper = new LambdaQueryWrapper<AttendanceAppeal>()
      .orderByDesc(AttendanceAppeal::getCreatedAt);

    if (isAdmin(currentUserId)) {
      if (courseId != null) {
        wrapper.eq(AttendanceAppeal::getCourseId, courseId);
      }
    } else if (isTeacher(currentUserId)) {
      List<Long> courseIds = teacherCourseIds(currentUserId);
      if (courseIds.isEmpty()) {
        return emptyPage(pageNum, pageSize);
      }
      if (courseId != null) {
        requireCourseInScope(courseId, courseIds, "不能处理其他教师课程的申诉");
        wrapper.eq(AttendanceAppeal::getCourseId, courseId);
      } else {
        wrapper.in(AttendanceAppeal::getCourseId, courseIds);
      }
    } else {
      wrapper.eq(AttendanceAppeal::getStudentId, currentUserId);
    }

    Page<AttendanceAppeal> page = appealMapper.selectPage(new Page<>(safePageNum(pageNum), safePageSize(pageSize)), wrapper);
    List<Map<String, Object>> records = attachAppealDisplay(page.getRecords());
    return pageResult(page.getCurrent(), page.getSize(), page.getTotal(), records);
  }

  @Transactional
  public Map<String, Object> joinCourse(String courseCode) {
    Long currentUserId = currentUserId();
    if (!isStudent(currentUserId)) {
      throw forbidden("只有学生可以通过课程码加入课程");
    }
    Course course = courseMapper.selectOne(new LambdaQueryWrapper<Course>()
      .eq(Course::getCourseCode, courseCode)
      .eq(Course::getStatus, 1)
      .last("LIMIT 1"));
    if (course == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "课程码不存在或课程已停用");
    }
    CourseEnrollment exists = enrollmentMapper.selectOne(new LambdaQueryWrapper<CourseEnrollment>()
      .eq(CourseEnrollment::getCourseId, course.getId())
      .eq(CourseEnrollment::getStudentId, currentUserId)
      .last("LIMIT 1"));
    if (exists == null) {
      CourseEnrollment enrollment = new CourseEnrollment();
      enrollment.setCourseId(course.getId());
      enrollment.setStudentId(currentUserId);
      enrollment.setStatus(1);
      enrollment.setJoinedAt(LocalDateTime.now());
      enrollmentMapper.insert(enrollment);
    }
    return courseDisplay(course, Map.of(course.getId(), List.of()));
  }

  @Transactional
  public Map<String, Object> createSession(Map<String, Object> payload) {
    Long currentUserId = currentUserId();
    Long courseId = numberValue(payload.get("courseId"));
    if (courseId == null) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "请选择课程");
    }
    if (!isAdmin(currentUserId)) {
      requireCourseInScope(courseId, teacherCourseIds(currentUserId), "不能为其他教师课程发起签到");
    }

    String mode = textValue(payload.get("mode"), "LOCATION_AND_CODE").toUpperCase();
    if (!LOCATION_MODES.contains(mode) && !CODE_MODES.contains(mode)) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "INVALID_ATTENDANCE_MODE", "签到模式不合法");
    }
    LocalDateTime now = LocalDateTime.now();
    LocalDateTime startTime = dateTimeValue(payload.get("startTime"), now);
    LocalDateTime normalDeadline = dateTimeValue(payload.get("normalDeadline"), startTime.plusMinutes(10));
    LocalDateTime lateDeadline = dateTimeValue(payload.get("lateDeadline"), normalDeadline.plusMinutes(10));
    LocalDateTime endTime = dateTimeValue(payload.get("endTime"), lateDeadline);
    if (normalDeadline.isBefore(startTime) || lateDeadline.isBefore(normalDeadline) || endTime.isBefore(lateDeadline)) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "INVALID_ATTENDANCE_TIME", "签到时间窗口设置不正确");
    }

    AttendanceSession session = new AttendanceSession();
    session.setCourseId(courseId);
    session.setTitle(textValue(payload.get("title"), textValue(payload.get("sessionName"), "课堂签到")));
    session.setSessionName(session.getTitle());
    session.setMode(mode);
    session.setLocationName(textValue(payload.get("locationName"), textValue(payload.get("location"), "教学楼")));
    session.setLocation(session.getLocationName());
    session.setLatitude(decimalValue(payload.get("latitude")));
    session.setLongitude(decimalValue(payload.get("longitude")));
    session.setAllowedRadiusMeters(intValue(payload.get("allowedRadiusMeters"), 100));
    session.setRequiredAccuracyMeters(intValue(payload.get("requiredAccuracyMeters"), 80));
    session.setStartTime(startTime);
    session.setNormalDeadline(normalDeadline);
    session.setLateDeadline(lateDeadline);
    session.setEndTime(endTime);
    session.setCodeRefreshSeconds(Math.min(Math.max(intValue(payload.get("codeRefreshSeconds"), 60), 30), 60));
    session.setAllowMakeup(booleanValue(payload.get("allowMakeup"), true));
    session.setStatus(startTime.isAfter(now) ? "SCHEDULED" : "OPEN");
    session.setCreatedBy(currentUserId);
    if (needsLocation(mode) && (session.getLatitude() == null || session.getLongitude() == null)) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "LOCATION_REQUIRED", "启用定位签到时必须设置课堂经纬度");
    }
    sessionMapper.insert(session);
    if (needsCode(mode)) {
      refreshDynamicCode(session, LocalDateTime.now());
    }
    return sessionDisplay(session, courseMap(List.of(courseId)), currentUserId);
  }

  @Transactional
  public Map<String, Object> sign(Long sessionId, AttendanceSignRequest request, HttpServletRequest servletRequest) {
    Long currentUserId = currentUserId();
    if (!isStudent(currentUserId)) {
      throw attendanceError(HttpStatus.FORBIDDEN, "ONLY_STUDENT_CAN_SIGN", "只有学生可以完成课程签到");
    }
    AttendanceSession session = sessionMapper.selectById(sessionId);
    if (session == null) {
      throw attendanceError(HttpStatus.NOT_FOUND, "ATTENDANCE_SESSION_NOT_FOUND", "签到活动不存在");
    }
    LocalDateTime now = LocalDateTime.now();
    validateSessionOpen(session, now);

    CourseEnrollment enrollment = enrollmentMapper.selectOne(new LambdaQueryWrapper<CourseEnrollment>()
      .eq(CourseEnrollment::getCourseId, session.getCourseId())
      .eq(CourseEnrollment::getStudentId, currentUserId)
      .eq(CourseEnrollment::getStatus, 1)
      .last("LIMIT 1"));
    if (enrollment == null) {
      throw attendanceError(HttpStatus.FORBIDDEN, "NOT_ENROLLED", "你尚未加入该课程");
    }

    AttendanceRecord record = recordMapper.selectOne(new LambdaQueryWrapper<AttendanceRecord>()
      .eq(AttendanceRecord::getSessionId, sessionId)
      .eq(AttendanceRecord::getStudentId, currentUserId)
      .last("LIMIT 1"));
    if (record != null) {
      throw attendanceError(HttpStatus.CONFLICT, "ALREADY_SIGNED", "你已完成本次签到");
    }

    AttendanceRecord newRecord = new AttendanceRecord();
    newRecord.setSessionId(sessionId);
    newRecord.setCourseId(session.getCourseId());
    newRecord.setStudentId(currentUserId);
    newRecord.setSignTime(now);
    newRecord.setSignInTime(now);
    newRecord.setStatus(resolveSignStatus(session, now));
    newRecord.setIpAddress(clientIp(servletRequest));
    newRecord.setVerificationMethod(normalizedMode(session));

    if (needsLocation(normalizedMode(session))) {
      validateLocation(session, request, newRecord);
    }
    if (needsCode(normalizedMode(session))) {
      validateDynamicCode(session, request, now);
    }
    if (request != null) {
      newRecord.setDeviceFingerprintHash(dynamicAttendanceCodeService.hashDeviceFingerprint(request.getDeviceFingerprint()));
    }

    try {
      recordMapper.insert(newRecord);
    } catch (DuplicateKeyException e) {
      throw attendanceError(HttpStatus.CONFLICT, "ALREADY_SIGNED", "你已完成本次签到");
    }
    return attachRecordDisplay(List.of(newRecord)).get(0);
  }

  @Transactional
  public Map<String, Object> submitAppeal(Long recordId, Map<String, Object> payload) {
    Long currentUserId = currentUserId();
    AttendanceRecord record = recordMapper.selectById(recordId);
    if (record == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "签到记录不存在");
    }
    if (!Objects.equals(record.getStudentId(), currentUserId)) {
      throw forbidden("不能为其他学生提交申诉");
    }
    AttendanceAppeal appeal = new AttendanceAppeal();
    appeal.setRecordId(recordId);
    appeal.setCourseId(record.getCourseId());
    appeal.setStudentId(currentUserId);
    appeal.setReason(textValue(payload.get("reason"), "签到申诉"));
    appeal.setEvidence(textValue(payload.get("evidence"), null));
    appeal.setStatus("PENDING");
    appealMapper.insert(appeal);
    return attachAppealDisplay(List.of(appeal)).get(0);
  }

  @Transactional
  public Map<String, Object> handleAppeal(Long appealId, Map<String, Object> payload) {
    Long currentUserId = currentUserId();
    AttendanceAppeal appeal = appealMapper.selectById(appealId);
    if (appeal == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "申诉不存在");
    }
    if (!isAdmin(currentUserId)) {
      requireCourseInScope(appeal.getCourseId(), teacherCourseIds(currentUserId), "不能处理其他教师课程的申诉");
    }
    String status = textValue(payload.get("status"), "EXCUSED");
    appeal.setStatus(status);
    appeal.setReply(textValue(payload.get("reply"), "已处理"));
    appeal.setHandledBy(currentUserId);
    appeal.setHandledAt(LocalDateTime.now());
    appealMapper.updateById(appeal);
    if ("EXCUSED".equals(status)) {
      AttendanceRecord record = recordMapper.selectById(appeal.getRecordId());
      if (record != null) {
        record.setStatus("EXCUSED");
        recordMapper.updateById(record);
      }
    }
    return attachAppealDisplay(List.of(appeal)).get(0);
  }

  @Transactional
  public Map<String, Object> updateRecord(Long recordId, Map<String, Object> payload) {
    Long currentUserId = currentUserId();
    AttendanceRecord record = recordMapper.selectById(recordId);
    if (record == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "签到记录不存在");
    }
    if (!isAdmin(currentUserId)) {
      requireCourseInScope(record.getCourseId(), teacherCourseIds(currentUserId), "不能修改其他教师课程的签到记录");
    }
    String reason = textValue(payload.get("reason"), null);
    if (isAdmin(currentUserId) && !StringUtils.hasText(reason)) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "管理员修改签到记录必须填写原因");
    }
    String status = textValue(payload.get("status"), record.getStatus());
    if (!VALID_RECORD_STATUS.contains(status)) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "签到状态不合法");
    }
    record.setStatus(status);
    record.setRemark(textValue(payload.get("remark"), record.getRemark()));
    recordMapper.updateById(record);

    AttendanceOperationLog log = new AttendanceOperationLog();
    log.setOperatorId(currentUserId);
    log.setRecordId(recordId);
    log.setCourseId(record.getCourseId());
    log.setAction("UPDATE_RECORD");
    log.setReason(reason);
    operationLogMapper.insert(log);
    return attachRecordDisplay(List.of(record)).get(0);
  }

  private Map<String, Object> adminOverview() {
    long courseTotal = courseMapper.selectCount(null);
    long activeCourseTotal = courseMapper.selectCount(new LambdaQueryWrapper<Course>().eq(Course::getStatus, 1));
    long teacherTotal = distinctCount(courseTeacherMapper.selectList(null).stream().map(CourseTeacher::getTeacherId).toList());
    long studentTotal = distinctCount(enrollmentMapper.selectList(new LambdaQueryWrapper<CourseEnrollment>()
      .eq(CourseEnrollment::getStatus, 1)).stream().map(CourseEnrollment::getStudentId).toList());
    long sessionTotal = sessionMapper.selectCount(null);
    long recordTotal = recordMapper.selectCount(null);
    long validRecordTotal = recordMapper.selectCount(new LambdaQueryWrapper<AttendanceRecord>()
      .in(AttendanceRecord::getStatus, List.of("PRESENT", "LATE", "EXCUSED")));
    BigDecimal averageRate = attendanceRate(validRecordTotal, recordTotal);
    long abnormalCourseTotal = courseMapper.selectList(null).stream()
      .filter(course -> course.getAverageAttendanceRate() != null)
      .filter(course -> course.getAverageAttendanceRate().compareTo(BigDecimal.valueOf(70)) < 0)
      .count();

    Map<String, Object> result = baseOverview("ADMIN");
    result.put("courseTotal", courseTotal);
    result.put("activeCourseTotal", activeCourseTotal);
    result.put("teacherTotal", teacherTotal);
    result.put("studentTotal", studentTotal);
    result.put("sessionTotal", sessionTotal);
    result.put("averageAttendanceRate", averageRate);
    result.put("abnormalCourseTotal", abnormalCourseTotal);
    return result;
  }

  private Map<String, Object> teacherOverview(Long teacherId) {
    List<Long> courseIds = teacherCourseIds(teacherId);
    Map<String, Object> result = baseOverview("TEACHER");
    result.put("courseTotal", courseIds.size());
    result.put("studentTotal", courseIds.isEmpty() ? 0 : distinctCount(enrollmentMapper.selectList(new LambdaQueryWrapper<CourseEnrollment>()
      .in(CourseEnrollment::getCourseId, courseIds)
      .eq(CourseEnrollment::getStatus, 1)).stream().map(CourseEnrollment::getStudentId).toList()));
    result.put("sessionTotal", courseIds.isEmpty() ? 0 : sessionMapper.selectCount(new LambdaQueryWrapper<AttendanceSession>()
      .in(AttendanceSession::getCourseId, courseIds)));
    result.put("pendingAppealTotal", courseIds.isEmpty() ? 0 : appealMapper.selectCount(new LambdaQueryWrapper<AttendanceAppeal>()
      .in(AttendanceAppeal::getCourseId, courseIds)
      .eq(AttendanceAppeal::getStatus, "PENDING")));
    long recordTotal = courseIds.isEmpty() ? 0 : recordMapper.selectCount(new LambdaQueryWrapper<AttendanceRecord>()
      .in(AttendanceRecord::getCourseId, courseIds));
    long validRecordTotal = courseIds.isEmpty() ? 0 : recordMapper.selectCount(new LambdaQueryWrapper<AttendanceRecord>()
      .in(AttendanceRecord::getCourseId, courseIds)
      .in(AttendanceRecord::getStatus, List.of("PRESENT", "LATE", "EXCUSED")));
    result.put("averageAttendanceRate", attendanceRate(validRecordTotal, recordTotal));
    return result;
  }

  private Map<String, Object> studentOverview(Long studentId) {
    List<Long> courseIds = studentCourseIds(studentId);
    Map<String, Object> result = baseOverview("STUDENT");
    result.put("courseTotal", courseIds.size());
    result.put("recordTotal", recordMapper.selectCount(new LambdaQueryWrapper<AttendanceRecord>()
      .eq(AttendanceRecord::getStudentId, studentId)));
    result.put("pendingAppealTotal", appealMapper.selectCount(new LambdaQueryWrapper<AttendanceAppeal>()
      .eq(AttendanceAppeal::getStudentId, studentId)
      .eq(AttendanceAppeal::getStatus, "PENDING")));
    long recordTotal = recordMapper.selectCount(new LambdaQueryWrapper<AttendanceRecord>()
      .eq(AttendanceRecord::getStudentId, studentId));
    long validRecordTotal = recordMapper.selectCount(new LambdaQueryWrapper<AttendanceRecord>()
      .eq(AttendanceRecord::getStudentId, studentId)
      .in(AttendanceRecord::getStatus, List.of("PRESENT", "LATE", "EXCUSED")));
    result.put("averageAttendanceRate", attendanceRate(validRecordTotal, recordTotal));
    result.put("activeSessionTotal", courseIds.isEmpty() ? 0 : sessionMapper.selectCount(new LambdaQueryWrapper<AttendanceSession>()
      .in(AttendanceSession::getCourseId, courseIds)
      .eq(AttendanceSession::getStatus, "OPEN")));
    return result;
  }

  private Map<String, Object> baseOverview(String role) {
    Map<String, Object> result = new LinkedHashMap<>();
    result.put("role", role);
    result.put("statusEnum", VALID_RECORD_STATUS);
    return result;
  }

  private List<Map<String, Object>> attachCourseTeachers(List<Course> courses) {
    if (courses.isEmpty()) {
      return List.of();
    }
    List<Long> courseIds = courses.stream().map(Course::getId).toList();
    List<CourseTeacher> teachers = courseTeacherMapper.selectList(new LambdaQueryWrapper<CourseTeacher>()
      .in(CourseTeacher::getCourseId, courseIds));
    Set<Long> teacherIds = teachers.stream().map(CourseTeacher::getTeacherId).collect(Collectors.toSet());
    Map<Long, Employee> employeeMap = employeeMap(teacherIds);
    Map<Long, List<Map<String, Object>>> teacherMap = teachers.stream()
      .collect(Collectors.groupingBy(CourseTeacher::getCourseId, Collectors.mapping(teacher -> {
        Employee employee = employeeMap.get(teacher.getTeacherId());
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("teacherId", teacher.getTeacherId());
        row.put("teacherName", employee == null ? "未分配教师" : employee.getRealName());
        row.put("teacherRole", teacher.getTeacherRole());
        return row;
      }, Collectors.toList())));
    return courses.stream().map(course -> courseDisplay(course, teacherMap)).toList();
  }

  private List<Map<String, Object>> attachRecordDisplay(List<AttendanceRecord> records) {
    if (records.isEmpty()) {
      return List.of();
    }
    Map<Long, Course> courses = courseMap(records.stream().map(AttendanceRecord::getCourseId).toList());
    Map<Long, AttendanceSession> sessions = sessionMap(records.stream().map(AttendanceRecord::getSessionId).toList());
    Map<Long, Employee> students = employeeMap(records.stream().map(AttendanceRecord::getStudentId).collect(Collectors.toSet()));
    Map<Long, Department> departments = departmentMap(students.values().stream()
      .map(Employee::getDepartmentId)
      .filter(Objects::nonNull)
      .collect(Collectors.toSet()));
    return records.stream().map(record -> {
      Employee student = students.get(record.getStudentId());
      Department department = student == null ? null : departments.get(student.getDepartmentId());
      Course course = courses.get(record.getCourseId());
      AttendanceSession session = sessions.get(record.getSessionId());
      Map<String, Object> row = new LinkedHashMap<>();
      row.put("id", record.getId());
      row.put("courseId", record.getCourseId());
      row.put("courseName", course == null ? "-" : course.getCourseName());
      row.put("courseCode", course == null ? "-" : course.getCourseCode());
      row.put("sessionId", record.getSessionId());
      row.put("sessionName", session == null ? "-" : session.getSessionName());
      row.put("location", session == null ? "-" : session.getLocation());
      row.put("studentId", record.getStudentId());
      row.put("studentName", student == null ? "-" : student.getRealName());
      row.put("account", student == null ? "-" : student.getUsername());
      row.put("collegeName", department == null ? (course == null ? "-" : course.getCollegeName()) : department.getName());
      row.put("identity", student == null ? "-" : student.getPosition());
      row.put("status", record.getStatus());
      row.put("statusName", statusName(record.getStatus()));
      row.put("signTime", record.getSignTime());
      row.put("signInTime", record.getSignInTime());
      row.put("signOutTime", record.getSignOutTime());
      row.put("latitude", record.getLatitude());
      row.put("longitude", record.getLongitude());
      row.put("accuracy", record.getAccuracy());
      row.put("distanceMeters", record.getDistanceMeters());
      row.put("verificationMethod", record.getVerificationMethod());
      row.put("remark", record.getRemark());
      return row;
    }).toList();
  }

  private List<Map<String, Object>> attachAppealDisplay(List<AttendanceAppeal> appeals) {
    if (appeals.isEmpty()) {
      return List.of();
    }
    Map<Long, Course> courses = courseMap(appeals.stream().map(AttendanceAppeal::getCourseId).toList());
    Map<Long, Employee> students = employeeMap(appeals.stream().map(AttendanceAppeal::getStudentId).collect(Collectors.toSet()));
    return appeals.stream().map(appeal -> {
      Course course = courses.get(appeal.getCourseId());
      Employee student = students.get(appeal.getStudentId());
      Map<String, Object> row = new LinkedHashMap<>();
      row.put("id", appeal.getId());
      row.put("recordId", appeal.getRecordId());
      row.put("courseId", appeal.getCourseId());
      row.put("courseName", course == null ? "-" : course.getCourseName());
      row.put("studentId", appeal.getStudentId());
      row.put("studentName", student == null ? "-" : student.getRealName());
      row.put("reason", appeal.getReason());
      row.put("evidence", appeal.getEvidence());
      row.put("status", appeal.getStatus());
      row.put("reply", appeal.getReply());
      row.put("handledBy", appeal.getHandledBy());
      row.put("handledAt", appeal.getHandledAt());
      row.put("createdAt", appeal.getCreatedAt());
      return row;
    }).toList();
  }

  private Map<String, Object> courseDisplay(Course course, Map<Long, List<Map<String, Object>>> teacherMap) {
    Map<String, Object> row = new LinkedHashMap<>();
    row.put("id", course.getId());
    row.put("courseName", course.getCourseName());
    row.put("courseCode", course.getCourseCode());
    row.put("collegeName", course.getCollegeName());
    row.put("semester", course.getSemester());
    row.put("studentCount", course.getStudentCount());
    row.put("signCount", course.getSignCount());
    row.put("averageAttendanceRate", course.getAverageAttendanceRate());
    row.put("status", course.getStatus());
    row.put("statusName", courseStatusName(course.getStatus()));
    row.put("teachers", teacherMap.getOrDefault(course.getId(), List.of()));
    row.put("createdAt", course.getCreatedAt());
    return row;
  }

  private Map<String, Object> sessionDisplay(AttendanceSession session, Map<Long, Course> courses, Long currentUserId) {
    Course course = courses.get(session.getCourseId());
    String mode = normalizedMode(session);
    Map<String, Object> row = new LinkedHashMap<>();
    row.put("id", session.getId());
    row.put("courseId", session.getCourseId());
    row.put("courseName", course == null ? "-" : course.getCourseName());
    row.put("title", displayTitle(session));
    row.put("sessionName", session.getSessionName());
    row.put("mode", mode);
    row.put("requiresLocation", needsLocation(mode));
    row.put("requiresCode", needsCode(mode));
    row.put("location", displayLocation(session));
    row.put("locationName", displayLocation(session));
    row.put("allowedRadiusMeters", defaultInt(session.getAllowedRadiusMeters(), 100));
    row.put("requiredAccuracyMeters", defaultInt(session.getRequiredAccuracyMeters(), 80));
    row.put("startTime", session.getStartTime());
    row.put("normalDeadline", session.getNormalDeadline());
    row.put("lateDeadline", session.getLateDeadline());
    row.put("endTime", session.getEndTime());
    row.put("status", session.getStatus());
    row.put("statusName", sessionStatusName(session.getStatus()));
    row.put("allowMakeup", Boolean.TRUE.equals(session.getAllowMakeup()));
    if ((isTeacher(currentUserId) || isAdmin(currentUserId)) && needsCode(mode)) {
      String currentCode = refreshDynamicCode(session, LocalDateTime.now());
      row.put("currentCode", currentCode);
      row.put("codeExpireTime", session.getCodeExpireTime());
      row.put("codeRefreshSeconds", defaultInt(session.getCodeRefreshSeconds(), 60));
    }
    return row;
  }

  private void validateSessionOpen(AttendanceSession session, LocalDateTime now) {
    if (!"OPEN".equals(session.getStatus())) {
      if ("SCHEDULED".equals(session.getStatus()) || now.isBefore(session.getStartTime())) {
        throw attendanceError(HttpStatus.BAD_REQUEST, "ATTENDANCE_NOT_STARTED", "签到尚未开始");
      }
      throw attendanceError(HttpStatus.BAD_REQUEST, "ATTENDANCE_CLOSED", "本次签到已结束");
    }
    if (session.getStartTime() != null && now.isBefore(session.getStartTime())) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "ATTENDANCE_NOT_STARTED", "签到尚未开始");
    }
    if (session.getEndTime() != null && now.isAfter(session.getEndTime())) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "ATTENDANCE_CLOSED", "本次签到已结束");
    }
  }

  private void validateLocation(AttendanceSession session, AttendanceSignRequest request, AttendanceRecord record) {
    if (request == null || request.getLatitude() == null || request.getLongitude() == null || request.getAccuracy() == null) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "LOCATION_REQUIRED", "请开启浏览器定位权限后重试");
    }
    int requiredAccuracy = defaultInt(session.getRequiredAccuracyMeters(), 80);
    if (request.getAccuracy() > requiredAccuracy) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "LOCATION_ACCURACY_LOW", "定位精度不足，请移动到开阔位置后重试");
    }
    if (session.getLatitude() == null || session.getLongitude() == null) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "ATTENDANCE_LOCATION_NOT_CONFIGURED", "教师尚未设置签到地点");
    }
    double distance;
    try {
      distance = geoDistanceService.haversineMeters(
        session.getLatitude().doubleValue(),
        session.getLongitude().doubleValue(),
        request.getLatitude(),
        request.getLongitude()
      );
    } catch (IllegalArgumentException e) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "INVALID_LOCATION", "定位坐标不合法，请重新获取定位后再试");
    }
    int allowedRadius = defaultInt(session.getAllowedRadiusMeters(), 100);
    if (distance > allowedRadius) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "OUT_OF_RANGE", "当前位置距离签到地点过远");
    }
    record.setLatitude(BigDecimal.valueOf(request.getLatitude()));
    record.setLongitude(BigDecimal.valueOf(request.getLongitude()));
    record.setAccuracy(BigDecimal.valueOf(request.getAccuracy()));
    record.setDistanceMeters(BigDecimal.valueOf(distance).setScale(2, RoundingMode.HALF_UP));
  }

  private void validateDynamicCode(AttendanceSession session, AttendanceSignRequest request, LocalDateTime now) {
    if (request == null || !StringUtils.hasText(request.getDynamicCode())) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "INVALID_CODE", "签到码错误或已失效");
    }
    if (session.getCodeExpireTime() == null || now.isAfter(session.getCodeExpireTime())) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "INVALID_CODE", "签到码错误或已失效");
    }
    if (!dynamicAttendanceCodeService.matches(session.getId(), request.getDynamicCode(), session.getDynamicCodeHash())) {
      throw attendanceError(HttpStatus.BAD_REQUEST, "INVALID_CODE", "签到码错误或已失效");
    }
  }

  private String refreshDynamicCode(AttendanceSession session, LocalDateTime now) {
    if (session.getId() == null || !needsCode(normalizedMode(session))) {
      return null;
    }
    String code = dynamicAttendanceCodeService.generateCode(6);
    session.setSignCode(null);
    session.setDynamicCodeHash(dynamicAttendanceCodeService.hashCode(session.getId(), code));
    session.setCodeExpireTime(now.plusSeconds(defaultInt(session.getCodeRefreshSeconds(), 60)));
    sessionMapper.updateById(session);
    return code;
  }

  private String resolveSignStatus(AttendanceSession session, LocalDateTime now) {
    LocalDateTime normalDeadline = session.getNormalDeadline();
    if (normalDeadline == null || !now.isAfter(normalDeadline)) {
      return "PRESENT";
    }
    return "LATE";
  }

  private boolean needsLocation(String mode) {
    return LOCATION_MODES.contains(mode);
  }

  private boolean needsCode(String mode) {
    return CODE_MODES.contains(mode);
  }

  private String normalizedMode(AttendanceSession session) {
    return StringUtils.hasText(session.getMode()) ? session.getMode().toUpperCase() : "LOCATION_AND_CODE";
  }

  private String displayTitle(AttendanceSession session) {
    return StringUtils.hasText(session.getTitle()) ? session.getTitle() : session.getSessionName();
  }

  private String displayLocation(AttendanceSession session) {
    return StringUtils.hasText(session.getLocationName()) ? session.getLocationName() : session.getLocation();
  }

  private String clientIp(HttpServletRequest request) {
    if (request == null) {
      return null;
    }
    String forwarded = request.getHeader("X-Forwarded-For");
    if (StringUtils.hasText(forwarded)) {
      return forwarded.split(",")[0].trim();
    }
    return request.getRemoteAddr();
  }

  private BusinessException attendanceError(HttpStatus status, String errorCode, String message) {
    return new BusinessException(status.value(), errorCode, message);
  }

  private List<Long> scopedCourseIds(Long currentUserId) {
    if (isAdmin(currentUserId)) {
      return List.of();
    }
    if (isTeacher(currentUserId)) {
      return teacherCourseIds(currentUserId);
    }
    return studentCourseIds(currentUserId);
  }

  private List<Long> teacherCourseIds(Long teacherId) {
    return courseTeacherMapper.selectList(new LambdaQueryWrapper<CourseTeacher>()
        .eq(CourseTeacher::getTeacherId, teacherId))
      .stream()
      .map(CourseTeacher::getCourseId)
      .distinct()
      .toList();
  }

  private List<Long> studentCourseIds(Long studentId) {
    return enrollmentMapper.selectList(new LambdaQueryWrapper<CourseEnrollment>()
        .eq(CourseEnrollment::getStudentId, studentId)
        .eq(CourseEnrollment::getStatus, 1))
      .stream()
      .map(CourseEnrollment::getCourseId)
      .distinct()
      .toList();
  }

  private void requireCourseInScope(Long courseId, List<Long> courseIds, String message) {
    if (courseId == null || !courseIds.contains(courseId)) {
      throw forbidden(message);
    }
  }

  private boolean isAdmin(Long userId) {
    return permissionService.isAdmin(userId);
  }

  private boolean isTeacher(Long userId) {
    return permissionService.hasRole(userId, PermissionService.TEACHER_ROLE);
  }

  private boolean isStudent(Long userId) {
    return !isAdmin(userId) && permissionService.hasRole(userId, PermissionService.STUDENT_ROLE);
  }

  private Long currentUserId() {
    Long userId = LoginUserHolder.getLoginResponseId();
    if (userId == null || userId <= 0) {
      throw forbidden("请先登录");
    }
    return userId;
  }

  private BusinessException forbidden(String message) {
    return new BusinessException(HttpStatus.FORBIDDEN.value(), message);
  }

  private int safePageNum(Integer pageNum) {
    return pageNum == null || pageNum < 1 ? 1 : pageNum;
  }

  private int safePageSize(Integer pageSize) {
    if (pageSize == null || pageSize < 1) {
      return DEFAULT_PAGE_SIZE;
    }
    return Math.min(pageSize, MAX_PAGE_SIZE);
  }

  private Map<String, Object> emptyPage(Integer pageNum, Integer pageSize) {
    return pageResult(safePageNum(pageNum), safePageSize(pageSize), 0, List.of());
  }

  private Map<String, Object> pageResult(long pageNum, long pageSize, long total, List<Map<String, Object>> records) {
    Map<String, Object> result = new LinkedHashMap<>();
    result.put("records", records);
    result.put("total", total);
    result.put("pageNum", pageNum);
    result.put("pageSize", pageSize);
    return result;
  }

  private Map<Long, Course> courseMap(List<Long> ids) {
    List<Long> safeIds = ids.stream().filter(Objects::nonNull).distinct().toList();
    if (safeIds.isEmpty()) {
      return Map.of();
    }
    return courseMapper.selectBatchIds(safeIds).stream().collect(Collectors.toMap(Course::getId, Function.identity()));
  }

  private Map<Long, AttendanceSession> sessionMap(List<Long> ids) {
    List<Long> safeIds = ids.stream().filter(Objects::nonNull).distinct().toList();
    if (safeIds.isEmpty()) {
      return Map.of();
    }
    return sessionMapper.selectBatchIds(safeIds).stream().collect(Collectors.toMap(AttendanceSession::getId, Function.identity()));
  }

  private Map<Long, Employee> employeeMap(Set<Long> ids) {
    Set<Long> safeIds = ids.stream().filter(Objects::nonNull).collect(Collectors.toSet());
    if (safeIds.isEmpty()) {
      return Map.of();
    }
    return employeeMapper.selectBatchIds(safeIds).stream().collect(Collectors.toMap(Employee::getId, Function.identity()));
  }

  private Map<Long, Department> departmentMap(Set<Long> ids) {
    Set<Long> safeIds = ids.stream().filter(Objects::nonNull).collect(Collectors.toSet());
    if (safeIds.isEmpty()) {
      return Map.of();
    }
    return departmentMapper.selectBatchIds(safeIds).stream().collect(Collectors.toMap(Department::getId, Function.identity()));
  }

  private long distinctCount(List<Long> values) {
    return new HashSet<>(values).size();
  }

  private BigDecimal attendanceRate(long validRecordTotal, long recordTotal) {
    if (recordTotal <= 0) {
      return BigDecimal.ZERO;
    }
    return BigDecimal.valueOf(validRecordTotal * 100.0 / recordTotal).setScale(1, RoundingMode.HALF_UP);
  }

  private Long numberValue(Object value) {
    if (value instanceof Number number) {
      return number.longValue();
    }
    if (value instanceof String string && StringUtils.hasText(string)) {
      return Long.parseLong(string);
    }
    return null;
  }

  private Integer intValue(Object value, Integer fallback) {
    Long number = numberValue(value);
    return number == null ? fallback : number.intValue();
  }

  private BigDecimal decimalValue(Object value) {
    if (value instanceof Number number) {
      return BigDecimal.valueOf(number.doubleValue());
    }
    if (value instanceof String string && StringUtils.hasText(string)) {
      return new BigDecimal(string.trim());
    }
    return null;
  }

  private Boolean booleanValue(Object value, Boolean fallback) {
    if (value instanceof Boolean bool) {
      return bool;
    }
    if (value instanceof String string && StringUtils.hasText(string)) {
      return Boolean.parseBoolean(string.trim());
    }
    return fallback;
  }

  private LocalDateTime dateTimeValue(Object value, LocalDateTime fallback) {
    if (value instanceof LocalDateTime localDateTime) {
      return localDateTime;
    }
    if (value instanceof String string && StringUtils.hasText(string)) {
      String normalized = string.trim().replace("T", " ");
      if (normalized.endsWith("Z")) {
        normalized = normalized.substring(0, normalized.length() - 1);
      }
      if (normalized.length() > 19) {
        normalized = normalized.substring(0, 19);
      }
      try {
        return LocalDateTime.parse(normalized, DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
      } catch (DateTimeParseException ignored) {
        return LocalDateTime.parse(string.trim());
      }
    }
    return fallback;
  }

  private String textValue(Object value, String fallback) {
    if (value instanceof String string && StringUtils.hasText(string)) {
      return string.trim();
    }
    return fallback;
  }

  private int defaultInt(Integer value, int fallback) {
    return value == null ? fallback : value;
  }

  private String statusName(String status) {
    Map<String, String> names = new HashMap<>();
    names.put("PRESENT", "正常");
    names.put("LATE", "迟到");
    names.put("ABSENT", "缺勤");
    names.put("LEAVE", "请假");
    names.put("EXCUSED", "已申诉通过");
    names.put("PENDING_REVIEW", "待审核");
    return names.getOrDefault(status, status);
  }

  private String sessionStatusName(String status) {
    Map<String, String> names = new HashMap<>();
    names.put("DRAFT", "草稿");
    names.put("SCHEDULED", "尚未开始");
    names.put("OPEN", "进行中");
    names.put("PAUSED", "已暂停");
    names.put("CLOSED", "已结束");
    names.put("CANCELLED", "已取消");
    return names.getOrDefault(status, status);
  }

  private String courseStatusName(Integer status) {
    if (Objects.equals(status, 1)) {
      return "启用";
    }
    if (Objects.equals(status, 2)) {
      return "已归档";
    }
    return "停用";
  }
}
