package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.entity.Notice;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.mapper.NoticeMapper;
import com.anwenche.csi.service.cache.HomeCacheInvalidationService;
import com.anwenche.csi.util.PageUtils;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/notices")
@Tag(name = "通知公告", description = "通知公告管理相关接口")
public class NoticeController {
  private final NoticeMapper noticeMapper;
  private final EmployeeMapper employeeMapper;
  private final HomeCacheInvalidationService homeCacheInvalidationService;

  @GetMapping
  @Operation(summary = "分页查询通知", description = "分页查询通知列表")
  public ResponseEntity<?> page(
    @RequestParam(defaultValue = "1") Integer pageNum,
    @RequestParam(defaultValue = "10") Integer pageSize,
    @RequestParam(required = false) Integer type
  ) {
    LambdaQueryWrapper<Notice> wrapper = new LambdaQueryWrapper<>();
    if (type != null) {
      wrapper.eq(Notice::getType, type);
    }
    wrapper.orderByDesc(Notice::getPublishTime, Notice::getCreatedAt);

    Page<Notice> page = noticeMapper.selectPage(PageUtils.page(pageNum, pageSize), wrapper);
    Map<String, Object> response = new HashMap<>();
    response.put("records", toResponseList(page.getRecords()));
    response.put("total", page.getTotal());
    response.put("pageNum", page.getCurrent());
    response.put("pageSize", page.getSize());
    return ResponseEntity.ok(response);
  }

  @GetMapping("/latest")
  @Operation(summary = "获取最新通知", description = "获取最新的通知列表")
  public ResponseEntity<?> latest(@RequestParam(defaultValue = "5") Integer limit) {
    LambdaQueryWrapper<Notice> wrapper = new LambdaQueryWrapper<>();
    wrapper.eq(Notice::getStatus, 1)
      .orderByDesc(Notice::getPublishTime, Notice::getCreatedAt);
    Page<Notice> page = noticeMapper.selectPage(
      new Page<>(1, PageUtils.limit(limit, 5, PageUtils.MAX_HOME_LIMIT)),
      wrapper
    );
    return ResponseEntity.ok(toResponseList(page.getRecords()));
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取通知详情", description = "根据ID获取通知详情")
  public ResponseEntity<?> get(@PathVariable Long id) {
    Notice notice = noticeMapper.selectById(id);
    if (notice == null) {
      return ResponseEntity.notFound().build();
    }
    notice.setViewCount((notice.getViewCount() == null ? 0 : notice.getViewCount()) + 1);
    noticeMapper.updateById(notice);
    return ResponseEntity.ok(toResponse(notice));
  }

  @PostMapping
  @Operation(summary = "创建通知", description = "创建通知公告")
  public ResponseEntity<?> create(@RequestBody Notice notice) {
    if (notice.getPublishTime() == null) {
      notice.setPublishTime(LocalDateTime.now());
    }
    if (notice.getStatus() == null) {
      notice.setStatus(0);
    }
    noticeMapper.insert(notice);
    evictHomeDashboard();
    return ResponseEntity.ok(toResponse(notice));
  }

  @PutMapping("/{id}")
  @Operation(summary = "更新通知", description = "更新通知内容")
  public ResponseEntity<?> update(@PathVariable Long id, @RequestBody Notice notice) {
    notice.setId(id);
    noticeMapper.updateById(notice);
    evictHomeDashboard();
    return ResponseEntity.ok(toResponse(noticeMapper.selectById(id)));
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除通知", description = "删除通知")
  public ResponseEntity<?> delete(@PathVariable Long id) {
    noticeMapper.deleteById(id);
    evictHomeDashboard();
    return ResponseEntity.ok("删除成功");
  }

  @PostMapping("/{id}/publish")
  @Operation(summary = "发布通知", description = "发布通知公告")
  public ResponseEntity<?> publish(@PathVariable Long id) {
    Notice notice = noticeMapper.selectById(id);
    if (notice == null) {
      return ResponseEntity.notFound().build();
    }
    notice.setStatus(1);
    notice.setPublishTime(LocalDateTime.now());
    noticeMapper.updateById(notice);
    evictHomeDashboard();
    return ResponseEntity.ok(toResponse(notice));
  }

  private void evictHomeDashboard() {
    homeCacheInvalidationService.evictNotices();
  }

  private Map<String, Object> toResponse(Notice notice) {
    return toResponseList(List.of(notice)).get(0);
  }

  private List<Map<String, Object>> toResponseList(List<Notice> notices) {
    if (notices == null || notices.isEmpty()) {
      return List.of();
    }

    Set<Long> authorIds = notices.stream()
      .map(Notice::getAuthorId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, Employee> authorMap = authorIds.isEmpty()
      ? Map.of()
      : employeeMapper.selectBatchIds(authorIds).stream()
      .collect(Collectors.toMap(Employee::getId, Function.identity()));

    return notices.stream().map(notice -> {
    Map<String, Object> map = new HashMap<>();
    map.put("id", notice.getId());
    map.put("title", notice.getTitle());
    map.put("content", notice.getContent());
    map.put("type", notice.getType());
    map.put("typeName", typeName(notice.getType()));
    map.put("priority", notice.getPriority());
    map.put("priorityName", priorityName(notice.getPriority()));
    map.put("publishTime", notice.getPublishTime());
    map.put("status", notice.getStatus());
    map.put("statusName", notice.getStatus() != null && notice.getStatus() == 1 ? "已发布" : "草稿");
    map.put("authorId", notice.getAuthorId());
    map.put("viewCount", notice.getViewCount());
    map.put("createdAt", notice.getCreatedAt());
    map.put("updatedAt", notice.getUpdatedAt());

    Employee author = authorMap.get(notice.getAuthorId());
    map.put("authorName", author == null ? "-" : author.getRealName());
    return map;
    }).toList();
  }

  private String typeName(Integer type) {
    if (type == null) return "通知";
    return switch (type) {
      case 2 -> "公告";
      case 3 -> "新闻";
      default -> "通知";
    };
  }

  private String priorityName(Integer priority) {
    if (priority == null) return "普通";
    return switch (priority) {
      case 2 -> "重要";
      case 3 -> "紧急";
      default -> "普通";
    };
  }
}
