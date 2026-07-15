package com.example.csi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.csi.entity.Attendance;
import org.apache.ibatis.annotations.Mapper;

/**
 * 考勤Mapper接口
 */
@Mapper
public interface AttendanceMapper extends BaseMapper<Attendance> {
}