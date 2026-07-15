package com.anwenche.csi.util;

import com.anwenche.csi.dto.response.LoginResponse;

/**
 * 基于ThreadLocal方案存放登录用户信息的容器
 */
public class LoginUserHolder {
  private static final ThreadLocal<LoginResponse> THREAD_LOCAL = new ThreadLocal<>();

  private LoginUserHolder() {
  }

  public static LoginResponse getLoginResponse() {
    return THREAD_LOCAL.get();
  }

  public static void setLoginResponse(LoginResponse loginResponse) {
    THREAD_LOCAL.set(loginResponse);
  }

  public static Long getLoginResponseId() {
    LoginResponse loginResponse = THREAD_LOCAL.get();
    if (loginResponse != null) {
      return loginResponse.getId();
    }
    return -1L;
  }

  public static String getLoginUsername() {
    LoginResponse loginResponse = THREAD_LOCAL.get();
    if (loginResponse != null) {
      return loginResponse.getUsername();
    }
    return "guest";
  }

  public static void remove() {
    THREAD_LOCAL.remove();
  }
}
