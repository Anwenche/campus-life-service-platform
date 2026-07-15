package com.anwenche.csi.config;

import org.redisson.Redisson;
import org.redisson.api.RedissonClient;
import org.redisson.config.Config;
import org.redisson.config.SingleServerConfig;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.util.StringUtils;

@Configuration
public class RedissonConfig {

  @Bean(destroyMethod = "shutdown")
  public RedissonClient redissonClient(
    @Value("${spring.data.redis.host:localhost}") String host,
    @Value("${spring.data.redis.port:6379}") int port,
    @Value("${spring.data.redis.password:}") String password
  ) {
    Config config = new Config();
    config.setLazyInitialization(true);
    SingleServerConfig serverConfig = config.useSingleServer()
      .setAddress("redis://" + host + ":" + port)
      .setConnectionMinimumIdleSize(1)
      .setConnectionPoolSize(8)
      .setTimeout(2000)
      .setRetryAttempts(1)
      .setRetryInterval(300);
    if (StringUtils.hasText(password)) {
      serverConfig.setPassword(password);
    }
    return Redisson.create(config);
  }
}
