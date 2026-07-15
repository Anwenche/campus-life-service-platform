package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.entity.Comment;
import com.anwenche.csi.mapper.CommentMapper;
import com.anwenche.csi.util.PageUtils;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/comments")
@Tag(name = "评论管理", description = "文章评论管理相关接口")
public class CommentController {
  private final CommentMapper commentMapper;

  @GetMapping
  @Operation(summary = "分页查询评论", description = "分页查询评论列表")
  public ResponseEntity<?> page(
    @RequestParam(defaultValue = "1") Integer pageNum,
    @RequestParam(defaultValue = "10") Integer pageSize,
    @RequestParam(required = false) Long articleId
  ) {
    LambdaQueryWrapper<Comment> wrapper = new LambdaQueryWrapper<>();
    if (articleId != null) {
      wrapper.eq(Comment::getArticleId, articleId);
    }
    wrapper.orderByDesc(Comment::getCreatedAt, Comment::getId);
    Page<Comment> page = commentMapper.selectPage(PageUtils.page(pageNum, pageSize), wrapper);

    Map<String, Object> response = new HashMap<>();
    response.put("records", page.getRecords());
    response.put("total", page.getTotal());
    response.put("pageNum", page.getCurrent());
    response.put("pageSize", page.getSize());
    return ResponseEntity.ok(response);
  }

  @GetMapping("/article/{articleId}")
  @Operation(summary = "获取文章评论", description = "获取指定文章的所有评论")
  public ResponseEntity<?> listByArticle(
    @PathVariable Long articleId,
    @RequestParam(defaultValue = "1") Integer pageNum,
    @RequestParam(defaultValue = "50") Integer pageSize
  ) {
    LambdaQueryWrapper<Comment> wrapper = new LambdaQueryWrapper<>();
    wrapper.eq(Comment::getArticleId, articleId).orderByDesc(Comment::getCreatedAt, Comment::getId);
    Page<Comment> page = commentMapper.selectPage(PageUtils.page(pageNum, pageSize), wrapper);
    return ResponseEntity.ok(page.getRecords());
  }

  @PostMapping
  @Operation(summary = "创建评论", description = "创建评论")
  public ResponseEntity<?> create(@RequestBody Comment comment) {
    commentMapper.insert(comment);
    return ResponseEntity.ok(comment);
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除评论", description = "删除评论")
  public ResponseEntity<?> delete(@PathVariable Long id) {
    commentMapper.deleteById(id);
    return ResponseEntity.ok("删除成功");
  }
}
