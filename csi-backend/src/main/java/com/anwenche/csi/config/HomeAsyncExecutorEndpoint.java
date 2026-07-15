package com.anwenche.csi.config;

import lombok.RequiredArgsConstructor;
import org.springframework.boot.actuate.endpoint.annotation.Endpoint;
import org.springframework.boot.actuate.endpoint.annotation.ReadOperation;
import org.springframework.stereotype.Component;

import java.util.Map;

@Component
@Endpoint(id = "homeAsyncExecutor")
@RequiredArgsConstructor
public class HomeAsyncExecutorEndpoint {
  private final HomeAsyncExecutorMetrics metrics;

  @ReadOperation
  public Map<String, Object> metrics() {
    return metrics.snapshot();
  }
}
