package com.anwenche.csi.controller;

import com.anwenche.csi.dto.request.LoginRequest;
import com.anwenche.csi.dto.request.RegisterRequest;
import com.anwenche.csi.dto.response.LoginResponse;
import com.anwenche.csi.service.EmployeeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/auth")
@Tag(name = "认证管理", description = "认证相关接口")
public class AuthController {
    private final EmployeeService employeeService;

    @PostMapping("/login")
    @Operation(summary = "登录", description = "输入用户名密码登录")
    public ResponseEntity<?> login(@Valid @RequestBody LoginRequest loginRequest) {
        LoginResponse loginResponse = employeeService.findByLogin(loginRequest);
        return ResponseEntity.ok(loginResponse);
    }

    @PostMapping("/register")
    @Operation(summary = "注册", description = "注册普通学生账号并自动登录")
    public ResponseEntity<?> register(@Valid @RequestBody RegisterRequest registerRequest) {
        LoginResponse loginResponse = employeeService.register(registerRequest);
        return ResponseEntity.ok(loginResponse);
    }
}
