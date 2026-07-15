package com.anwenche.csi.config;

import com.anwenche.csi.dto.request.LoginRequest;
import com.anwenche.csi.dto.request.RegisterRequest;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.stream.Collectors;

@Component
@Aspect
@Slf4j
public class BeforeLoggingAdvice {

  @Before("execution(* com.anwenche.csi.controller.*.*(..))")
  public void beforeMethod(JoinPoint joinpoint) {
    log.debug("{} 类开始执行", joinpoint.getTarget().getClass().getSimpleName());
    log.debug("{}方法开始执行", joinpoint.getSignature().getName());
    log.debug("请求参数:{}", sanitizeArgs(joinpoint.getArgs()));
  }

  private String sanitizeArgs(Object[] args) {
    return Arrays.stream(args)
        .map(this::sanitizeArg)
        .collect(Collectors.joining(", ", "[", "]"));
  }

  private String sanitizeArg(Object arg) {
    if (arg instanceof LoginRequest loginRequest) {
      return "LoginRequest(username=" + loginRequest.getUsername() + ", password=******)";
    }
    if (arg instanceof RegisterRequest registerRequest) {
      return "RegisterRequest(username=" + registerRequest.getUsername()
          + ", password=******, realName=" + registerRequest.getRealName() + ")";
    }
    return String.valueOf(arg)
        .replaceAll("password=[^,)]+", "password=******")
        .replaceAll("(\"password\"\\s*:\\s*\")[^\"]+(\")", "$1******$2");
  }
}
