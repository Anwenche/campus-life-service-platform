package com.example.csi.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 考勤响应DTO
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AttendanceResponse {

  private Long id;

  private Long employeeId;

  private String employeeName;

  private LocalDate date;

  private LocalDateTime checkIn;

  private LocalDateTime checkOut;

  private Integer status;

  private String statusName;

  private String remark;

  private LocalDateTime createdAt;
}