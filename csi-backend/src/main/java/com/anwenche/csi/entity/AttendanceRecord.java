package com.anwenche.csi.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import com.fasterxml.jackson.databind.ser.std.ToStringSerializer;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("attendance_record")
public class AttendanceRecord {
  @TableId(type = IdType.AUTO)
  @JsonSerialize(using = ToStringSerializer.class)
  private Long id;
  private Long sessionId;
  private Long courseId;
  private Long studentId;
  private LocalDateTime signTime;
  private String status;
  private LocalDateTime signInTime;
  private LocalDateTime signOutTime;
  private BigDecimal latitude;
  private BigDecimal longitude;
  private BigDecimal accuracy;
  private BigDecimal distanceMeters;
  private String ipAddress;
  private String deviceFingerprintHash;
  private String verificationMethod;
  private String remark;
  private Long modifiedBy;
  private String modifiedReason;
  @TableField(fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
  @TableField(fill = FieldFill.UPDATE)
  private LocalDateTime updatedAt;
}
