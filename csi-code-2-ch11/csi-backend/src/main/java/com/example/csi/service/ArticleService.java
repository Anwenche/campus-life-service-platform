package com.example.csi.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.csi.dto.request.ArticleCreateRequest;
import com.example.csi.dto.response.ArticleResponse;
import com.example.csi.entity.Article;

import java.util.List;

/**
 * 文章服务接口
 */
public interface ArticleService extends IService<Article> {

  /**
   * 分页查询文章
   */
  IPage<ArticleResponse> page(Page<Article> page, Long categoryId, String keyword);

  /**
   * 获取热门文章列表
   */
  List<ArticleResponse> getHotArticles(Integer limit);

  /**
   * 发布文章
   */
  ArticleResponse publish(Long id);

  /**
   * 增加浏览次数
   */
  void incrementViewCount(Long id);

  /**
   * 增加点赞次数
   */
  void incrementLikeCount(Long id);

  /**
   * 转换为响应对象
   */
  ArticleResponse convertToResponse(Article article);
}
