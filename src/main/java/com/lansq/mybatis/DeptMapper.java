package com.lansq.mybatis;

import org.apache.ibatis.annotations.Select;

public interface DeptMapper {
  @Select("select id, name from dept where id = #{id}")
  Dept findById(Long id);
}
