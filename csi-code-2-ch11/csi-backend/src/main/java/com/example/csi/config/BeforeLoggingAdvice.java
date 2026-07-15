package com.example.csi.config;

import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.springframework.stereotype.Component;

import java.util.Arrays;

@Component
@Aspect
@Slf4j
public class BeforeLoggingAdvice {


    @Before("execution(* com.example.csi.controller.*.*(..))")
    public void beforeMethod(JoinPoint joinpoint){
//        log.debug(joinpoint.getTarget()+" 类开始执行");
//        log.debug(joinpoint.getSignature().getName()+"方法开始执行");
//        log.debug("请求参数:"+ Arrays.toString(joinpoint.getArgs()));
        System.out.println(joinpoint.getTarget().getClass().getSimpleName()+" 类开始执行");
        System.out.println(joinpoint.getSignature().getName()+"方法开始执行");
        System.out.println("请求参数:"+ Arrays.toString(joinpoint.getArgs()));
    }
}