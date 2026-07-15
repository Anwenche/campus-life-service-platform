package com.example.csi.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 通知公告实体类
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("notice")
public class Notice {

  @TableId(type = IdType.AUTO)
  private Long id;

  @TableField("title")
  private String title;

  @TableField("content")
  private String content;

  /**
   * 类型：1-通知 2-公告 3-新闻
   */
  @TableField("type")
  @Builder.Default
  private Integer type = 1;

  /**
   * 优先级：1-普通 2-重要 3-紧急
   */
  @TableField("priority")
  @Builder.Default
  private Integer priority = 1;

  @TableField("publish_time")
  private LocalDateTime publishTime;

  /**
   * 状态：0-草稿 1-已发布
   */
  @TableField("status")
  @Builder.Default
  private Integer status = 0;

  @TableField("author_id")
  private Long authorId;

  @TableField("view_count")
  @Builder.Default
  private Integer viewCount = 0;

  @TableField(value = "created_at", fill = FieldFill.INSERT)
  private LocalDateTime createdAt;

  @TableField(value = "updated_at", fill = FieldFill.INSERT_UPDATE)
  private LocalDateTime updatedAt;
}