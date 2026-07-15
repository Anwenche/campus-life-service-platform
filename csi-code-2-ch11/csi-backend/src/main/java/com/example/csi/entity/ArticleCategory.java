package com.example.csi.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 文章分类实体类
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("article_category")
public class ArticleCategory {

  @TableId(type = IdType.AUTO)
  private Long id;

  @TableField("name")
  private String name;

  @TableField("parent_id")
  private Long parentId;

  @TableField("sort")
  @Builder.Default
  private Integer sort = 0;
}