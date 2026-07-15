package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.entity.CampusService;
import com.anwenche.csi.mapper.CampusServiceMapper;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.service.cache.CacheTtl;
import com.anwenche.csi.service.cache.CampusServiceStatsCache;
import com.anwenche.csi.service.cache.CampusServiceStatsCache.ServiceStats;
import com.anwenche.csi.service.cache.HomeCacheInvalidationService;
import com.anwenche.csi.service.cache.RedisCacheService;
import com.anwenche.csi.service.cache.RedisCacheKeys;
import com.anwenche.csi.util.PageUtils;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/campus-services")
@Tag(name = "校园便利服务", description = "校园便利服务项目相关接口")
public class CampusServiceController {
  private final CampusServiceMapper campusServiceMapper;
  private final PermissionService permissionService;
  private final CampusServiceStatsCache statsCache;
  private final RedisCacheService redisCacheService;
  private final HomeCacheInvalidationService homeCacheInvalidationService;

  @GetMapping
  @Operation(summary = "分页查询校园服务", description = "查询跑腿、快递、报修、二手交易等服务项目")
  public ResponseEntity<?> page(
    @RequestParam(defaultValue = "1") Integer pageNum,
    @RequestParam(defaultValue = "10") Integer pageSize,
    @RequestParam(required = false) String keyword,
    @RequestParam(required = false) String category,
    @RequestParam(required = false) Integer status
  ) {
    LambdaQueryWrapper<CampusService> wrapper = new LambdaQueryWrapper<>();
    if (StringUtils.hasText(keyword)) {
      wrapper.and(query -> query
        .like(CampusService::getName, keyword)
        .or()
        .like(CampusService::getDescription, keyword));
    }
    if (StringUtils.hasText(category)) {
      wrapper.eq(CampusService::getCategory, category);
    }
    if (status != null) {
      wrapper.eq(CampusService::getStatus, status);
    }
    wrapper.orderByAsc(CampusService::getSort).orderByDesc(CampusService::getCreatedAt);
    Page<CampusService> page = campusServiceMapper.selectPage(PageUtils.page(pageNum, pageSize), wrapper);
    Map<String, Object> response = new HashMap<>();
    response.put("records", enrichServices(page.getRecords()));
    response.put("total", page.getTotal());
    response.put("pageNum", page.getCurrent());
    response.put("pageSize", page.getSize());
    return ResponseEntity.ok(response);
  }

  @GetMapping("/hot")
  @Operation(summary = "热门校园服务", description = "获取首页推荐的热门校园服务")
  public ResponseEntity<?> hot(@RequestParam(defaultValue = "5") Integer limit) {
    int safeLimit = PageUtils.limit(limit, 5, PageUtils.MAX_HOME_LIMIT);
    List<?> services = redisCacheService.getOrLoadSynchronized(
      RedisCacheKeys.hotServices(safeLimit),
      List.class,
      CacheTtl.HOT_SERVICES,
      CacheTtl.EMPTY_VALUE,
      () -> loadHotServices(safeLimit)
    );
    return ResponseEntity.ok(services);
  }

  @GetMapping("/categories")
  @Operation(summary = "校园服务分类", description = "获取启用状态的校园服务分类")
  public ResponseEntity<?> categories() {
    List<?> categories = redisCacheService.getOrLoadSynchronized(
      RedisCacheKeys.serviceCategories(),
      List.class,
      CacheTtl.SERVICE_CATEGORIES,
      CacheTtl.EMPTY_VALUE,
      this::loadCategories
    );
    return ResponseEntity.ok(categories);
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取校园服务详情", description = "根据ID获取校园服务详情")
  public ResponseEntity<?> get(@PathVariable Long id) {
    CampusService service = campusServiceMapper.selectById(id);
    if (service == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "服务不存在");
    }
    return ResponseEntity.ok(enrichServices(List.of(service)).get(0));
  }

  @PostMapping
  @Operation(summary = "新增校园服务", description = "管理员新增校园便利服务项目")
  public ResponseEntity<?> create(@RequestBody CampusService service, HttpServletRequest request) {
    requireAdmin(request);
    if (service.getStatus() == null) {
      service.setStatus(1);
    }
    if (service.getSort() == null) {
      service.setSort(0);
    }
    campusServiceMapper.insert(service);
    statsCache.evictServiceStats(service.getId());
    evictCatalogCache();
    return ResponseEntity.ok(service);
  }

  @PutMapping("/{id}")
  @Operation(summary = "修改校园服务", description = "管理员修改校园便利服务项目")
  public ResponseEntity<?> update(@PathVariable Long id, @RequestBody CampusService service, HttpServletRequest request) {
    requireAdmin(request);
    service.setId(id);
    campusServiceMapper.updateById(service);
    statsCache.evictServiceStats(id);
    evictCatalogCache();
    return ResponseEntity.ok(campusServiceMapper.selectById(id));
  }

  @PutMapping("/{id}/status")
  @Operation(summary = "切换校园服务状态", description = "管理员启用或停用校园服务")
  public ResponseEntity<?> toggleStatus(@PathVariable Long id, HttpServletRequest request) {
    requireAdmin(request);
    CampusService service = campusServiceMapper.selectById(id);
    if (service == null) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "服务不存在");
    }
    service.setStatus(service.getStatus() != null && service.getStatus() == 1 ? 0 : 1);
    campusServiceMapper.updateById(service);
    statsCache.evictServiceStats(id);
    evictCatalogCache();
    return ResponseEntity.ok("状态切换成功");
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除校园服务", description = "管理员删除校园服务项目")
  public ResponseEntity<?> delete(@PathVariable Long id, HttpServletRequest request) {
    requireAdmin(request);
    campusServiceMapper.deleteById(id);
    statsCache.evictServiceStats(id);
    evictCatalogCache();
    return ResponseEntity.ok("删除成功");
  }

  private void requireAdmin(HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:service:manage");
  }

  private void evictCatalogCache() {
    homeCacheInvalidationService.evictServices();
    homeCacheInvalidationService.evictServiceCategories();
  }

  private List<Map<String, Object>> loadHotServices(int safeLimit) {
    LambdaQueryWrapper<CampusService> wrapper = new LambdaQueryWrapper<>();
    wrapper.eq(CampusService::getStatus, 1)
      .orderByAsc(CampusService::getSort)
      .orderByDesc(CampusService::getCreatedAt);
    Page<CampusService> page = campusServiceMapper.selectPage(new Page<>(1, safeLimit), wrapper);
    return enrichServices(page.getRecords());
  }

  private List<Object> loadCategories() {
    return campusServiceMapper.selectObjs(new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<CampusService>()
      .select("category")
      .eq("status", 1)
      .groupBy("category")
      .orderByAsc("category"));
  }

  private List<Map<String, Object>> enrichServices(List<CampusService> services) {
    if (services == null || services.isEmpty()) {
      return List.of();
    }
    Set<Long> serviceIds = services.stream()
      .map(CampusService::getId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());

    Map<Long, ServiceStats> statsMap = statsCache.getStats(serviceIds);

    return services.stream().map(service -> {
      Map<String, Object> map = new HashMap<>();
      map.put("id", service.getId());
      map.put("name", service.getName());
      map.put("category", service.getCategory());
      map.put("description", service.getDescription());
      map.put("basePrice", service.getBasePrice());
      map.put("coverImage", service.getCoverImage());
      map.put("sort", service.getSort());
      map.put("status", service.getStatus());
      map.put("createdAt", service.getCreatedAt());
      map.put("updatedAt", service.getUpdatedAt());
      ServiceStats stats = statsMap.get(service.getId());
      BigDecimal avgRating = stats == null ? BigDecimal.ZERO : stats.getAvgRating();
      map.put("orderCount", stats == null ? 0L : stats.getOrderCount());
      map.put("reviewCount", stats == null ? 0L : stats.getReviewCount());
      map.put("avgRating", avgRating.setScale(1, RoundingMode.HALF_UP));
      return map;
    }).toList();
  }
}
