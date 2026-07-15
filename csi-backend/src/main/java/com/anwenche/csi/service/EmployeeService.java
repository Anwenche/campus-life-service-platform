package com.anwenche.csi.service;

import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.anwenche.csi.dto.request.LoginRequest;
import com.anwenche.csi.dto.request.RegisterRequest;
import com.anwenche.csi.dto.response.LoginResponse;
import com.anwenche.csi.entity.Employee;

public interface EmployeeService extends IService<Employee> {
    LoginResponse findByLogin(LoginRequest loginRequest);

    //演示事务配置
    void register(LoginRequest loginRequest);

    LoginResponse register(RegisterRequest registerRequest);

    Page<Employee> selectEmployeePage(Page<Employee> page, Wrapper<Employee> wrapper);
}
