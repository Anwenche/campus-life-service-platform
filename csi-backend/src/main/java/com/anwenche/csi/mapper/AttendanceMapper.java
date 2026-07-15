package com.anwenche.csi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.anwenche.csi.entity.Attendance;
import org.apache.ibatis.annotations.Mapper;

/**
 * 签到Mapper接口，兼容历史 attendance 表。
 */
@Mapper
public interface AttendanceMapper extends BaseMapper<Attendance> {
}
