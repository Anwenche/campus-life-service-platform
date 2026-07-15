package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.entity.Article;
import com.anwenche.csi.entity.ArticleCategory;
import com.anwenche.csi.entity.Employee;
import com.anwenche.csi.mapper.ArticleCategoryMapper;
import com.anwenche.csi.mapper.ArticleMapper;
import com.anwenche.csi.mapper.EmployeeMapper;
import com.anwenche.csi.util.PageUtils;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/articles")
@Tag(name = "文章管理", description = "社区文章管理相关接口")
public class ArticleController {
  private final ArticleMapper articleMapper;
  private final ArticleCategoryMapper categoryMapper;
  private final EmployeeMapper employeeMapper;

  @GetMapping
  @Operation(summary = "分页查询文章", description = "分页查询文章列表")
  public ResponseEntity<?> page(
    @RequestParam(defaultValue = "1") Integer pageNum,
    @RequestParam(defaultValue = "10") Integer pageSize,
    @RequestParam(required = false) Long categoryId,
    @RequestParam(required = false) String keyword
  ) {
    LambdaQueryWrapper<Article> wrapper = new LambdaQueryWrapper<>();
    if (categoryId != null) {
      wrapper.eq(Article::getCategoryId, categoryId);
    }
    if (StringUtils.hasText(keyword)) {
      wrapper.and(item -> item.like(Article::getTitle, keyword).or().like(Article::getSummary, keyword));
    }
    wrapper.orderByDesc(Article::getCreatedAt, Article::getId);

    Page<Article> page = articleMapper.selectPage(PageUtils.page(pageNum, pageSize), wrapper);
    Map<String, Object> response = new HashMap<>();
    response.put("records", toResponseList(page.getRecords()));
    response.put("total", page.getTotal());
    response.put("pageNum", page.getCurrent());
    response.put("pageSize", page.getSize());
    return ResponseEntity.ok(response);
  }

  @GetMapping("/hot")
  @Operation(summary = "获取热门文章", description = "获取热门文章列表")
  public ResponseEntity<?> hot(@RequestParam(defaultValue = "5") Integer limit) {
    LambdaQueryWrapper<Article> wrapper = new LambdaQueryWrapper<>();
    wrapper.eq(Article::getStatus, 1)
      .orderByDesc(Article::getViewCount, Article::getLikeCount);
    Page<Article> page = articleMapper.selectPage(
      new Page<>(1, PageUtils.limit(limit, 5, PageUtils.MAX_HOME_LIMIT)),
      wrapper
    );
    return ResponseEntity.ok(toResponseList(page.getRecords()));
  }

  @GetMapping("/categories")
  @Operation(summary = "文章分类", description = "获取文章分类列表")
  public ResponseEntity<?> categories() {
    LambdaQueryWrapper<ArticleCategory> wrapper = new LambdaQueryWrapper<>();
    wrapper.orderByAsc(ArticleCategory::getSort, ArticleCategory::getId);
    return ResponseEntity.ok(categoryMapper.selectList(wrapper));
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取文章详情", description = "根据ID获取文章详情")
  public ResponseEntity<?> get(@PathVariable Long id) {
    Article article = articleMapper.selectById(id);
    if (article == null) {
      return ResponseEntity.notFound().build();
    }
    article.setViewCount((article.getViewCount() == null ? 0 : article.getViewCount()) + 1);
    articleMapper.updateById(article);
    return ResponseEntity.ok(toResponse(article));
  }

  @PostMapping
  @Operation(summary = "创建文章", description = "创建社区文章")
  public ResponseEntity<?> create(@RequestBody Article article) {
    if (!StringUtils.hasText(article.getSummary()) && StringUtils.hasText(article.getContent())) {
      article.setSummary(article.getContent().length() > 120 ? article.getContent().substring(0, 120) + "..." : article.getContent());
    }
    if (article.getStatus() == null) {
      article.setStatus(0);
    }
    articleMapper.insert(article);
    return ResponseEntity.ok(toResponse(article));
  }

  @PutMapping("/{id}")
  @Operation(summary = "更新文章", description = "更新文章内容")
  public ResponseEntity<?> update(@PathVariable Long id, @RequestBody Article article) {
    article.setId(id);
    articleMapper.updateById(article);
    return ResponseEntity.ok(toResponse(articleMapper.selectById(id)));
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除文章", description = "删除文章")
  public ResponseEntity<?> delete(@PathVariable Long id) {
    articleMapper.deleteById(id);
    return ResponseEntity.ok("删除成功");
  }

  @PostMapping("/{id}/publish")
  @Operation(summary = "发布文章", description = "发布文章")
  public ResponseEntity<?> publish(@PathVariable Long id) {
    Article article = articleMapper.selectById(id);
    if (article == null) {
      return ResponseEntity.notFound().build();
    }
    article.setStatus(1);
    articleMapper.updateById(article);
    return ResponseEntity.ok(toResponse(article));
  }

  @PostMapping("/{id}/like")
  @Operation(summary = "点赞文章", description = "给文章点赞")
  public ResponseEntity<?> like(@PathVariable Long id) {
    Article article = articleMapper.selectById(id);
    if (article == null) {
      return ResponseEntity.notFound().build();
    }
    article.setLikeCount((article.getLikeCount() == null ? 0 : article.getLikeCount()) + 1);
    articleMapper.updateById(article);
    return ResponseEntity.ok("点赞成功");
  }

  private Map<String, Object> toResponse(Article article) {
    return toResponseList(List.of(article)).get(0);
  }

  private List<Map<String, Object>> toResponseList(List<Article> articles) {
    if (articles == null || articles.isEmpty()) {
      return List.of();
    }

    Set<Long> authorIds = articles.stream()
      .map(Article::getAuthorId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, Employee> authorMap = authorIds.isEmpty()
      ? Map.of()
      : employeeMapper.selectBatchIds(authorIds).stream()
      .collect(Collectors.toMap(Employee::getId, Function.identity()));

    Set<Long> categoryIds = articles.stream()
      .map(Article::getCategoryId)
      .filter(id -> id != null)
      .collect(Collectors.toSet());
    Map<Long, ArticleCategory> categoryMap = categoryIds.isEmpty()
      ? Map.of()
      : categoryMapper.selectBatchIds(categoryIds).stream()
      .collect(Collectors.toMap(ArticleCategory::getId, Function.identity()));

    return articles.stream().map(article -> {
    Map<String, Object> map = new HashMap<>();
    map.put("id", article.getId());
    map.put("title", article.getTitle());
    map.put("content", article.getContent());
    map.put("summary", article.getSummary());
    map.put("coverImage", article.getCoverImage());
    map.put("authorId", article.getAuthorId());
    map.put("categoryId", article.getCategoryId());
    map.put("viewCount", article.getViewCount());
    map.put("likeCount", article.getLikeCount());
    map.put("status", article.getStatus());
    map.put("statusName", article.getStatus() != null && article.getStatus() == 1 ? "已发布" : "草稿");
    map.put("createdAt", article.getCreatedAt());
    map.put("updatedAt", article.getUpdatedAt());

      Employee author = authorMap.get(article.getAuthorId());
      ArticleCategory category = categoryMap.get(article.getCategoryId());
      map.put("authorName", author == null ? "-" : author.getRealName());
      map.put("authorAvatar", author == null ? null : author.getAvatar());
      map.put("categoryName", category == null ? "未分类" : category.getName());
      return map;
    }).toList();
  }
}
