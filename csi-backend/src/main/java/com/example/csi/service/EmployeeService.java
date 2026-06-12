package com.example.csi.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.csi.dto.request.LoginRequest;
import com.example.csi.dto.response.LoginResponse;
import com.example.csi.entity.Employee;

public interface EmployeeService extends IService<Employee> {
    LoginResponse findByLogin(LoginRequest loginRequest);

    //演示事务配置
    void register(LoginRequest loginRequest);
}