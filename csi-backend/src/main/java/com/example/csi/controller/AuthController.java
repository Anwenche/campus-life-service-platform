package com.example.csi.controller;

import com.example.csi.dto.request.LoginRequest;
import com.example.csi.dto.response.LoginResponse;
import com.example.csi.service.EmployeeService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;

//告诉spring，当前类是个控制器类
@RestController
@RequiredArgsConstructor
public class AuthController {
    private final EmployeeService employeeService;

    //http://localhost:9000/hi?name=xxx
    @GetMapping("/hi")
    public String hi(String name){
        return  "hi," + name;
    }


    //http://localhost:9000/login1?username=admin&password=123456
    @GetMapping("/login1")
    public String login1(LoginRequest loginRequest){
        System.out.println("get:"+ loginRequest);
        LoginResponse loginResponse = employeeService.findByLogin(loginRequest);
        if(loginResponse ==null){
            return "登录失败";
        }else{
            return "登录成功："+ loginResponse;
        }
    }

    @PostMapping("/login")
    public String login(LoginRequest loginRequest){
        System.out.println("get:"+ loginRequest);
        LoginResponse loginResponse = employeeService.findByLogin(loginRequest);
        if(loginResponse ==null){
            return "登录失败";
        }else{
            return "登录成功："+ loginResponse;
        }
    }
}