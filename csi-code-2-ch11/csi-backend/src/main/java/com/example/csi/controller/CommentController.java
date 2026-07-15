package com.example.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.csi.entity.Comment;
import com.example.csi.mapper.CommentMapper;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 评论控制器
 */
@RestController
@RequestMapping("/api/comments")
@RequiredArgsConstructor
@Tag(name = "评论管理", description = "文章评论管理相关接口")
public class CommentController {

  private final CommentMapper commentMapper;

  @GetMapping
  @Operation(summary = "分页查询评论", description = "分页查询评论列表")
  public ResponseEntity<Map<String, Object>> page(
          @RequestParam(defaultValue = "1") Integer pageNum,
          @RequestParam(defaultValue = "10") Integer pageSize,
          @RequestParam(required = false) Long articleId) {

    LambdaQueryWrapper<Comment> queryWrapper = new LambdaQueryWrapper<>();
    if (articleId != null) {
      queryWrapper.eq(Comment::getArticleId, articleId);
    }
    queryWrapper.orderByDesc(Comment::getCreatedAt);

    Page<Comment> page = new Page<>(pageNum, pageSize);
    IPage<Comment> result = commentMapper.selectPage(page, queryWrapper);

    Map<String, Object> response = new HashMap<>();
    response.put("records", result.getRecords());
    response.put("total", result.getTotal());
    response.put("pageNum", result.getCurrent());
    response.put("pageSize", result.getSize());

    return ResponseEntity.ok(response);
  }

  @GetMapping("/{id}")
  @Operation(summary = "获取评论详情", description = "根据ID获取评论详情")
  public ResponseEntity<Comment> getById(@PathVariable Long id) {
    Comment comment = commentMapper.selectById(id);
    if (comment == null) {
      return ResponseEntity.notFound().build();
    }
    return ResponseEntity.ok(comment);
  }

  @PostMapping
  @Operation(summary = "创建评论", description = "创建评论")
  public ResponseEntity<Comment> create(@RequestBody Comment comment) {
    commentMapper.insert(comment);
    return ResponseEntity.status(HttpStatus.CREATED).body(comment);
  }

  @PutMapping("/{id}")
  @Operation(summary = "更新评论", description = "更新评论内容")
  public ResponseEntity<Comment> update(@PathVariable Long id, @RequestBody Comment comment) {
    Comment existing = commentMapper.selectById(id);
    if (existing == null) {
      return ResponseEntity.notFound().build();
    }
    comment.setId(id);
    commentMapper.updateById(comment);
    return ResponseEntity.ok(comment);
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除评论", description = "删除评论")
  public ResponseEntity<Void> delete(@PathVariable Long id) {
    Comment existing = commentMapper.selectById(id);
    if (existing == null) {
      return ResponseEntity.notFound().build();
    }
    commentMapper.deleteById(id);
    return ResponseEntity.noContent().build();
  }

  @GetMapping("/article/{articleId}")
  @Operation(summary = "获取文章评论", description = "获取指定文章的所有评论")
  public ResponseEntity<List<Comment>> getByArticleId(@PathVariable Long articleId) {
    LambdaQueryWrapper<Comment> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.eq(Comment::getArticleId, articleId)
            .orderByDesc(Comment::getCreatedAt);

    List<Comment> comments = commentMapper.selectList(queryWrapper);
    return ResponseEntity.ok(comments);
  }
}
