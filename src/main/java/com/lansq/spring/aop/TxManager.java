package com.lansq.spring.aop;

import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.springframework.stereotype.Component;

import java.util.Arrays;

@Component
@Aspect
public class TxManager {
  @Pointcut("execution(* com.lansq.spring.aop.I*Service.*(..))")
  public void serviceMethod() {
  }

  public void begin() {
    System.out.println("开启事务");
  }

  public void commit() {
    System.out.println("提交事务");
  }

  public void rollback(Throwable e) {
    System.out.println("回滚事务:" + e.getMessage());
    throw new RuntimeException(e);
  }

  public void close() {
    System.out.println("关闭资源");
  }

  @Around("serviceMethod()")
  public Object around(ProceedingJoinPoint joinPoint) {
    System.out.println("代理对象:" + joinPoint.getThis().getClass());
    System.out.println("调用方法:" + joinPoint.getSignature().getName());
    System.out.println("方法参数:" + Arrays.toString(joinPoint.getArgs()));
    System.out.println("目标对象:" + joinPoint.getTarget());

    Object result = null;
    String methodName = joinPoint.getSignature().getName();
    try {
      if (methodName.startsWith("get") || methodName.startsWith("find")) {
        result = joinPoint.proceed();
      } else {
        begin();
        result = joinPoint.proceed();
        commit();
      }
    } catch (Throwable e) {
      rollback(e);
    } finally {
      close();
    }
    return result;
  }
}
