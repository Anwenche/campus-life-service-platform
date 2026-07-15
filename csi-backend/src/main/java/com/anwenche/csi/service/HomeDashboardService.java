package com.anwenche.csi.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.entity.CampusService;
import com.anwenche.csi.entity.CampusServiceOrder;
import com.anwenche.csi.entity.Notice;
import com.anwenche.csi.mapper.CampusServiceMapper;
import com.anwenche.csi.mapper.CampusServiceOrderMapper;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.mapper.NoticeMapper;
import com.anwenche.csi.service.cache.CacheTtl;
import com.anwenche.csi.service.cache.CampusServiceStatsCache;
import com.anwenche.csi.service.cache.CampusServiceStatsCache.ServiceStats;
import com.anwenche.csi.service.cache.RedisCacheService;
import com.anwenche.csi.service.cache.RedisCacheKeys;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.Executor;
import java.util.function.Supplier;
import java.util.stream.Collectors;

@Slf4j
@Service
public class HomeDashboardService {
  private static final int HOME_LIMIT = 5;

  private final RedisCacheService redisCacheService;
  private final CampusServiceStatsCache statsCache;
  private final CampusServiceMapper campusServiceMapper;
  private final CampusServiceOrderMapper orderMapper;
  private final NoticeMapper noticeMapper;
  private final EmployeeMapper employeeMapper;
  private final Executor homeAsyncExecutor;

  public HomeDashboardService(
    RedisCacheService redisCacheService,
    CampusServiceStatsCache statsCache,
    CampusServiceMapper campusServiceMapper,
    CampusServiceOrderMapper orderMapper,
    NoticeMapper noticeMapper,
    EmployeeMapper employeeMapper,
    @Qualifier("homeAsyncExecutor") Executor homeAsyncExecutor
  ) {
    this.redisCacheService = redisCacheService;
    this.statsCache = statsCache;
    this.campusServiceMapper = campusServiceMapper;
    this.orderMapper = orderMapper;
    this.noticeMapper = noticeMapper;
    this.employeeMapper = employeeMapper;
    this.homeAsyncExecutor = homeAsyncExecutor;
  }

  public Map<?, ?> dashboard() {
    CompletableFuture<List<?>> servicesFuture = supplyDashboardModule("services", this::loadCachedServices, List.of());
    CompletableFuture<Map<?, ?>> statisticsFuture = supplyDashboardModule("statistics", this::loadCachedStatistics, Map.of());
    CompletableFuture<List<?>> noticesFuture = supplyDashboardModule("notices", this::loadCachedNotices, List.of());
    CompletableFuture<List<?>> categoriesFuture = supplyDashboardModule("categories", this::loadCachedCategories, List.of());

    CompletableFuture.allOf(servicesFuture, statisticsFuture, noticesFuture, categoriesFuture).join();
    Map<String, Object> dashboard = new HashMap<>();
    dashboard.put("services", servicesFuture.join());
    dashboard.put("statistics", statisticsFuture.join());
    dashboard.put("notices", noticesFuture.join());
    dashboard.put("categories", categoriesFuture.join());
    return dashboard;
  }

  private <T> CompletableFuture<T> supplyDashboardModule(String module, Supplier<T> supplier, T fallback) {
    try {
      return CompletableFuture.supplyAsync(supplier, homeAsyncExecutor)
        .exceptionally(e -> {
          log.warn("Dashboard module load failed, return fallback. module={}, reason={}", module, e.getMessage());
          return fallback;
        });
    } catch (RuntimeException e) {
      log.warn("Dashboard module submit failed, return fallback. module={}, reason={}", module, e.getMessage());
      return CompletableFuture.completedFuture(fallback);
    }
  }

  private List<?> loadCachedServices() {
    return redisCacheService.getOrLoadSynchronized(
      RedisCacheKeys.homeServices(),
      List.class,
      CacheTtl.HOME_DASHBOARD,
      CacheTtl.EMPTY_VALUE,
      this::loadServices
    );
  }

  private Map<?, ?> loadCachedStatistics() {
    return redisCacheService.getOrLoadSynchronized(
      RedisCacheKeys.homeStatistics(),
      Map.class,
      CacheTtl.HOME_DASHBOARD,
      CacheTtl.EMPTY_VALUE,
      this::loadStatistics
    );
  }

  private List<?> loadCachedNotices() {
    return redisCacheService.getOrLoadSynchronized(
      RedisCacheKeys.homeNotices(),
      List.class,
      CacheTtl.HOME_DASHBOARD,
      CacheTtl.EMPTY_VALUE,
      this::loadNotices
    );
  }

  private List<?> loadCachedCategories() {
    return redisCacheService.getOrLoadSynchronized(
      RedisCacheKeys.homeCategories(),
      List.class,
      CacheTtl.SERVICE_CATEGORIES,
      CacheTtl.EMPTY_VALUE,
      this::loadCategories
    );
  }

  private List<Map<String, Object>> loadServices() {
    Page<CampusService> page = campusServiceMapper.selectPage(
      new Page<>(1, HOME_LIMIT),
      new LambdaQueryWrapper<CampusService>()
        .eq(CampusService::getStatus, 1)
        .orderByAsc(CampusService::getSort)
        .orderByDesc(CampusService::getCreatedAt)
    );
    List<CampusService> services = page.getRecords();
    Set<Long> serviceIds = services.stream()
      .map(CampusService::getId)
      .collect(Collectors.toSet());
    Map<Long, ServiceStats> statsMap = statsCache.getStats(serviceIds);

    return services.stream().map(service -> {
      ServiceStats stats = statsMap.get(service.getId());
      BigDecimal avgRating = stats == null ? BigDecimal.ZERO : stats.getAvgRating();
      Map<String, Object> item = new HashMap<>();
      item.put("id", service.getId());
      item.put("name", service.getName());
      item.put("category", service.getCategory());
      item.put("description", service.getDescription());
      item.put("basePrice", service.getBasePrice());
      item.put("coverImage", service.getCoverImage());
      item.put("orderCount", stats == null ? 0L : stats.getOrderCount());
      item.put("reviewCount", stats == null ? 0L : stats.getReviewCount());
      item.put("avgRating", avgRating.setScale(1, RoundingMode.HALF_UP));
      return item;
    }).toList();
  }

  private Map<String, Object> loadStatistics() {
    Map<Integer, Long> statusCountMap = orderMapper.selectMaps(new QueryWrapper<CampusServiceOrder>()
        .select("status", "COUNT(*) AS metric_count")
        .groupBy("status"))
      .stream()
      .collect(Collectors.toMap(
        row -> row.get("status") == null ? -1 : ((Number) row.get("status")).intValue(),
        row -> ((Number) row.get("metric_count")).longValue()
      ));
    long orderTotal = statusCountMap.values().stream().mapToLong(Long::longValue).sum();

    Map<String, Object> statistics = new HashMap<>();
    statistics.put("userCount", employeeMapper.selectCount(null));
    statistics.put("serviceCount", campusServiceMapper.selectCount(new LambdaQueryWrapper<CampusService>()
      .eq(CampusService::getStatus, 1)));
    statistics.put("orderTotal", orderTotal);
    statistics.put("pendingOrders", statusCountMap.getOrDefault(1, 0L));
    statistics.put("processingOrders", statusCountMap.getOrDefault(2, 0L));
    statistics.put("finishedOrders", statusCountMap.getOrDefault(3, 0L));
    return statistics;
  }

  private List<Map<String, Object>> loadNotices() {
    Page<Notice> page = noticeMapper.selectPage(
      new Page<>(1, HOME_LIMIT),
      new LambdaQueryWrapper<Notice>()
        .eq(Notice::getStatus, 1)
        .orderByDesc(Notice::getPublishTime, Notice::getCreatedAt)
    );
    return page.getRecords().stream().map(notice -> {
      Map<String, Object> item = new HashMap<>();
      item.put("id", notice.getId());
      item.put("title", notice.getTitle());
      item.put("type", notice.getType());
      item.put("priority", notice.getPriority());
      item.put("publishTime", notice.getPublishTime());
      return item;
    }).toList();
  }

  private List<Object> loadCategories() {
    return campusServiceMapper.selectObjs(new QueryWrapper<CampusService>()
      .select("category")
      .eq("status", 1)
      .groupBy("category")
      .orderByAsc("category"));
  }
}
