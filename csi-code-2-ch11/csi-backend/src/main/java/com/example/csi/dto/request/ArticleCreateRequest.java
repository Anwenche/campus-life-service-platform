package com.example.csi.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 创建文章请求DTO
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ArticleCreateRequest {

  @NotBlank(message = "标题不能为空")
  private String title;

  @NotBlank(message = "内容不能为空")
  private String content;

  private String summary;

  private String coverImage;

  private Long authorId;

  private Long categoryId;

  private Integer status = 0;
}