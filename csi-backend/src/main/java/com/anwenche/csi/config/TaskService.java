package com.anwenche.csi.config;

import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

@Service
@Slf4j
public class TaskService {
  /* 每两秒执行一次 */
  @Scheduled(cron = "0/2 * * * * ?")
  public void scheduledTasks() {
    log.info("根据cron表达式的定时执行规则，执行任务~");
  }
}
