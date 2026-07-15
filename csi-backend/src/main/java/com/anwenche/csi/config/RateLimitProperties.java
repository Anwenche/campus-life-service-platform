package com.anwenche.csi.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

@Data
@Configuration
@ConfigurationProperties(prefix = "app.rate-limit")
public class RateLimitProperties {
  private boolean enabled = true;
  private long windowSeconds = 60;
  private long homeDashboardLimit = 12000;
  private long campusServicesLimit = 6000;
}
