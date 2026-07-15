package com.anwenche.csi.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.anwenche.csi.dto.response.AttendanceResponse;
import com.anwenche.csi.entity.Attendance;

import java.time.LocalDate;
import java.util.List;

/**
 * 签到服务接口。
 * 底层沿用历史考勤表，接口层按校园签到语义输出。
 */
public interface AttendanceService extends IService<Attendance> {
  IPage<AttendanceResponse> page(Page<Attendance> page, Long employeeId, LocalDate startDate, LocalDate endDate);

  List<AttendanceResponse> getCurrentMonthRecords(Long employeeId);

  AttendanceResponse checkIn(Long employeeId);

  AttendanceResponse checkOut(Long employeeId);

  AttendanceResponse convertToResponse(Attendance attendance);
}
