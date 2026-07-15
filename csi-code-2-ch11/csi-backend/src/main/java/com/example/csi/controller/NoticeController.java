package com.example.csi.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.csi.dto.request.NoticeCreateRequest;
import com.example.csi.dto.response.NoticeResponse;
import com.example.csi.entity.Notice;
import com.example.csi.service.NoticeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 通知公告控制器
 */
@RestController
@RequestMapping("/api/notices")
@RequiredArgsConstructor
@Tag(name = "通知公告", description = "通知公告管理相关接口")
public class NoticeController {

  private final NoticeService noticeService;

  @GetMapping
  @Operation(summary = "分页查询通知", description = "分页查询通知列表")
  public ResponseEntity<Map<String, Object>> page(
          @RequestParam(defaultValue = "1") Integer pageNum,
          @RequestParam(defaultValue = "10") Integer pageSize,
          @RequestParam(required = false) Integer type) {

    Page<Notice> page = new Page<>(pageNum, pageSize);
    IPage<NoticeResponse> result = noticeService.page(page, type);

    Map<String, Object> response = new HashMap<>();
    response.put("records", result.getRecords());
    response.put("total", result.getTotal());
    response.put("pageNum", result.getCurrent());
    response.put("pageSize", result.getSize());

    return ResponseEntity.ok(response);
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取通知详情", description = "根据ID获取通知详情")
  public ResponseEntity<NoticeResponse> getById(@PathVariable Long id) {
    noticeService.incrementViewCount(id);
    Notice notice = noticeService.getById(id);
    if (notice == null) {
      return ResponseEntity.notFound().build();
    }
    return ResponseEntity.ok(noticeService.convertToResponse(notice));
  }

  @PostMapping
  @Operation(summary = "创建通知", description = "创建通知公告")
  public ResponseEntity<NoticeResponse> create(@Valid @RequestBody NoticeCreateRequest request) {
    Notice notice = Notice.builder()
            .title(request.getTitle())
            .content(request.getContent())
            .type(request.getType())
            .priority(request.getPriority())
            .publishTime(request.getPublishTime() != null ? request.getPublishTime() : LocalDateTime.now())
            .status(request.getStatus())
            .authorId(request.getAuthorId())
            .build();
    noticeService.save(notice);
    return ResponseEntity.status(HttpStatus.CREATED).body(noticeService.convertToResponse(notice));
  }

  @PutMapping("/{id}")
  @Operation(summary = "更新通知", description = "更新通知内容")
  public ResponseEntity<NoticeResponse> update(@PathVariable Long id, @RequestBody Notice notice) {
    notice.setId(id);
    noticeService.updateById(notice);
    return ResponseEntity.ok(noticeService.convertToResponse(noticeService.getById(id)));
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除通知", description = "删除通知")
  public ResponseEntity<Void> delete(@PathVariable Long id) {
    noticeService.removeById(id);
    return ResponseEntity.noContent().build();
  }

  @GetMapping("/latest")
  @Operation(summary = "获取最新通知", description = "获取最新的通知列表")
  public ResponseEntity<List<NoticeResponse>> getLatestNotices(
          @RequestParam(defaultValue = "10") Integer limit) {
    List<NoticeResponse> list = noticeService.getLatestNotices(limit);
    return ResponseEntity.ok(list);
  }

  @PostMapping("/{id}/publish")
  @Operation(summary = "发布通知", description = "发布通知公告")
  public ResponseEntity<NoticeResponse> publish(@PathVariable Long id) {
    NoticeResponse response = noticeService.publish(id);
    return ResponseEntity.ok(response);
  }
}
