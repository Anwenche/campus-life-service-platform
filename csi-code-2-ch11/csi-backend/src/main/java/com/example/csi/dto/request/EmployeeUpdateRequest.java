package com.example.csi.dto.request;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 更新员工请求DTO
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class EmployeeUpdateRequest {

  @Size(min = 3, max = 50, message = "用户名长度应在3-50之间")
  private String username;

  @Size(min = 6, max = 100, message = "密码长度应在6-100之间")
  private String password;

  private String realName;

  @Email(message = "邮箱格式不正确")
  private String email;

  private String phone;

  private String avatar;

  private Long departmentId;

  private String position;

  private Integer status;
}