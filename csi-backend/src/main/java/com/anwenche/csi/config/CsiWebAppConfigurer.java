package com.anwenche.csi.config;

import com.anwenche.csi.service.EmployeeService;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.util.JwtUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
@RequiredArgsConstructor
public class CsiWebAppConfigurer implements WebMvcConfigurer {
  private final JwtUtil jwtUtil;
  private final EmployeeService employeeService;
  private final PermissionService permissionService;

  @Override
  public void addInterceptors(InterceptorRegistry registry) {
    registry.addInterceptor(new JwtInterceptor(jwtUtil, employeeService, permissionService))
      .addPathPatterns("/api/**")
      .excludePathPatterns("/api/auth/**", "/api/home/**");
  }
}
