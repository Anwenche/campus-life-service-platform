package com.anwenche.csi.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.anwenche.csi.entity.Department;
import com.anwenche.csi.mapper.DepartmentMapper;
import com.anwenche.csi.service.DepartmentService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Transactional
public class DepartmentServiceImpl extends ServiceImpl<DepartmentMapper, Department> implements DepartmentService {
}
