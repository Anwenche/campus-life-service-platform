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
@TableName("attendance_session")
public class AttendanceSession {
  @TableId(type = IdType.AUTO)
  @JsonSerialize(using = ToStringSerializer.class)
  private Long id;
  private Long courseId;
  private String sessionName;
  private String title;
  private String mode;
  private String signCode;
  private String dynamicCodeHash;
  private LocalDateTime codeExpireTime;
  private Integer codeRefreshSeconds;
  private String location;
  private String locationName;
  private BigDecimal latitude;
  private BigDecimal longitude;
  private Integer allowedRadiusMeters;
  private Integer requiredAccuracyMeters;
  private LocalDateTime startTime;
  private LocalDateTime normalDeadline;
  private LocalDateTime lateDeadline;
  private LocalDateTime endTime;
  private String status;
  private Boolean allowMakeup;
  private Long createdBy;
  @TableField(fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
  @TableField(fill = FieldFill.UPDATE)
  private LocalDateTime updatedAt;
}
