package com.lansq.boot.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.lansq.boot.entity.Dept;
import com.lansq.boot.mapper.DeptMapper;
import com.lansq.boot.service.DeptService;
import org.springframework.stereotype.Service;

@Service
public class DeptServiceImpl extends ServiceImpl<DeptMapper, Dept> implements DeptService {
}
