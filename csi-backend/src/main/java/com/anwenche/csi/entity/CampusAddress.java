package com.anwenche.csi.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import com.fasterxml.jackson.databind.ser.std.ToStringSerializer;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("campus_address")
public class CampusAddress {
  @TableId(type = IdType.AUTO)
  @JsonSerialize(using = ToStringSerializer.class)
  private Long id;
  private Long userId;
  private String contactName;
  private String contactPhone;
  private String campusName;
  private String building;
  private String roomNo;
  private String detailAddress;
  private String addressTag;
  private Integer isDefault;
  private Integer usageCount;
  private LocalDateTime lastUsedAt;
  private Integer status;
  @TableField(fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
  @TableField(fill = FieldFill.UPDATE)
  private LocalDateTime updatedAt;
}
