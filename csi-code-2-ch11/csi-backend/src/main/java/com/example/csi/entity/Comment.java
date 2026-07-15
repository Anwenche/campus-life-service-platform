package com.example.csi.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 评论实体类
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("comment")
public class Comment {

  @TableId(type = IdType.AUTO)
  private Long id;

  @TableField("article_id")
  private Long articleId;

  @TableField("user_id")
  private Long userId;

  @TableField("content")
  private String content;

  @TableField("parent_id")
  private Long parentId;

  @TableField("like_count")
  @Builder.Default
  private Integer likeCount = 0;

  @TableField("status")
  @Builder.Default
  private Integer status = 1;

  @TableField(value = "created_at", fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
}