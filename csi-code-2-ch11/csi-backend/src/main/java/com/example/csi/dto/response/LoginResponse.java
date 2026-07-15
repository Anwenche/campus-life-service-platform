package com.example.csi.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 登录响应DTO
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LoginResponse {

  private String token;

  private Long userId;

  private String username;

  private String realName;

  private String email;

  private String avatar;

  private Long departmentId;

  private String position;

  private Boolean isAdmin;
}