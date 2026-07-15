package com.anwenche.csi.config;

import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.scheduling.concurrent.ThreadPoolTaskExecutor;
import org.springframework.stereotype.Component;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ThreadPoolExecutor;

@Component
@RequiredArgsConstructor
public class HomeAsyncExecutorMetrics {
  @Qualifier("homeAsyncExecutor")
  private final ThreadPoolTaskExecutor executor;

  public Map<String, Object> snapshot() {
    ThreadPoolExecutor threadPoolExecutor = executor.getThreadPoolExecutor();
    Map<String, Object> metrics = new LinkedHashMap<>();
    metrics.put("corePoolSize", executor.getCorePoolSize());
    metrics.put("maxPoolSize", executor.getMaxPoolSize());
    if (threadPoolExecutor == null) {
      metrics.put("poolSize", 0);
      metrics.put("activeCount", 0);
      metrics.put("queueSize", 0);
      metrics.put("completedTaskCount", 0L);
      return metrics;
    }
    metrics.put("poolSize", threadPoolExecutor.getPoolSize());
    metrics.put("activeCount", threadPoolExecutor.getActiveCount());
    metrics.put("queueSize", threadPoolExecutor.getQueue().size());
    metrics.put("completedTaskCount", threadPoolExecutor.getCompletedTaskCount());
    metrics.put("largestPoolSize", threadPoolExecutor.getLargestPoolSize());
    return metrics;
  }
}
