package com.anwenche.csi.config;

import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

@Slf4j
@Aspect
@Component
public class ApiPerformanceLoggingAspect {
  private static final long SLOW_API_THRESHOLD_MS = 100;

  @Around("within(com.anwenche.csi.controller..*)")
  public Object logApiCost(ProceedingJoinPoint joinPoint) throws Throwable {
    long start = System.currentTimeMillis();
    try {
      return joinPoint.proceed();
    } finally {
      long cost = System.currentTimeMillis() - start;
      ServletRequestAttributes attributes = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
      if (attributes != null) {
        HttpServletRequest request = attributes.getRequest();
        logCost(request.getMethod(), request.getRequestURI(), cost);
      } else {
        logCost(joinPoint.getSignature().toShortString(), "", cost);
      }
    }
  }

  private void logCost(String method, String uri, long cost) {
    if (cost >= SLOW_API_THRESHOLD_MS) {
      log.info("{} {} cost {}ms", method, uri, cost);
      return;
    }
    log.debug("{} {} cost {}ms", method, uri, cost);
  }
}
