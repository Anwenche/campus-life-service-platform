package com.example.csi.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.csi.common.exception.BusinessException;
import com.example.csi.dto.response.AttendanceResponse;
import com.example.csi.entity.Attendance;
import com.example.csi.entity.Employee;
import com.example.csi.mapper.AttendanceMapper;
import com.example.csi.mapper.EmployeeMapper;
import com.example.csi.service.AttendanceService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 考勤服务实现类
 */
@Slf4j
@Service
public class AttendanceServiceImpl extends ServiceImpl<AttendanceMapper, Attendance> implements AttendanceService {

  private final EmployeeMapper employeeMapper;

  public AttendanceServiceImpl(EmployeeMapper employeeMapper) {
    this.employeeMapper = employeeMapper;
  }

  private static final LocalTime WORK_START_TIME = LocalTime.of(9, 0);
  private static final LocalTime WORK_END_TIME = LocalTime.of(18, 0);

  @Override
  public IPage<AttendanceResponse> page(Page<Attendance> page, Long employeeId, LocalDate startDate,
                                        LocalDate endDate) {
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
    return attendancePage.convert(this::convertToResponse);
  }

  @Override
  public List<AttendanceResponse> getCurrentMonthRecords(Long employeeId) {
    LocalDate now = LocalDate.now();
    LocalDate startOfMonth = now.withDayOfMonth(1);
    LocalDate endOfMonth = now.withDayOfMonth(now.lengthOfMonth());

    LambdaQueryWrapper<Attendance> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.eq(Attendance::getEmployeeId, employeeId)
            .ge(Attendance::getDate, startOfMonth)
            .le(Attendance::getDate, endOfMonth)
            .orderByAsc(Attendance::getDate);

    List<Attendance> attendances = this.list(queryWrapper);
    return attendances.stream()
            .map(this::convertToResponse)
            .collect(Collectors.toList());
  }

  @Override
  public AttendanceResponse checkIn(Long employeeId) {
    LocalDate today = LocalDate.now();


    LambdaQueryWrapper<Attendance> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.eq(Attendance::getEmployeeId, employeeId)
            .eq(Attendance::getDate, today);

    Attendance existing = this.getOne(queryWrapper);

    if (existing != null && existing.getCheckIn() != null) {
      throw BusinessException.of("今日已打卡上班");
    }

    LocalDateTime now = LocalDateTime.now();
    int status = 1;

    if (now.toLocalTime().isAfter(WORK_START_TIME)) {
      status = 2;
    }

    Attendance attendance;
    if (existing != null) {
      attendance = existing;
      attendance.setCheckIn(now);
      attendance.setStatus(status);
    } else {
      attendance = Attendance.builder()
              .employeeId(employeeId)
              .date(today)
              .checkIn(now)
              .status(status)
              .build();
    }

    if (existing != null) {
      this.updateById(attendance);
    } else {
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
      throw BusinessException.of("请先打卡上班");
    }

    if (attendance.getCheckOut() != null) {
      throw BusinessException.of("今日已打卡下班");
    }

    LocalDateTime now = LocalDateTime.now();
    int status = 1;

    if (attendance.getCheckIn() != null && attendance.getCheckIn().toLocalTime().isAfter(WORK_START_TIME)) {
      status = 2;
    }

    if (now.toLocalTime().isBefore(WORK_END_TIME)) {
      status = 3;
    }

    attendance.setCheckOut(now);
    attendance.setStatus(status);
    this.updateById(attendance);

    return convertToResponse(attendance);
  }

  @Override
  public AttendanceResponse convertToResponse(Attendance attendance) {
    String employeeName = null;
    if (attendance.getEmployeeId() != null) {
      Employee employee = employeeMapper.selectById(attendance.getEmployeeId());
      if (employee != null) {
        employeeName = employee.getRealName();
      }
    }

    int status = attendance.getStatus();
    if (status == 0 && attendance.getCheckIn() != null) {
      status = 1;
      if (attendance.getCheckIn().toLocalTime().isAfter(WORK_START_TIME)) {
        status = 2;
      }
      if (attendance.getCheckOut() != null && attendance.getCheckOut().toLocalTime().isBefore(WORK_END_TIME)) {
        status = 3;
      }
    }

    String statusName = switch (status) {
      case 0 -> "缺勤";
      case 1 -> "正常";
      case 2 -> "迟到";
      case 3 -> "早退";
      default -> "未知";
    };

    return AttendanceResponse.builder()
            .id(attendance.getId())
            .employeeId(attendance.getEmployeeId())
            .employeeName(employeeName)
            .date(attendance.getDate())
            .checkIn(attendance.getCheckIn())
            .checkOut(attendance.getCheckOut())
            .status(status)
            .statusName(statusName)
            .remark(attendance.getRemark())
            .createdAt(attendance.getCreatedAt())
            .build();
  }
}
