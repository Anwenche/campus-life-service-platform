package com.anwenche.csi.mapper;

import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.toolkit.Constants;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.entity.Employee;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface EmployeeMapper extends BaseMapper<Employee> {
    @Select("select id,username,password,real_name,email,phone,avatar,department_id,position,status,created_at,updated_at " +
            "from employee where username=#{username}")
    Employee findByUsername(@Param("username") String username);

    @Select("SELECT e.*, d.name AS department_name FROM employee e left join department d " +
            "on e.department_id = d.id ${ew.customSqlSegment}")
    Page<Employee> selectEmployeePage(Page<Employee> page, @Param(Constants.WRAPPER) Wrapper<Employee> wrapper);
}
