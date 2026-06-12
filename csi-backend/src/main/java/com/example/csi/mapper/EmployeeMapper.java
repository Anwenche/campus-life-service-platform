package com.example.csi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.csi.dto.request.LoginRequest;
import com.example.csi.entity.Employee;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface EmployeeMapper extends BaseMapper<Employee> {
    @Select("select id,username,password from employee where username=#{username} and password=#{password}")
    Employee findByLogin(LoginRequest loginRequest);
}