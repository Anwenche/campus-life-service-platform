package com.example.csi.service;

import com.example.csi.dto.request.LoginRequest;
import com.example.csi.dto.response.LoginResponse;

/**
 * 认证服务接口
 */
public interface AuthService {

  /**
   * 用户登录
   */
  LoginResponse login(LoginRequest request);

  /**
   * 验证Token
   */
  boolean validateToken(String token);

  /**
   * 从Token获取用户ID
   */
  Long getUserIdFromToken(String token);
}