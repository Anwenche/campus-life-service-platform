package com.anwenche.csi.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 签到响应DTO。
 * 旧字段保留用于兼容已有接口，新增校园语义字段供前端展示。
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AttendanceResponse {
  private Long id;
  private Long employeeId;
  private String employeeName;
  private String employeeUsername;
  private Long departmentId;
  private String departmentName;
  private String position;
  private Long userId;
  private String signerName;
  private String account;
  private String organizationName;
  private String identity;
  private String signType;
  private String activityName;
  private String location;
  private LocalDate date;
  private LocalDateTime checkIn;
  private LocalDateTime checkOut;
  private LocalDateTime signInTime;
  private LocalDateTime signOutTime;
  private Integer status;
  private String statusName;
  private String remark;
  private LocalDateTime createdAt;
}
