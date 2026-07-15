package com.anwenche.csi.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 签到实体类。
 * 表名和字段名沿用历史 attendance/employee_id/check_in/check_out，
 * 对外展示时映射为校园用户、签到时间、签退时间。
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("attendance")
public class Attendance {
  @TableId(type = IdType.AUTO)
  private Long id;

  private Long employeeId;

  private LocalDate date;

  private LocalDateTime checkIn;

  private LocalDateTime checkOut;

  /**
   * 状态: 0-缺勤 1-正常 2-迟到 3-已签退 4-请假
   */
  @Builder.Default
  private Integer status = 0;

  private String remark;

  @TableField(fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
}
