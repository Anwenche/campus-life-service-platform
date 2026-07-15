package com.example.csi.service;

import com.example.csi.dto.request.LoginRequest;
import com.example.csi.dto.response.LoginResponse;
import jakarta.annotation.Resource;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
public class AuthServiceTest {
  @Resource
  private AuthService authService;

  @Test
  public void testLogin() {
    LoginRequest request = new LoginRequest();
    request.setUsername("admin");
    request.setPassword("admin123");

    LoginResponse response = authService.login(request);
    System.out.println("Login response: " + response);
    assertNotNull(response);
    assertNotNull(response.getToken());
    assertNotNull(response.getUsername());
  }

  @Test
  public void testValidateToken() {
    // 先登录获取token
    LoginRequest request = new LoginRequest();
    request.setUsername("admin");
    request.setPassword("admin123");

    LoginResponse response = authService.login(request);
    String token = response.getToken();

    // 验证token
    boolean isValid = authService.validateToken(token);
    System.out.println("Token valid: " + isValid);
    assertTrue(isValid);
  }

  @Test
  public void testGetUserIdFromToken() {
    // 先登录获取token
    LoginRequest request = new LoginRequest();
    request.setUsername("admin");
    request.setPassword("admin123");

    LoginResponse response = authService.login(request);
    String token = response.getToken();

    // 获取用户ID
    Long userId = authService.getUserIdFromToken(token);
    System.out.println("User ID from token: " + userId);
    assertNotNull(userId);
  }
}
