package com.example.csi.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 员工响应DTO
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class EmployeeResponse {

  private Long id;

  private String username;

  private String realName;

  private String email;

  private String phone;

  private String avatar;

  private Long departmentId;

  private String departmentName;

  private String position;

  private Integer status;

  private LocalDateTime createdAt;

  private LocalDateTime updatedAt;
}