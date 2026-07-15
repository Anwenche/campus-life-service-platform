package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.entity.CampusService;
import com.anwenche.csi.entity.CampusServiceOrder;
import com.anwenche.csi.entity.CampusServiceReview;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.mapper.CampusServiceMapper;
import com.anwenche.csi.mapper.CampusServiceOrderMapper;
import com.anwenche.csi.mapper.CampusServiceReviewMapper;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.service.cache.CampusServiceStatsCache;
import com.anwenche.csi.service.cache.HomeCacheInvalidationService;
import com.anwenche.csi.util.PageUtils;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;
import java.util.stream.Stream;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/campus-service-reviews")
@Tag(name = "校园服务评价", description = "校园便利服务订单评价相关接口")
public class CampusServiceReviewController {
  private final CampusServiceReviewMapper reviewMapper;
  private final CampusServiceOrderMapper orderMapper;
  private final CampusServiceMapper serviceMapper;
  private final EmployeeMapper employeeMapper;
  private final PermissionService permissionService;
  private final CampusServiceStatsCache statsCache;
  private final HomeCacheInvalidationService homeCacheInvalidationService;

  @PostMapping("/page")
  @Operation(summary = "分页查询评价", description = "按服务或订单查询评价")
  public ResponseEntity<?> page(@RequestBody ReviewPageRequest pageRequest, HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:review:view");
    LambdaQueryWrapper<CampusServiceReview> wrapper = new LambdaQueryWrapper<>();
    if (pageRequest.getServiceId() != null) {
      wrapper.eq(CampusServiceReview::getServiceId, pageRequest.getServiceId());
    }
    if (pageRequest.getOrderId() != null) {
      wrapper.eq(CampusServiceReview::getOrderId, pageRequest.getOrderId());
    }
    wrapper.eq(CampusServiceReview::getStatus, 1)
      .orderByDesc(CampusServiceReview::getCreatedAt);
    Page<CampusServiceReview> reviewPage = reviewMapper.selectPage(
      PageUtils.page(pageRequest.getPageNum(), pageRequest.getPageSize()),
      wrapper
    );
    Map<String, Object> response = new HashMap<>();
    response.put("records", toResponseList(reviewPage.getRecords()));
    response.put("total", reviewPage.getTotal());
    response.put("pageNum", reviewPage.getCurrent());
    response.put("pageSize", reviewPage.getSize());
    return ResponseEntity.ok(response);
  }

  @PostMapping
  @Operation(summary = "提交评价", description = "订单完成后，用户对校园服务进行评价")
  public ResponseEntity<?> create(@RequestBody CampusServiceReview review, HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:review:create");
    CampusServiceOrder order = orderMapper.selectById(review.getOrderId());
    Long loginUserId = permissionService.getLoginUserId(request);
    if (order == null || !loginUserId.equals(order.getUserId())) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "订单不存在");
    }
    if (order.getStatus() == null || order.getStatus() != 3) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "订单完成后才能评价");
    }
    Long existingCount = reviewMapper.selectCount(new LambdaQueryWrapper<CampusServiceReview>()
      .eq(CampusServiceReview::getOrderId, order.getId())
      .eq(CampusServiceReview::getStatus, 1));
    if (existingCount != null && existingCount > 0) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "该订单已经评价过");
    }
    if (review.getRating() == null || review.getRating() < 1 || review.getRating() > 5) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "评分必须在1到5之间");
    }
    if (!StringUtils.hasText(review.getContent())) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "评价内容不能为空");
    }
    review.setId(null);
    review.setServiceId(order.getServiceId());
    review.setUserId(order.getUserId());
    review.setAssigneeId(order.getAssigneeId());
    review.setStatus(1);
    reviewMapper.insert(review);
    statsCache.evictServiceStats(review.getServiceId());
    homeCacheInvalidationService.evictServices();
    return ResponseEntity.ok(review);
  }

  private List<Map<String, Object>> toResponseList(List<CampusServiceReview> reviews) {
    if (reviews == null || reviews.isEmpty()) {
      return List.of();
    }
    Set<Long> serviceIds = reviews.stream()
      .map(CampusServiceReview::getServiceId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, CampusService> serviceMap = serviceIds.isEmpty()
      ? Map.of()
      : serviceMapper.selectBatchIds(serviceIds).stream()
      .collect(Collectors.toMap(CampusService::getId, Function.identity()));

    Set<Long> orderIds = reviews.stream()
      .map(CampusServiceReview::getOrderId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, CampusServiceOrder> orderMap = orderIds.isEmpty()
      ? Map.of()
      : orderMapper.selectBatchIds(orderIds).stream()
      .collect(Collectors.toMap(CampusServiceOrder::getId, Function.identity()));

    Set<Long> employeeIds = reviews.stream()
      .flatMap(review -> Stream.of(review.getUserId(), review.getAssigneeId()))
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, Employee> employeeMap = employeeIds.isEmpty()
      ? Map.of()
      : employeeMapper.selectBatchIds(employeeIds).stream()
      .collect(Collectors.toMap(Employee::getId, Function.identity()));

    return reviews.stream().map(review -> {
      CampusService service = serviceMap.get(review.getServiceId());
      CampusServiceOrder order = orderMap.get(review.getOrderId());
      Employee user = employeeMap.get(review.getUserId());
      Employee assignee = employeeMap.get(review.getAssigneeId());
      Map<String, Object> map = new HashMap<>();
      map.put("id", review.getId());
      map.put("orderId", review.getOrderId());
      map.put("serviceId", review.getServiceId());
      map.put("serviceName", service == null ? "-" : service.getName());
      map.put("orderTitle", order == null ? "-" : order.getTitle());
      map.put("userId", review.getUserId());
      map.put("userName", user == null ? "-" : user.getRealName());
      map.put("assigneeId", review.getAssigneeId());
      map.put("assigneeName", assignee == null ? "-" : assignee.getRealName());
      map.put("rating", review.getRating());
      map.put("content", review.getContent());
      map.put("status", review.getStatus());
      map.put("createdAt", review.getCreatedAt());
      map.put("updatedAt", review.getUpdatedAt());
      return map;
    }).toList();
  }

  @Data
  public static class ReviewPageRequest {
    private Integer pageNum = 1;
    private Integer pageSize = 10;
    private Long serviceId;
    private Long orderId;

    public Integer getPageNum() {
      return PageUtils.pageNum(pageNum);
    }

    public Integer getPageSize() {
      return PageUtils.pageSize(pageSize);
    }
  }
}
