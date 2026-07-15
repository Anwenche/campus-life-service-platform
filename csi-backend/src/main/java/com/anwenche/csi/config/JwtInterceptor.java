package com.anwenche.csi.config;

import com.anwenche.csi.dto.response.LoginResponse;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.service.EmployeeService;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.util.JwtUtil;
import com.anwenche.csi.util.LoginUserHolder;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.servlet.HandlerInterceptor;

/**
 * JWT认证拦截器
 */
@Slf4j
@RequiredArgsConstructor
public class JwtInterceptor implements HandlerInterceptor {
  private final JwtUtil jwtUtil;
  private final EmployeeService employeeService;
  private final PermissionService permissionService;

  @Override
  public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
    String uri = request.getRequestURI();
    log.debug("JwtInterceptor uri: {}", uri);

    if ("OPTIONS".equals(request.getMethod())) {
      return true;
    }

    String token = request.getHeader("Authorization");
    String message;
    if (token != null && token.startsWith("Bearer ")) {
      token = token.substring(7);
      if (jwtUtil.validateToken(token)) {
        Long userId = jwtUtil.getUserIdFromToken(token);
        String username = jwtUtil.getUsernameFromToken(token);
        Employee employee = employeeService.getById(userId);
        if (employee == null || employee.getStatus() == null || employee.getStatus() != 1) {
          response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
          response.setContentType("application/json;charset=UTF-8");
          response.getWriter().write("{\"code\":401,\"message\":\"用户已被禁用，请联系管理员\"}");
          return false;
        }
        request.setAttribute("loginUserId", userId);
        request.setAttribute("loginUsername", username);
        PermissionService.AccessProfile accessProfile = permissionService.getAccessProfile(employee);
        LoginUserHolder.setLoginResponse(LoginResponse.builder()
          .id(userId)
          .userId(userId)
          .username(username)
          .realName(employee.getRealName())
          .email(employee.getEmail())
          .avatar(employee.getAvatar())
          .departmentId(employee.getDepartmentId())
          .position(employee.getPosition())
          .isAdmin(accessProfile.isAdmin())
          .roles(accessProfile.getRoles())
          .permissions(accessProfile.getPermissions())
          .build());
        return true;
      }
      message = "{\"code\":401,\"message\":\"请重新登录,token非法\"}";
    } else {
      message = "{\"code\":401,\"message\":\"请重新登录,token为空或格式不对\"}";
    }

    response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
    response.setContentType("application/json;charset=UTF-8");
    response.getWriter().write(message);
    return false;
  }

  @Override
  public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) {
    LoginUserHolder.remove();
  }
}
