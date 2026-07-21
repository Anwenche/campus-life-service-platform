package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.entity.CampusService;
import com.anwenche.csi.mapper.CampusServiceMapper;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.service.cache.CampusServiceStatsCache;
import com.anwenche.csi.service.cache.HomeCacheInvalidationService;
import com.anwenche.csi.service.cache.RedisCacheService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.ResponseEntity;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class CampusServiceControllerTest {

  @Mock private CampusServiceMapper campusServiceMapper;
  @Mock private PermissionService permissionService;
  @Mock private CampusServiceStatsCache statsCache;
  @Mock private RedisCacheService redisCacheService;
  @Mock private HomeCacheInvalidationService homeCacheInvalidationService;

  private CampusServiceController controller;

  @BeforeEach
  void setUp() {
    controller = new CampusServiceController(
      campusServiceMapper,
      permissionService,
      statsCache,
      redisCacheService,
      homeCacheInvalidationService
    );
  }

  @Test
  void pageReturnsEnrichedPaginationData() {
    CampusService service = service(1L, "校园快递代取", "快递服务");
    when(campusServiceMapper.selectPage(any(Page.class), any())).thenAnswer(invocation -> {
      Page<CampusService> page = invocation.getArgument(0);
      page.setRecords(List.of(service));
      page.setTotal(1L);
      return page;
    });
    when(statsCache.getStats(any())).thenReturn(Map.of(
      1L, new CampusServiceStatsCache.ServiceStats(12L, 4L, new BigDecimal("4.75"))
    ));

    ResponseEntity<?> response = controller.page(1, 10, "快递", "快递服务", 1);

    assertEquals(200, response.getStatusCode().value());
    assertInstanceOf(Map.class, response.getBody());
    Map<?, ?> body = (Map<?, ?>) response.getBody();
    assertEquals(1L, body.get("total"));
    assertEquals(1L, body.get("pageNum"));
    assertEquals(10L, body.get("pageSize"));

    List<?> records = (List<?>) body.get("records");
    assertEquals(1, records.size());
    Map<?, ?> record = (Map<?, ?>) records.get(0);
    assertEquals("校园快递代取", record.get("name"));
    assertEquals(12L, record.get("orderCount"));
    assertEquals(new BigDecimal("4.8"), record.get("avgRating"));
    verify(campusServiceMapper).selectPage(any(Page.class), any());
  }

  @Test
  void getReturnsServiceDetailsWhenServiceExists() {
    CampusService service = service(2L, "宿舍报修", "维修服务");
    when(campusServiceMapper.selectById(2L)).thenReturn(service);
    when(statsCache.getStats(any())).thenReturn(Map.of());

    ResponseEntity<?> response = controller.get(2L);

    assertEquals(200, response.getStatusCode().value());
    Map<?, ?> body = (Map<?, ?>) response.getBody();
    assertEquals(2L, body.get("id"));
    assertEquals("宿舍报修", body.get("name"));
    assertEquals(0L, body.get("orderCount"));
  }

  @Test
  void getThrowsBusinessExceptionWhenServiceDoesNotExist() {
    when(campusServiceMapper.selectById(404L)).thenReturn(null);

    assertThrows(BusinessException.class, () -> controller.get(404L));
    verifyNoInteractions(statsCache);
  }

  private CampusService service(Long id, String name, String category) {
    CampusService service = new CampusService();
    service.setId(id);
    service.setName(name);
    service.setCategory(category);
    service.setDescription("测试服务描述");
    service.setBasePrice(new BigDecimal("10.00"));
    service.setStatus(1);
    service.setSort(0);
    return service;
  }
}
