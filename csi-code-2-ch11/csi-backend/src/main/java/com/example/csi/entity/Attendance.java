package com.example.csi.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 考勤实体类
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("attendance")
public class Attendance {

  @TableId(type = IdType.AUTO)
  private Long id;

  @TableField("employee_id")
  private Long employeeId;

  @TableField("date")
  private LocalDate date;

  @TableField("check_in")
  private LocalDateTime checkIn;

  @TableField("check_out")
  private LocalDateTime checkOut;

  /**
   * 状态：0-缺勤 1-正常 2-迟到 3-早退
   */
  @TableField("status")
  @Builder.Default
  private Integer status = 0;

  @TableField("remark")
  private String remark;

  @TableField(value = "created_at", fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
}