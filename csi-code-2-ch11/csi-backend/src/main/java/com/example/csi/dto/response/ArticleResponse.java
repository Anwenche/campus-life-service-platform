package com.example.csi.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 文章响应DTO
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ArticleResponse {

  private Long id;

  private String title;

  private String content;

  private String summary;

  private String coverImage;

  private Long authorId;

  private String authorName;

  private Long categoryId;

  private String categoryName;

  private Integer viewCount;

  private Integer likeCount;

  private Integer status;

  private String statusName;

  private LocalDateTime createdAt;

  private LocalDateTime updatedAt;
}