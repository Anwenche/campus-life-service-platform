package com.anwenche.csi.controller;

import com.anwenche.csi.service.HomeDashboardService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/home")
@Tag(name = "首页聚合", description = "首页性能聚合接口")
public class HomeController {
  private final HomeDashboardService homeDashboardService;

  @GetMapping("/dashboard")
  @Operation(summary = "首页聚合数据", description = "一次返回热门服务、统计数据、通知公告和服务分类")
  public ResponseEntity<?> dashboard() {
    return ResponseEntity.ok(homeDashboardService.dashboard());
  }
}
