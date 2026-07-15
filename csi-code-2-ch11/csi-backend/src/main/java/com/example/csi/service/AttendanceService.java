package com.example.csi.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.csi.dto.response.AttendanceResponse;
import com.example.csi.entity.Attendance;

import java.time.LocalDate;
import java.util.List;

/**
 * 考勤服务接口
 */
public interface AttendanceService extends IService<Attendance> {

  /**
   * 分页查询考勤记录
   */
  IPage<AttendanceResponse> page(Page<Attendance> page, Long employeeId, LocalDate startDate, LocalDate endDate);

  /**
   * 获取员工当月考勤记录
   */
  List<AttendanceResponse> getCurrentMonthRecords(Long employeeId);

  /**
   * 打卡上班
   */
  AttendanceResponse checkIn(Long employeeId);

  /**
   * 打卡下班
   */
  AttendanceResponse checkOut(Long employeeId);

  /**
   * 转换为响应对象
   */
  AttendanceResponse convertToResponse(Attendance attendance);
}
