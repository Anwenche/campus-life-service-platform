package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.entity.CampusAddress;
import com.anwenche.csi.entity.CampusService;
import com.anwenche.csi.entity.CampusServiceOrder;
import com.anwenche.csi.entity.CampusServiceReview;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.mapper.CampusAddressMapper;
import com.anwenche.csi.mapper.CampusServiceMapper;
import com.anwenche.csi.mapper.CampusServiceOrderMapper;
import com.anwenche.csi.mapper.CampusServiceReviewMapper;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.service.cache.CacheTtl;
import com.anwenche.csi.service.cache.CampusServiceStatsCache;
import com.anwenche.csi.service.cache.HomeCacheInvalidationService;
import com.anwenche.csi.service.cache.RedisCacheService;
import com.anwenche.csi.service.cache.RedisCacheKeys;
import com.anwenche.csi.util.PageUtils;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.concurrent.ThreadLocalRandom;
import java.util.function.Function;
import java.util.stream.Collectors;
import java.util.stream.Stream;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/campus-service-orders")
@Tag(name = "校园服务订单", description = "校园便利服务订单相关接口")
public class CampusServiceOrderController {
  private final CampusServiceOrderMapper orderMapper;
  private final CampusAddressMapper addressMapper;
  private final CampusServiceMapper serviceMapper;
  private final CampusServiceReviewMapper reviewMapper;
  private final EmployeeMapper employeeMapper;
  private final PermissionService permissionService;
  private final CampusServiceStatsCache statsCache;
  private final RedisCacheService redisCacheService;
  private final HomeCacheInvalidationService homeCacheInvalidationService;
  private final ObjectMapper objectMapper;

  @PostMapping("/page")
  @Operation(summary = "分页查询校园服务订单", description = "管理员看全部订单，学生和教师只看自己的订单")
  public ResponseEntity<?> page(@RequestBody OrderPageRequest pageRequest, HttpServletRequest request) {
    boolean admin = currentUserCanManageOrders(request);
    LambdaQueryWrapper<CampusServiceOrder> wrapper = new LambdaQueryWrapper<>();

    if (!admin) {
      wrapper.eq(CampusServiceOrder::getUserId, getLoginUserId(request));
    }
    if (pageRequest.getStatus() != null) {
      wrapper.eq(CampusServiceOrder::getStatus, pageRequest.getStatus());
    }
    if (pageRequest.getServiceId() != null) {
      wrapper.eq(CampusServiceOrder::getServiceId, pageRequest.getServiceId());
    }
    if (StringUtils.hasText(pageRequest.getKeyword())) {
      wrapper.and(query -> query
        .like(CampusServiceOrder::getTitle, pageRequest.getKeyword())
        .or()
        .like(CampusServiceOrder::getDescription, pageRequest.getKeyword())
        .or()
        .like(CampusServiceOrder::getContactPhone, pageRequest.getKeyword()));
    }
    wrapper.orderByDesc(CampusServiceOrder::getCreatedAt);

    Page<CampusServiceOrder> orderPage = orderMapper.selectPage(
      PageUtils.page(pageRequest.getPageNum(), pageRequest.getPageSize()),
      wrapper
    );
    Map<String, Object> response = new HashMap<>();
    response.put("records", toResponseList(orderPage.getRecords()));
    response.put("total", orderPage.getTotal());
    response.put("pageNum", orderPage.getCurrent());
    response.put("pageSize", orderPage.getSize());
    return ResponseEntity.ok(response);
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取校园服务订单详情", description = "根据ID获取订单详情")
  public ResponseEntity<?> get(@PathVariable Long id, HttpServletRequest request) {
    CampusServiceOrder order = orderMapper.selectById(id);
    if (order == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "订单不存在");
    }
    if (!currentUserCanManageOrders(request) && !getLoginUserId(request).equals(order.getUserId())) {
      throw new BusinessException(HttpStatus.FORBIDDEN.value(), "没有权限查看此订单");
    }
    return ResponseEntity.ok(toResponseList(List.of(order)).get(0));
  }

  @GetMapping("/publish-context")
  @Operation(summary = "获取发布需求上下文", description = "返回当前用户地址、手机号、公共地点和最近同类订单")
  public ResponseEntity<?> publishContext(@RequestParam Long serviceId, HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:order:create");
    Long userId = getLoginUserId(request);
    CampusService service = serviceMapper.selectById(serviceId);
    if (service == null || service.getStatus() == null || service.getStatus() != 1) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "服务不存在或已停用");
    }

    List<CampusAddress> addresses = addressMapper.selectPage(PageUtils.page(1, 50), new LambdaQueryWrapper<CampusAddress>()
      .eq(CampusAddress::getUserId, userId)
      .eq(CampusAddress::getStatus, 1)
      .orderByDesc(CampusAddress::getIsDefault)
      .orderByDesc(CampusAddress::getUsageCount)
      .orderByDesc(CampusAddress::getLastUsedAt)
      .orderByDesc(CampusAddress::getUpdatedAt)
      .orderByDesc(CampusAddress::getId)).getRecords();

    Page<CampusServiceOrder> recentPage = orderMapper.selectPage(PageUtils.page(1, 3), new LambdaQueryWrapper<CampusServiceOrder>()
      .eq(CampusServiceOrder::getUserId, userId)
      .eq(CampusServiceOrder::getServiceId, serviceId)
      .orderByDesc(CampusServiceOrder::getCreatedAt));

    Employee user = employeeMapper.selectById(userId);
    Map<String, Object> response = new HashMap<>();
    response.put("addresses", addresses);
    response.put("defaultAddress", addresses.stream().filter(item -> Objects.equals(item.getIsDefault(), 1)).findFirst().orElse(null));
    response.put("publicLocations", publicLocations(service));
    response.put("phoneOptions", phoneOptions(user, addresses, recentPage.getRecords()));
    response.put("recentOrders", toResponseList(recentPage.getRecords()));
    return ResponseEntity.ok(response);
  }

  @PostMapping
  @Operation(summary = "创建校园服务订单", description = "登录用户提交跑腿、报修、二手交易等服务订单")
  public ResponseEntity<?> create(@RequestBody CampusServiceOrder order, HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:order:create");
    CampusService service = serviceMapper.selectById(order.getServiceId());
    if (service == null || service.getStatus() == null || service.getStatus() != 1) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "服务不存在或已停用");
    }
    validateOrder(order, service, request);
    order.setId(null);
    order.setUserId(getLoginUserId(request));
    order.setOrderNo(generateOrderNo());
    order.setStatus(1);
    order.setFee(service.getBasePrice() == null ? BigDecimal.ZERO : service.getBasePrice());
    orderMapper.insert(order);
    touchAddress(order.getPickupAddressId(), order.getUserId());
    touchAddress(order.getDeliveryAddressId(), order.getUserId());
    statsCache.evictServiceStats(order.getServiceId());
    evictOrderStats(order.getUserId());
    return ResponseEntity.ok(toResponseList(List.of(order)).get(0));
  }

  @PutMapping("/{id}/status")
  @Operation(summary = "修改校园服务订单状态", description = "管理员可处理订单；学生和教师可取消自己的待接单订单")
  public ResponseEntity<?> updateStatus(
    @PathVariable Long id,
    @RequestBody OrderStatusRequest statusRequest,
    HttpServletRequest request
  ) {
    CampusServiceOrder order = orderMapper.selectById(id);
    if (order == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "订单不存在");
    }
    boolean admin = currentUserCanManageOrders(request);
    Integer status = statusRequest.getStatus();
    if (!admin) {
      if (!getLoginUserId(request).equals(order.getUserId()) || status == null || status != 0 || order.getStatus() == null || order.getStatus() != 1) {
        throw new BusinessException(HttpStatus.FORBIDDEN.value(), "没有权限修改此订单");
      }
    } else if (status != null && (status == 2 || status == 3)) {
      permissionService.requirePermission(request, "campus:order:accept");
    }
    if (status == null || status < 0 || status > 3) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "订单状态不正确");
    }
    order.setStatus(status);
    if (admin && status == 2) {
      order.setAssigneeId(getLoginUserId(request));
    }
    if (StringUtils.hasText(statusRequest.getRemark())) {
      order.setRemark(statusRequest.getRemark());
    }
    orderMapper.updateById(order);
    statsCache.evictServiceStats(order.getServiceId());
    evictOrderStats(order.getUserId());
    return ResponseEntity.ok(toResponseList(List.of(orderMapper.selectById(id))).get(0));
  }

  @GetMapping("/stats")
  @Operation(summary = "获取校园服务订单统计", description = "管理员统计全部订单，学生和教师统计自己的订单")
  public ResponseEntity<?> stats(HttpServletRequest request) {
    boolean admin = currentUserCanManageOrders(request);
    Long loginUserId = getLoginUserId(request);
    String cacheKey = admin ? RedisCacheKeys.orderStatsAdmin() : RedisCacheKeys.orderStatsUser(loginUserId);
    Map<?, ?> stats = redisCacheService.getOrLoadSynchronized(
      cacheKey,
      Map.class,
      CacheTtl.ORDER_STATS,
      CacheTtl.EMPTY_VALUE,
      () -> buildOrderStats(admin, request)
    );
    return ResponseEntity.ok(stats);
  }

  private void evictOrderStats(Long userId) {
    redisCacheService.delete(RedisCacheKeys.orderStatsAdmin());
    homeCacheInvalidationService.evictStatistics();
    homeCacheInvalidationService.evictServices();
    if (userId != null) {
      redisCacheService.delete(RedisCacheKeys.orderStatsUser(userId));
    }
  }

  private Map<String, Object> buildOrderStats(boolean admin, HttpServletRequest request) {
    Map<Integer, Long> statusCountMap = buildStatusCountMap(admin, request);
    long total = statusCountMap.values().stream().mapToLong(Long::longValue).sum();
    Map<String, Object> stats = new HashMap<>();
    stats.put("total", total);
    stats.put("pending", statusCountMap.getOrDefault(1, 0L));
    stats.put("processing", statusCountMap.getOrDefault(2, 0L));
    stats.put("finished", statusCountMap.getOrDefault(3, 0L));
    stats.put("canceled", statusCountMap.getOrDefault(0, 0L));
    return stats;
  }

  private Map<Integer, Long> buildStatusCountMap(boolean admin, HttpServletRequest request) {
    QueryWrapper<CampusServiceOrder> wrapper = new QueryWrapper<>();
    wrapper.select("status", "COUNT(*) AS metric_count").groupBy("status");
    if (!admin) {
      wrapper.eq("user_id", getLoginUserId(request));
    }
    return orderMapper.selectMaps(wrapper).stream()
      .collect(Collectors.toMap(
        row -> row.get("status") == null ? -1 : ((Number) row.get("status")).intValue(),
        row -> ((Number) row.get("metric_count")).longValue()
      ));
  }

  private List<Map<String, Object>> toResponseList(List<CampusServiceOrder> orders) {
    if (orders == null || orders.isEmpty()) {
      return List.of();
    }
    Set<Long> serviceIds = orders.stream()
      .map(CampusServiceOrder::getServiceId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, CampusService> serviceMap = serviceIds.isEmpty()
      ? Map.of()
      : serviceMapper.selectBatchIds(serviceIds).stream()
      .collect(Collectors.toMap(CampusService::getId, Function.identity()));

    Set<Long> employeeIds = orders.stream()
      .flatMap(order -> Stream.of(order.getUserId(), order.getAssigneeId()))
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, Employee> employeeMap = employeeIds.isEmpty()
      ? Map.of()
      : employeeMapper.selectBatchIds(employeeIds).stream()
      .collect(Collectors.toMap(Employee::getId, Function.identity()));

    Set<Long> orderIds = orders.stream()
      .map(CampusServiceOrder::getId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, CampusServiceReview> reviewMap = orderIds.isEmpty()
      ? Map.of()
      : reviewMapper.selectList(new LambdaQueryWrapper<CampusServiceReview>()
        .in(CampusServiceReview::getOrderId, orderIds)
        .eq(CampusServiceReview::getStatus, 1))
      .stream()
      .collect(Collectors.toMap(CampusServiceReview::getOrderId, Function.identity()));

    return orders.stream().map(order -> {
      CampusService service = serviceMap.get(order.getServiceId());
      Employee user = employeeMap.get(order.getUserId());
      Employee assignee = employeeMap.get(order.getAssigneeId());
      CampusServiceReview review = reviewMap.get(order.getId());
      Map<String, Object> map = new HashMap<>();
      map.put("id", order.getId());
      map.put("orderNo", order.getOrderNo());
      map.put("serviceId", order.getServiceId());
      map.put("serviceName", service == null ? "-" : service.getName());
      map.put("serviceCategory", service == null ? "-" : service.getCategory());
      map.put("userId", order.getUserId());
      map.put("userName", user == null ? "-" : user.getRealName());
      map.put("assigneeId", order.getAssigneeId());
      map.put("assigneeName", assignee == null ? "-" : assignee.getRealName());
      map.put("title", order.getTitle());
      map.put("description", order.getDescription());
      map.put("pickupAddressId", order.getPickupAddressId());
      map.put("deliveryAddressId", order.getDeliveryAddressId());
      map.put("pickupAddress", order.getPickupAddress());
      map.put("deliveryAddress", order.getDeliveryAddress());
      map.put("contactPhone", order.getContactPhone());
      map.put("appointmentTime", order.getAppointmentTime());
      map.put("timePreference", order.getTimePreference());
      map.put("servicePayload", order.getServicePayload());
      map.put("fee", order.getFee());
      map.put("status", order.getStatus());
      map.put("statusName", statusName(order.getStatus()));
      map.put("reviewed", review != null);
      map.put("rating", review == null ? null : review.getRating());
      map.put("reviewContent", review == null ? null : review.getContent());
      map.put("remark", order.getRemark());
      map.put("createdAt", order.getCreatedAt());
      map.put("updatedAt", order.getUpdatedAt());
      return map;
    }).toList();
  }

  private void validateOrder(CampusServiceOrder order, CampusService service, HttpServletRequest request) {
    if (!StringUtils.hasText(order.getTitle())) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "需求标题不能为空");
    }
    if (order.getAppointmentTime() == null) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "请选择预约时间");
    }
    if (order.getAppointmentTime().isBefore(LocalDateTime.now().minusMinutes(1))) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "预约时间不能早于当前时间");
    }
    String phone = normalizePhone(order.getContactPhone());
    if (!phone.matches("^1[3-9]\\d{9}$")) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "手机号格式不正确");
    }
    order.setContactPhone(phone);

    Long loginUserId = getLoginUserId(request);
    if (order.getPickupAddressId() != null) {
      CampusAddress address = requireOwnAddress(order.getPickupAddressId(), loginUserId);
      if (!StringUtils.hasText(order.getPickupAddress())) {
        order.setPickupAddress(addressText(address));
      }
    }
    if (order.getDeliveryAddressId() != null) {
      CampusAddress address = requireOwnAddress(order.getDeliveryAddressId(), loginUserId);
      if (!StringUtils.hasText(order.getDeliveryAddress())) {
        order.setDeliveryAddress(addressText(address));
      }
    }

    Map<String, Object> payload = parsePayload(order.getServicePayload());
    String scene = serviceScene(service);
    List<String> missingFields = requiredFields(scene).stream()
      .filter(field -> !hasPayloadValue(payload, field))
      .toList();
    if (!missingFields.isEmpty()) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "请补充完整服务需求信息");
    }

    if (needsPickup(scene) && !StringUtils.hasText(order.getPickupAddress())) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "请选择取件或服务地点");
    }
    if (needsDelivery(scene) && !StringUtils.hasText(order.getDeliveryAddress())) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "请选择送达地点");
    }
  }

  private CampusAddress requireOwnAddress(Long id, Long loginUserId) {
    CampusAddress address = addressMapper.selectById(id);
    if (address == null || !loginUserId.equals(address.getUserId()) || address.getStatus() == null || address.getStatus() != 1) {
      throw new BusinessException(HttpStatus.FORBIDDEN.value(), "不能使用不属于自己的地址");
    }
    return address;
  }

  private void touchAddress(Long id, Long userId) {
    if (id == null || userId == null) {
      return;
    }
    CampusAddress address = addressMapper.selectById(id);
    if (address == null || !userId.equals(address.getUserId())) {
      return;
    }
    CampusAddress update = new CampusAddress();
    update.setId(id);
    update.setUsageCount((address.getUsageCount() == null ? 0 : address.getUsageCount()) + 1);
    update.setLastUsedAt(LocalDateTime.now());
    addressMapper.updateById(update);
  }

  private String normalizePhone(String value) {
    return value == null ? "" : value.replaceAll("[\\s-]", "");
  }

  private Map<String, Object> parsePayload(String payload) {
    if (!StringUtils.hasText(payload)) {
      return Map.of();
    }
    try {
      return objectMapper.readValue(payload, new TypeReference<>() {});
    } catch (Exception ex) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "服务需求信息格式不正确");
    }
  }

  private boolean hasPayloadValue(Map<String, Object> payload, String field) {
    Object value = payload.get(field);
    if (value == null) {
      return false;
    }
    if (value instanceof String text) {
      return StringUtils.hasText(text);
    }
    return true;
  }

  private String serviceScene(CampusService service) {
    String text = ((service.getName() == null ? "" : service.getName()) + " " + (service.getCategory() == null ? "" : service.getCategory())).toLowerCase();
    if (text.contains("食堂") || text.contains("餐") || text.contains("帮买")) return "canteen";
    if (text.contains("报修") || text.contains("维修") || text.contains("宿舍")) return "repair";
    if (text.contains("二手") || text.contains("闲置") || text.contains("交易")) return "secondhand";
    if (text.contains("学习") || text.contains("互助") || text.contains("辅导")) return "study";
    if (text.contains("打印") || text.contains("资料")) return "print";
    if (text.contains("快递") || text.contains("代取") || text.contains("跑腿")) return "express";
    return "general";
  }

  private List<String> requiredFields(String scene) {
    return switch (scene) {
      case "canteen" -> List.of("items", "quantity");
      case "repair" -> List.of("issueType", "faultDescription");
      case "secondhand" -> List.of("itemName", "condition", "price");
      case "study" -> List.of("subject", "helpType", "question");
      case "print" -> List.of("pages", "copies", "printMode");
      case "express" -> List.of("packageCount", "packageSize", "pickupCode");
      default -> List.of("taskName", "materials");
    };
  }

  private boolean needsPickup(String scene) {
    return !Set.of("secondhand", "study").contains(scene);
  }

  private boolean needsDelivery(String scene) {
    return Set.of("express", "canteen", "print").contains(scene);
  }

  private List<Map<String, Object>> publicLocations(CampusService service) {
    String scene = serviceScene(service);
    List<Map<String, Object>> locations = new ArrayList<>();
    if ("canteen".equals(scene)) {
      locations.add(publicLocation("一食堂", "主校区", "一食堂一楼", "食堂"));
      locations.add(publicLocation("二食堂", "主校区", "二食堂窗口区", "食堂"));
      locations.add(publicLocation("便利店", "主校区", "生活服务区便利店", "店铺"));
    } else if ("repair".equals(scene)) {
      locations.add(publicLocation("3号宿舍", "主校区", "3号宿舍楼", "宿舍"));
      locations.add(publicLocation("5号宿舍", "主校区", "5号宿舍楼", "宿舍"));
      locations.add(publicLocation("后勤服务中心", "主校区", "综合服务楼101", "服务中心"));
    } else if ("secondhand".equals(scene)) {
      locations.add(publicLocation("学生活动中心", "主校区", "学生活动中心广场", "交易点"));
      locations.add(publicLocation("图书馆门口", "主校区", "图书馆南门", "交易点"));
    } else if ("study".equals(scene)) {
      locations.add(publicLocation("图书馆", "主校区", "图书馆三楼自习区", "学习"));
      locations.add(publicLocation("教学楼A区", "主校区", "明德楼A203", "教室"));
    } else {
      locations.add(publicLocation("校园快递服务点", "主校区", "快递服务中心", "公共地点"));
      locations.add(publicLocation("宿舍区大厅", "主校区", "3号宿舍楼大厅", "公共地点"));
      locations.add(publicLocation("教学楼服务台", "主校区", "明德楼一楼", "公共地点"));
    }
    return locations;
  }

  private Map<String, Object> publicLocation(String name, String campus, String detail, String tag) {
    Map<String, Object> location = new LinkedHashMap<>();
    location.put("id", "public:" + name);
    location.put("addressName", name);
    location.put("campusName", campus);
    location.put("building", name);
    location.put("detailAddress", detail);
    location.put("contactName", "校园服务点");
    location.put("contactPhone", "");
    location.put("addressTag", tag);
    location.put("isDefault", 0);
    return location;
  }

  private List<Map<String, Object>> phoneOptions(Employee user, List<CampusAddress> addresses, List<CampusServiceOrder> recentOrders) {
    Map<String, Map<String, Object>> options = new LinkedHashMap<>();
    addPhoneOption(options, user == null ? null : user.getPhone(), "个人资料");
    addresses.stream()
      .sorted((left, right) -> Integer.compare(right.getIsDefault() == null ? 0 : right.getIsDefault(), left.getIsDefault() == null ? 0 : left.getIsDefault()))
      .forEach(address -> addPhoneOption(options, address.getContactPhone(), address.getIsDefault() != null && address.getIsDefault() == 1 ? "默认地址" : "常用地址"));
    recentOrders.forEach(order -> addPhoneOption(options, order.getContactPhone(), "最近订单"));
    return new ArrayList<>(options.values());
  }

  private void addPhoneOption(Map<String, Map<String, Object>> options, String phone, String source) {
    String normalized = normalizePhone(phone);
    if (!normalized.matches("^1[3-9]\\d{9}$") || options.containsKey(normalized)) {
      return;
    }
    Map<String, Object> item = new HashMap<>();
    item.put("phone", normalized);
    item.put("maskedPhone", maskPhone(normalized));
    item.put("source", source);
    options.put(normalized, item);
  }

  private String maskPhone(String phone) {
    if (phone == null || phone.length() < 7) {
      return phone;
    }
    return phone.substring(0, 3) + "****" + phone.substring(phone.length() - 4);
  }

  private String addressText(CampusAddress address) {
    return Stream.of(address.getCampusName(), address.getBuilding(), address.getRoomNo(), address.getDetailAddress())
      .filter(StringUtils::hasText)
      .distinct()
      .collect(Collectors.joining(" "));
  }

  private String generateOrderNo() {
    return "CS" + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"))
      + ThreadLocalRandom.current().nextInt(1000, 10000);
  }

  private String statusName(Integer status) {
    if (status == null) {
      return "待接单";
    }
    return switch (status) {
      case 0 -> "已取消";
      case 2 -> "进行中";
      case 3 -> "已完成";
      default -> "待接单";
    };
  }

  private boolean currentUserCanManageOrders(HttpServletRequest request) {
    Long loginUserId = getLoginUserId(request);
    return permissionService.hasPermission(loginUserId, "campus:order:manage");
  }

  private Long getLoginUserId(HttpServletRequest request) {
    return permissionService.getLoginUserId(request);
  }

  @Data
  public static class OrderPageRequest {
    private Integer pageNum = 1;
    private Integer pageSize = 10;
    private String keyword;
    private Long serviceId;
    private Integer status;

    public Integer getPageNum() {
      return PageUtils.pageNum(pageNum);
    }

    public Integer getPageSize() {
      return PageUtils.pageSize(pageSize);
    }
  }

  @Data
  public static class OrderStatusRequest {
    private Integer status;
    private String remark;
  }
}
