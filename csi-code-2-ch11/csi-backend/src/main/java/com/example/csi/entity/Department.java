package com.example.csi.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 部门实体类
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("department")
public class Department {

  @TableId(type = IdType.AUTO)
  private Long id;

  @TableField("name")
  private String name;

  @TableField("parent_id")
  private Long parentId;

  @TableField("sort")
  @Builder.Default
  private Integer sort = 0;

  @TableField(value = "created_at", fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
}