package com.anwenche.csi.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import com.fasterxml.jackson.databind.ser.std.ToStringSerializer;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 学院/组织实体兼容类。
 * 表名沿用历史 department，前端展示为学院与校园组织。
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Department {
  @TableId(type = IdType.AUTO)
  @JsonSerialize(using= ToStringSerializer.class)
  private Long id;
  private String name;
  private Long parentId;
  private Integer sort = 0;
  @TableField(exist = false)
  private Long employeeCount;
  @TableField(fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
  @TableField(fill = FieldFill.UPDATE)
  private LocalDateTime updatedAt;
}
