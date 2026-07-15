package com.example.csi.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.csi.dto.request.ArticleCreateRequest;
import com.example.csi.dto.response.ArticleResponse;
import com.example.csi.entity.Article;
import com.example.csi.service.ArticleService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 文章控制器
 */
@RestController
@RequestMapping("/api/articles")
@RequiredArgsConstructor
@Tag(name = "文章管理", description = "社区文章管理相关接口")
public class ArticleController {

  private final ArticleService articleService;

  @GetMapping
  @Operation(summary = "分页查询文章", description = "分页查询文章列表")
  public ResponseEntity<Map<String, Object>> page(
          @RequestParam(defaultValue = "1") Integer pageNum,
          @RequestParam(defaultValue = "10") Integer pageSize,
          @RequestParam(required = false) Long categoryId,
          @RequestParam(required = false) String keyword) {

    Page<Article> page = new Page<>(pageNum, pageSize);
    IPage<ArticleResponse> result = articleService.page(page, categoryId, keyword);

    Map<String, Object> response = new HashMap<>();
    response.put("records", result.getRecords());
    response.put("total", result.getTotal());
    response.put("pageNum", result.getCurrent());
    response.put("pageSize", result.getSize());

    return ResponseEntity.ok(response);
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取文章详情", description = "根据ID获取文章详情")
  public ResponseEntity<ArticleResponse> getById(@PathVariable Long id) {
    articleService.incrementViewCount(id);
    Article article = articleService.getById(id);
    if (article == null) {
      return ResponseEntity.notFound().build();
    }
    return ResponseEntity.ok(articleService.convertToResponse(article));
  }

  @PostMapping
  @Operation(summary = "创建文章", description = "创建社区文章")
  public ResponseEntity<ArticleResponse> create(@Valid @RequestBody ArticleCreateRequest request) {
    String summary = request.getSummary();
    if (summary == null && request.getContent() != null) {
      summary = request.getContent().length() > 200
              ? request.getContent().substring(0, 200) + "..."
              : request.getContent();
    }

    Article article = Article.builder()
            .title(request.getTitle())
            .content(request.getContent())
            .summary(summary)
            .coverImage(request.getCoverImage())
            .authorId(request.getAuthorId())
            .categoryId(request.getCategoryId())
            .status(request.getStatus())
            .build();

    articleService.save(article);
    return ResponseEntity.status(HttpStatus.CREATED).body(articleService.convertToResponse(article));
  }

  @PutMapping("/{id}")
  @Operation(summary = "更新文章", description = "更新文章内容")
  public ResponseEntity<ArticleResponse> update(@PathVariable Long id, @RequestBody Article article) {
    article.setId(id);
    articleService.updateById(article);
    return ResponseEntity.ok(articleService.convertToResponse(articleService.getById(id)));
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除文章", description = "删除文章")
  public ResponseEntity<Void> delete(@PathVariable Long id) {
    articleService.removeById(id);
    return ResponseEntity.noContent().build();
  }

  @GetMapping("/hot")
  @Operation(summary = "获取热门文章", description = "获取热门文章列表")
  public ResponseEntity<List<ArticleResponse>> getHotArticles(
          @RequestParam(defaultValue = "10") Integer limit) {
    List<ArticleResponse> list = articleService.getHotArticles(limit);
    return ResponseEntity.ok(list);
  }

  @PostMapping("/{id}/publish")
  @Operation(summary = "发布文章", description = "发布文章")
  public ResponseEntity<ArticleResponse> publish(@PathVariable Long id) {
    ArticleResponse response = articleService.publish(id);
    return ResponseEntity.ok(response);
  }

  @PostMapping("/{id}/like")
  @Operation(summary = "点赞文章", description = "给文章点赞")
  public ResponseEntity<Void> like(@PathVariable Long id) {
    articleService.incrementLikeCount(id);
    return ResponseEntity.ok().build();
  }
}
