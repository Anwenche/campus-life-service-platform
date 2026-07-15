package com.anwenche.csi.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import com.fasterxml.jackson.databind.ser.std.ToStringSerializer;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@TableName("campus_service")
public class CampusService {
  @TableId(type = IdType.AUTO)
  @JsonSerialize(using = ToStringSerializer.class)
  private Long id;
  private String name;
  private String category;
  private String description;
  private BigDecimal basePrice;
  private String coverImage;
  private Integer sort;
  private Integer status = 1;
  @TableField(fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
  @TableField(fill = FieldFill.UPDATE)
  private LocalDateTime updatedAt;
}
