package com.anwenche.csi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.anwenche.csi.entity.SysPermission;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface SysPermissionMapper extends BaseMapper<SysPermission> {
  @Select("""
    SELECT DISTINCT p.*
    FROM sys_permission p
    INNER JOIN role_permission rp ON rp.permission_id = p.id
    INNER JOIN employee_role er ON er.role_id = rp.role_id
    INNER JOIN sys_role r ON r.id = er.role_id
    WHERE er.employee_id = #{employeeId}
      AND p.status = 1
      AND r.status = 1
    ORDER BY p.module ASC, p.sort ASC, p.id ASC
    """)
  List<SysPermission> selectPermissionsByEmployeeId(Long employeeId);
}
