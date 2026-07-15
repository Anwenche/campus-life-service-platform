package com.anwenche.csi.config;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;

@Slf4j
@Service
@RequiredArgsConstructor
public class RateLimitService {
  private static final String KEY_PREFIX = "campus:rate-limit:";

  private final RedisTemplate<String, Object> redisTemplate;
  private final RateLimitProperties properties;
  private final Map<String, LocalWindow> localWindows = new ConcurrentHashMap<>();

  public boolean allow(String ruleName, long limit) {
    if (!properties.isEnabled() || limit <= 0) {
      return true;
    }
    long windowSeconds = Math.max(1, properties.getWindowSeconds());
    long windowId = Instant.now().getEpochSecond() / windowSeconds;
    String key = KEY_PREFIX + ruleName + ":" + windowId;
    try {
      Long count = redisTemplate.opsForValue().increment(key);
      if (count != null && count == 1) {
        redisTemplate.expire(key, windowSeconds + 1, TimeUnit.SECONDS);
      }
      return count == null || count <= limit;
    } catch (Exception e) {
      log.warn("Redis rate limit failed, use local fallback. rule={}, reason={}", ruleName, e.getMessage());
      return allowLocal(ruleName, limit, windowId);
    }
  }

  private boolean allowLocal(String ruleName, long limit, long windowId) {
    LocalWindow window = localWindows.compute(ruleName, (key, oldWindow) -> {
      if (oldWindow == null || oldWindow.windowId != windowId) {
        return new LocalWindow(windowId, 1);
      }
      oldWindow.count++;
      return oldWindow;
    });
    return window == null || window.count <= limit;
  }

  private static class LocalWindow {
    private final long windowId;
    private long count;

    private LocalWindow(long windowId, long count) {
      this.windowId = windowId;
      this.count = count;
    }
  }
}
