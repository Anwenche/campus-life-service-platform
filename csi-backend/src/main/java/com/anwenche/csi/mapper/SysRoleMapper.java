package com.anwenche.csi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.anwenche.csi.entity.SysRole;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface SysRoleMapper extends BaseMapper<SysRole> {
  @Select("""
    SELECT r.*
    FROM sys_role r
    INNER JOIN employee_role er ON er.role_id = r.id
    WHERE er.employee_id = #{employeeId}
      AND r.status = 1
    ORDER BY r.sort ASC, r.id ASC
    """)
  List<SysRole> selectRolesByEmployeeId(Long employeeId);
}
