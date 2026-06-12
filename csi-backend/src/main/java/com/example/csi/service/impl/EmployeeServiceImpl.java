package com.example.csi.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.csi.dto.request.LoginRequest;
import com.example.csi.dto.response.LoginResponse;
import com.example.csi.entity.Employee;
import com.example.csi.mapper.EmployeeMapper;
import com.example.csi.service.EmployeeService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Transactional
//下面的所有方法都会进行事务的管理:提交
public class EmployeeServiceImpl extends ServiceImpl<EmployeeMapper, Employee> implements EmployeeService {

    private final EmployeeMapper employeeMapper;

    @Override
    @Transactional(readOnly = true)
    public LoginResponse findByLogin(LoginRequest loginRequest) {
        Employee employee = employeeMapper.findByLogin(loginRequest);
        if(employee == null){return null;}
        return LoginResponse.builder()
                .id(employee.getId())
                .token("xxxxxxxxxxxxxxxxxx")
                .username(employee.getUsername()).build();
    }

    //需要事务管理
    @Override
    public void register(LoginRequest loginRequest) {
        //employeeMapper.insert(null)
        //发邮件,点击激活链接
        //发短信,注册成功提示

        //事务一致性:保证上面3个业务都应该全部成功或者全部失败
    }
}