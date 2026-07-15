package com.example.csi.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 创建通知请求DTO
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class NoticeCreateRequest {

  @NotBlank(message = "标题不能为空")
  private String title;

  @NotBlank(message = "内容不能为空")
  private String content;

  private Integer type = 1;

  private Integer priority = 1;

  private LocalDateTime publishTime;

  private Integer status = 0;

  private Long authorId;
}