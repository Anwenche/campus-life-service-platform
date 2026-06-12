package com.lansq.spring.aop;

import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.EnableAspectJAutoProxy;

@Configuration
@ComponentScan("com.lansq.spring.aop")
@EnableAspectJAutoProxy
public class SpringConfig {
}
