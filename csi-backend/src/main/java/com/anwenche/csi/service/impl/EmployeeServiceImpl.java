package com.anwenche.csi.service.impl;

import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.dto.request.LoginRequest;
import com.anwenche.csi.dto.request.RegisterRequest;
import com.anwenche.csi.dto.response.LoginResponse;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.service.EmployeeService;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.util.JwtUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Objects;

@Service
@RequiredArgsConstructor
@Transactional
//下面的所有方法都会进行事务的管理:提交
public class EmployeeServiceImpl extends ServiceImpl<EmployeeMapper, Employee> implements EmployeeService {

    private final EmployeeMapper employeeMapper;
    private final JwtUtil jwtUtil;
    private final PermissionService permissionService;
    private final PasswordEncoder passwordEncoder;

    @Override
    public LoginResponse findByLogin(LoginRequest loginRequest) {
        Employee employee = employeeMapper.findByUsername(loginRequest.getUsername().trim());
        if(employee == null || !passwordMatches(loginRequest.getPassword(), employee)){
            throw new BusinessException(HttpStatus.UNAUTHORIZED.value(), "用户名或密码错误");
        }
        if (employee.getStatus() != null && employee.getStatus() != 1) {
            throw new BusinessException(HttpStatus.UNAUTHORIZED.value(), "用户已被禁用");
        }
        String token = jwtUtil.generateToken(employee.getId(), employee.getUsername());
        PermissionService.AccessProfile accessProfile = permissionService.getAccessProfile(employee);
        return LoginResponse.builder()
                .id(employee.getId())
                .userId(employee.getId())
                .token(token)
                .username(employee.getUsername())
                .realName(employee.getRealName())
                .email(employee.getEmail())
                .phone(employee.getPhone())
                .avatar(employee.getAvatar())
                .departmentId(employee.getDepartmentId())
                .position(employee.getPosition())
                .isAdmin(accessProfile.isAdmin())
                .roles(accessProfile.getRoles())
                .permissions(accessProfile.getPermissions())
                .build();
    }

    //需要事务管理
    @Override
    public void register(LoginRequest loginRequest) {
        //employeeMapper.insert(null)
        //发邮件,点击激活链接
        //发短信,注册成功提示

        //事务一致性:保证上面3个业务都应该全部成功或者全部失败
    }

    @Override
    public LoginResponse register(RegisterRequest registerRequest) {
        String username = registerRequest.getUsername().trim();
        Long exists = employeeMapper.selectCount(new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<Employee>()
                .eq(Employee::getUsername, username));
        if (exists != null && exists > 0) {
            throw new BusinessException(HttpStatus.CONFLICT.value(), "用户名已存在");
        }

        Employee employee = new Employee();
        employee.setUsername(username);
        employee.setPassword(passwordEncoder.encode(registerRequest.getPassword()));
        employee.setRealName(registerRequest.getRealName().trim());
        employee.setEmail(blankToNull(registerRequest.getEmail()));
        employee.setPhone(blankToNull(registerRequest.getPhone()));
        employee.setAvatar("https://api.dicebear.com/7.x/avataaars/svg?seed=" + username);
        employee.setPosition("普通学生");
        employee.setStatus(1);
        employeeMapper.insert(employee);
        permissionService.ensureDefaultRole(employee.getId());

        return findByLogin(new LoginRequest(employee.getUsername(), registerRequest.getPassword()));
    }

    private String blankToNull(String value) {
        if (Objects.isNull(value) || value.isBlank()) {
            return null;
        }
        return value.trim();
    }

    private boolean passwordMatches(String rawPassword, Employee employee) {
        String storedPassword = employee.getPassword();
        if (!hasText(storedPassword)) {
            return false;
        }
        if (isBcryptHash(storedPassword)) {
            return passwordEncoder.matches(rawPassword, storedPassword);
        }
        boolean legacyPasswordMatches = Objects.equals(rawPassword, storedPassword);
        if (legacyPasswordMatches) {
            employee.setPassword(passwordEncoder.encode(rawPassword));
            employeeMapper.updateById(employee);
        }
        return legacyPasswordMatches;
    }

    private boolean isBcryptHash(String password) {
        return password.startsWith("$2a$")
                || password.startsWith("$2b$")
                || password.startsWith("$2y$");
    }

    private boolean hasText(String value) {
        return value != null && !value.isBlank();
    }

    @Override
    @Transactional(readOnly = true)
    public Page<Employee> selectEmployeePage(Page<Employee> page, Wrapper<Employee> wrapper) {
        return employeeMapper.selectEmployeePage(page, wrapper);
    }
}
