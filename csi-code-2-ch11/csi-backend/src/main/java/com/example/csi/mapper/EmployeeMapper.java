package com.example.csi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.csi.entity.Employee;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

/**
 * 员工Mapper接口
 */
@Mapper
public interface EmployeeMapper extends BaseMapper<Employee> {

  /**
   * 根据用户名查询员工
   */
  @Select("SELECT * FROM employee WHERE username = #{username}")
  Employee selectByUsername(String username);
}