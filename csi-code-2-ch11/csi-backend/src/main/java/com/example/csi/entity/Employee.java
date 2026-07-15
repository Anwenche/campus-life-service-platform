package com.example.csi.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 员工实体类
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("employee")
public class Employee {

  @TableId(type = IdType.AUTO)
  private Long id;

  @TableField("username")
  private String username;

  @TableField("password")
  private String password;

  @TableField("real_name")
  private String realName;

  @TableField("email")
  private String email;

  @TableField("phone")
  private String phone;

  @TableField("avatar")
  private String avatar;

  @TableField("department_id")
  private Long departmentId;

  @TableField("position")
  private String position;

  @TableField("status")
  @Builder.Default
  private Integer status = 1;

  @TableField(value = "created_at", fill = FieldFill.INSERT)
  private LocalDateTime createdAt;

  @TableField(value = "updated_at", fill = FieldFill.INSERT_UPDATE)
  private LocalDateTime updatedAt;
}