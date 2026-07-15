package com.example.csi.controller;

import com.example.csi.dto.request.LoginRequest;
import com.example.csi.dto.response.LoginResponse;
import com.example.csi.service.AuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

/**
 * 认证控制器
 */
@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
@Tag(name = "认证接口", description = "用户登录相关接口")
public class AuthController {

  private final AuthService authService;

  @PostMapping("/login")
  @Operation(summary = "用户登录", description = "用户登录获取Token")
  public ResponseEntity<LoginResponse> login(@Valid @RequestBody LoginRequest request) {
    LoginResponse response = authService.login(request);
    return ResponseEntity.ok(response);
  }

  @PostMapping("/validate-token")
  @Operation(summary = "验证Token", description = "验证Token是否有效")
  public ResponseEntity<Boolean> validateToken(@RequestBody java.util.Map<String, String> request) {
    String token = request.get("token");
    boolean isValid = authService.validateToken(token);
    return ResponseEntity.ok(isValid);
  }
}
