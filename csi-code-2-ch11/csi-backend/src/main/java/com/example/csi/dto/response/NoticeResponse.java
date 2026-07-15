package com.example.csi.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 通知响应DTO
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NoticeResponse {

  private Long id;

  private String title;

  private String content;

  private Integer type;

  private String typeName;

  private Integer priority;

  private String priorityName;

  private LocalDateTime publishTime;

  private Integer status;

  private String statusName;

  private Long authorId;

  private String authorName;

  private Integer viewCount;

  private LocalDateTime createdAt;

  private LocalDateTime updatedAt;
}