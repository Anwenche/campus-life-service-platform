package com.anwenche.csi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.anwenche.csi.entity.Article;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface ArticleMapper extends BaseMapper<Article> {
}
