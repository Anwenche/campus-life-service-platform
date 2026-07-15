package com.example.csi.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.csi.common.exception.BusinessException;
import com.example.csi.dto.request.ArticleCreateRequest;
import com.example.csi.dto.response.ArticleResponse;
import com.example.csi.entity.Article;
import com.example.csi.entity.ArticleCategory;
import com.example.csi.entity.Employee;
import com.example.csi.mapper.ArticleCategoryMapper;
import com.example.csi.mapper.ArticleMapper;
import com.example.csi.mapper.EmployeeMapper;
import com.example.csi.service.ArticleService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.List;
import java.util.stream.Collectors;

/**
 * 文章服务实现类
 */
@Slf4j
@Service
public class ArticleServiceImpl extends ServiceImpl<ArticleMapper, Article> implements ArticleService {

  private final ArticleCategoryMapper categoryMapper;
  private final EmployeeMapper employeeMapper;

  public ArticleServiceImpl(ArticleCategoryMapper categoryMapper, EmployeeMapper employeeMapper) {
    this.categoryMapper = categoryMapper;
    this.employeeMapper = employeeMapper;
  }

  @Override
  public IPage<ArticleResponse> page(Page<Article> page, Long categoryId, String keyword) {
    LambdaQueryWrapper<Article> queryWrapper = new LambdaQueryWrapper<>();
    if (categoryId != null) {
      queryWrapper.eq(Article::getCategoryId, categoryId);
    }
    if (StringUtils.hasText(keyword)) {
      queryWrapper.like(Article::getTitle, keyword)
              .or().like(Article::getSummary, keyword);
    }
    queryWrapper.eq(Article::getStatus, 1)
            .orderByDesc(Article::getCreatedAt);

    IPage<Article> articlePage = this.page(page, queryWrapper);
    return articlePage.convert(this::convertToResponse);
  }

  @Override
  public List<ArticleResponse> getHotArticles(Integer limit) {
    LambdaQueryWrapper<Article> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.eq(Article::getStatus, 1)
            .orderByDesc(Article::getViewCount, Article::getLikeCount)
            .last("LIMIT " + limit);

    List<Article> articles = this.list(queryWrapper);
    return articles.stream()
            .map(this::convertToResponse)
            .collect(Collectors.toList());
  }

  @Override
  public ArticleResponse publish(Long id) {
    Article article = this.getById(id);
    if (article == null) {
      throw BusinessException.of("文章不存在");
    }
    article.setStatus(1);
    this.updateById(article);
    return convertToResponse(article);
  }

  @Override
  public void incrementViewCount(Long id) {
    Article article = this.getById(id);
    if (article != null) {
      article.setViewCount(article.getViewCount() + 1);
      this.updateById(article);
    }
  }

  @Override
  public void incrementLikeCount(Long id) {
    Article article = this.getById(id);
    if (article != null) {
      article.setLikeCount(article.getLikeCount() + 1);
      this.updateById(article);
    }
  }

  @Override
  public ArticleResponse convertToResponse(Article article) {
    String authorName = null;
    if (article.getAuthorId() != null) {
      Employee employee = employeeMapper.selectById(article.getAuthorId());
      if (employee != null) {
        authorName = employee.getRealName();
      }
    }

    String categoryName = null;
    if (article.getCategoryId() != null) {
      ArticleCategory category = categoryMapper.selectById(article.getCategoryId());
      if (category != null) {
        categoryName = category.getName();
      }
    }

    String statusName = article.getStatus() == 1 ? "已发布" : "草稿";

    return ArticleResponse.builder()
            .id(article.getId())
            .title(article.getTitle())
            .content(article.getContent())
            .summary(article.getSummary())
            .coverImage(article.getCoverImage())
            .authorId(article.getAuthorId())
            .authorName(authorName)
            .categoryId(article.getCategoryId())
            .categoryName(categoryName)
            .viewCount(article.getViewCount())
            .likeCount(article.getLikeCount())
            .status(article.getStatus())
            .statusName(statusName)
            .createdAt(article.getCreatedAt())
            .updatedAt(article.getUpdatedAt())
            .build();
  }
}
