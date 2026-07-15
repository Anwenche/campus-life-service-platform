package com.anwenche.csi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.anwenche.csi.entity.Comment;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface CommentMapper extends BaseMapper<Comment> {
}
