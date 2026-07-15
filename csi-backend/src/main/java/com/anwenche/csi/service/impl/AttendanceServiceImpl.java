package com.anwenche.csi.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.dto.response.AttendanceResponse;
import com.anwenche.csi.entity.Attendance;
import com.anwenche.csi.entity.Department;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.mapper.AttendanceMapper;
import com.anwenche.csi.mapper.DepartmentMapper;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.service.AttendanceService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * 签到服务实现类。
 * 底层沿用历史考勤表，展示层统一转换为校园签到语义。
 */
@Slf4j
@Service
@RequiredArgsConstructor
@Transactional
public class AttendanceServiceImpl extends ServiceImpl<AttendanceMapper, Attendance> implements AttendanceService {
  private static final LocalTime SIGN_START_TIME = LocalTime.of(9, 0);

  private final EmployeeMapper employeeMapper;
  private final DepartmentMapper departmentMapper;

  @Override
  @Transactional(readOnly = true)
  public IPage<AttendanceResponse> page(Page<Attendance> page, Long employeeId, LocalDate startDate, LocalDate endDate) {
    LambdaQueryWrapper<Attendance> queryWrapper = new LambdaQueryWrapper<>();
    if (employeeId != null) {
      queryWrapper.eq(Attendance::getEmployeeId, employeeId);
    }
    if (startDate != null) {
      queryWrapper.ge(Attendance::getDate, startDate);
    }
    if (endDate != null) {
      queryWrapper.le(Attendance::getDate, endDate);
    }
    queryWrapper.orderByDesc(Attendance::getDate);

    IPage<Attendance> attendancePage = this.page(page, queryWrapper);
    Page<AttendanceResponse> responsePage = new Page<>(
      attendancePage.getCurrent(),
      attendancePage.getSize(),
      attendancePage.getTotal()
    );
    responsePage.setRecords(convertToResponses(attendancePage.getRecords()));
    return responsePage;
  }

  @Override
  @Transactional(readOnly = true)
  public List<AttendanceResponse> getCurrentMonthRecords(Long employeeId) {
    LocalDate now = LocalDate.now();
    LocalDate startOfMonth = now.withDayOfMonth(1);
    LocalDate endOfMonth = now.withDayOfMonth(now.lengthOfMonth());

    LambdaQueryWrapper<Attendance> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.eq(Attendance::getEmployeeId, employeeId)
      .ge(Attendance::getDate, startOfMonth)
      .le(Attendance::getDate, endOfMonth)
      .orderByAsc(Attendance::getDate);

    return convertToResponses(this.list(queryWrapper));
  }

  @Override
  public AttendanceResponse checkIn(Long employeeId) {
    LocalDate today = LocalDate.now();
    LambdaQueryWrapper<Attendance> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.eq(Attendance::getEmployeeId, employeeId)
      .eq(Attendance::getDate, today);

    Attendance existing = this.getOne(queryWrapper);
    if (existing != null && existing.getCheckIn() != null) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "今日已签到");
    }

    LocalDateTime now = LocalDateTime.now();
    int status = now.toLocalTime().isAfter(SIGN_START_TIME) ? 2 : 1;

    Attendance attendance;
    if (existing != null) {
      attendance = existing;
      attendance.setCheckIn(now);
      attendance.setStatus(status);
      this.updateById(attendance);
    } else {
      attendance = Attendance.builder()
        .employeeId(employeeId)
        .date(today)
        .checkIn(now)
        .status(status)
        .build();
      this.save(attendance);
    }

    return convertToResponse(attendance);
  }

  @Override
  public AttendanceResponse checkOut(Long employeeId) {
    LocalDate today = LocalDate.now();
    LambdaQueryWrapper<Attendance> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.eq(Attendance::getEmployeeId, employeeId)
      .eq(Attendance::getDate, today);

    Attendance attendance = this.getOne(queryWrapper);
    if (attendance == null) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "请先签到");
    }
    if (attendance.getCheckOut() != null) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "今日已签退");
    }

    LocalDateTime now = LocalDateTime.now();
    attendance.setCheckOut(now);
    attendance.setStatus(3);
    this.updateById(attendance);

    return convertToResponse(attendance);
  }

  @Override
  public AttendanceResponse convertToResponse(Attendance attendance) {
    if (attendance == null) {
      return null;
    }
    Employee employee = attendance.getEmployeeId() == null ? null : employeeMapper.selectById(attendance.getEmployeeId());
    Map<Long, Department> departmentMap = Map.of();
    if (employee != null && employee.getDepartmentId() != null) {
      Department department = departmentMapper.selectById(employee.getDepartmentId());
      departmentMap = department == null ? Map.of() : Map.of(department.getId(), department);
    }
    return buildResponse(attendance, employee, departmentMap);
  }

  private List<AttendanceResponse> convertToResponses(List<Attendance> attendances) {
    if (attendances == null || attendances.isEmpty()) {
      return List.of();
    }

    Set<Long> employeeIds = attendances.stream()
      .map(Attendance::getEmployeeId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());

    Map<Long, Employee> employeeMap = employeeIds.isEmpty()
      ? Map.of()
      : employeeMapper.selectBatchIds(employeeIds).stream()
      .collect(Collectors.toMap(Employee::getId, Function.identity()));

    Set<Long> departmentIds = employeeMap.values().stream()
      .map(Employee::getDepartmentId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());

    Map<Long, Department> departmentMap = departmentIds.isEmpty()
      ? Map.of()
      : departmentMapper.selectBatchIds(departmentIds).stream()
      .collect(Collectors.toMap(Department::getId, Function.identity()));

    return attendances.stream()
      .map(attendance -> buildResponse(attendance, employeeMap.get(attendance.getEmployeeId()), departmentMap))
      .collect(Collectors.toList());
  }

  private AttendanceResponse buildResponse(Attendance attendance, Employee employee, Map<Long, Department> departmentMap) {
    String employeeName = null;
    String employeeUsername = null;
    Long departmentId = null;
    String departmentName = null;
    String position = null;
    if (employee != null) {
      employeeName = employee.getRealName();
      employeeUsername = employee.getUsername();
      departmentId = employee.getDepartmentId();
      position = employee.getPosition();
      if (departmentId != null) {
        Department department = departmentMap.get(departmentId);
        departmentName = department == null ? null : department.getName();
      }
    }

    return AttendanceResponse.builder()
      .id(attendance.getId())
      .employeeId(attendance.getEmployeeId())
      .employeeName(employeeName)
      .employeeUsername(employeeUsername)
      .departmentId(departmentId)
      .departmentName(departmentName)
      .position(position)
      .userId(attendance.getEmployeeId())
      .signerName(employeeName)
      .account(employeeUsername)
      .organizationName(departmentName)
      .identity(position)
      .signType(extractMeta(attendance.getRemark(), "类型", "课堂签到"))
      .activityName(extractMeta(attendance.getRemark(), "活动", "校园签到"))
      .location(extractMeta(attendance.getRemark(), "地点", "校内"))
      .date(attendance.getDate())
      .checkIn(attendance.getCheckIn())
      .checkOut(attendance.getCheckOut())
      .signInTime(attendance.getCheckIn())
      .signOutTime(attendance.getCheckOut())
      .status(attendance.getStatus())
      .statusName(getStatusName(attendance.getStatus()))
      .remark(attendance.getRemark())
      .createdAt(attendance.getCreatedAt())
      .build();
  }

  private String getStatusName(Integer status) {
    if (status == null) {
      return "未知";
    }
    return switch (status) {
      case 0 -> "缺勤";
      case 1 -> "正常";
      case 2 -> "迟到";
      case 3 -> "已签退";
      case 4 -> "请假";
      default -> "未知";
    };
  }

  private String extractMeta(String remark, String key, String fallback) {
    if (remark == null || remark.isBlank()) {
      return fallback;
    }
    String prefix = key + ":";
    String[] parts = remark.split("\\|");
    for (String part : parts) {
      String value = part.trim();
      if (value.startsWith(prefix)) {
        String result = value.substring(prefix.length()).trim();
        return result.isEmpty() ? fallback : result;
      }
    }
    return fallback;
  }
}
