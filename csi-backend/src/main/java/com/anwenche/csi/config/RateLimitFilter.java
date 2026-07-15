package com.anwenche.csi.config;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.nio.charset.StandardCharsets;

@Component
@RequiredArgsConstructor
public class RateLimitFilter extends OncePerRequestFilter {
  private final RateLimitService rateLimitService;
  private final RateLimitProperties properties;

  @Override
  protected void doFilterInternal(
    HttpServletRequest request,
    HttpServletResponse response,
    FilterChain filterChain
  ) throws ServletException, IOException {
    String path = request.getRequestURI();
    if (isLimited(path) && !rateLimitService.allow(ruleName(path), limit(path))) {
      response.setStatus(429);
      response.setCharacterEncoding(StandardCharsets.UTF_8.name());
      response.setContentType(MediaType.APPLICATION_JSON_VALUE);
      response.getWriter().write("{\"message\":\"请求过于频繁，请稍后再试\"}");
      return;
    }
    filterChain.doFilter(request, response);
  }

  private boolean isLimited(String path) {
    return "/api/home/dashboard".equals(path) || "/api/campus-services".equals(path);
  }

  private String ruleName(String path) {
    return "/api/home/dashboard".equals(path) ? "home-dashboard" : "campus-services";
  }

  private long limit(String path) {
    return "/api/home/dashboard".equals(path)
      ? properties.getHomeDashboardLimit()
      : properties.getCampusServicesLimit();
  }
}
