package com.example.csi.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 文章实体类
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("article")
public class Article {

  @TableId(type = IdType.AUTO)
  private Long id;

  @TableField("title")
  private String title;

  @TableField("content")
  private String content;

  @TableField("summary")
  private String summary;

  @TableField("cover_image")
  private String coverImage;

  @TableField("author_id")
  private Long authorId;

  @TableField("category_id")
  private Long categoryId;

  @TableField("view_count")
  @Builder.Default
  private Integer viewCount = 0;

  @TableField("like_count")
  @Builder.Default
  private Integer likeCount = 0;

  /**
   * 状态：0-草稿 1-已发布
   */
  @TableField("status")
  @Builder.Default
  private Integer status = 0;

  @TableField(value = "created_at", fill = FieldFill.INSERT)
  private LocalDateTime createdAt;

  @TableField(value = "updated_at", fill = FieldFill.INSERT_UPDATE)
  private LocalDateTime updatedAt;
}