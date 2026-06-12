package com.lansq.mybatis;

import org.apache.ibatis.annotations.One;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Result;
import org.apache.ibatis.annotations.Results;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface EmpMapper {
  List<Emp> getEmps();

  @Select("""
      select e.id, e.name, e.salary, e.dept_id, d.name dname
      from emp e
      left join dept d on e.dept_id = d.id
      """)
  @Results({
      @Result(property = "id", column = "id"),
      @Result(property = "name", column = "name"),
      @Result(property = "salary", column = "salary"),
      @Result(property = "deptId", column = "dept_id"),
      @Result(property = "dept.id", column = "dept_id"),
      @Result(property = "dept.name", column = "dname")
  })
  List<Emp> getEmps2();

  List<Emp> getEmps3();

  @Select("select id, name, salary, dept_id from emp")
  @Results({
      @Result(property = "id", column = "id"),
      @Result(property = "name", column = "name"),
      @Result(property = "salary", column = "salary"),
      @Result(property = "deptId", column = "dept_id"),
      @Result(property = "dept", column = "dept_id", javaType = Dept.class,
          one = @One(select = "com.lansq.mybatis.DeptMapper.findById"))
  })
  List<Emp> getEmps4();

  List<Emp> queryByMinSalary(EmpQuery empQuery);

  List<Emp> queryBySalaryRange(EmpQuery empQuery);

  List<Emp> queryByDept(EmpQuery empQuery);

  List<Emp> queryByWhere(EmpQuery empQuery);

  int updateSelective(Emp emp);

  int deleteByIds(@Param("ids") List<Long> ids);

  int insertBatch(@Param("emps") List<Emp> emps);
}
