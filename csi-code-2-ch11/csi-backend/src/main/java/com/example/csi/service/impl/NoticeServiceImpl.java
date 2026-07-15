package com.example.csi.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.csi.common.exception.BusinessException;
import com.example.csi.dto.request.NoticeCreateRequest;
import com.example.csi.dto.response.NoticeResponse;
import com.example.csi.entity.Employee;
import com.example.csi.entity.Notice;
import com.example.csi.mapper.EmployeeMapper;
import com.example.csi.mapper.NoticeMapper;
import com.example.csi.service.NoticeService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 通知公告服务实现类
 */
@Slf4j
@Service
public class NoticeServiceImpl extends ServiceImpl<NoticeMapper, Notice> implements NoticeService {

  private final EmployeeMapper employeeMapper;

  public NoticeServiceImpl(EmployeeMapper employeeMapper) {
    this.employeeMapper = employeeMapper;
  }

  @Override
  public IPage<NoticeResponse> page(Page<Notice> page, Integer type) {
    LambdaQueryWrapper<Notice> queryWrapper = new LambdaQueryWrapper<>();
    if (type != null) {
      queryWrapper.eq(Notice::getType, type);
    }
    queryWrapper.orderByDesc(Notice::getPublishTime, Notice::getCreatedAt);

    IPage<Notice> noticePage = this.page(page, queryWrapper);
    return noticePage.convert(this::convertToResponse);
  }

  @Override
  public List<NoticeResponse> getLatestNotices(Integer limit) {
    LambdaQueryWrapper<Notice> queryWrapper = new LambdaQueryWrapper<>();
    queryWrapper.eq(Notice::getStatus, 1)
            .orderByDesc(Notice::getPublishTime)
            .last("LIMIT " + limit);

    List<Notice> notices = this.list(queryWrapper);
    return notices.stream()
            .map(this::convertToResponse)
            .collect(Collectors.toList());
  }

  @Override
  public NoticeResponse publish(Long id) {
    Notice notice = this.getById(id);
    if (notice == null) {
      throw BusinessException.of("通知不存在");
    }
    notice.setStatus(1);
    notice.setPublishTime(LocalDateTime.now());
    this.updateById(notice);
    return convertToResponse(notice);
  }

  @Override
  public void incrementViewCount(Long id) {
    Notice notice = this.getById(id);
    if (notice != null) {
      notice.setViewCount(notice.getViewCount() + 1);
      this.updateById(notice);
    }
  }

  @Override
  public NoticeResponse convertToResponse(Notice notice) {
    String authorName = null;
    if (notice.getAuthorId() != null) {
      Employee employee = employeeMapper.selectById(notice.getAuthorId());
      if (employee != null) {
        authorName = employee.getRealName();
      }
    }

    String typeName = switch (notice.getType()) {
      case 1 -> "通知";
      case 2 -> "公告";
      case 3 -> "新闻";
      default -> "其他";
    };

    String priorityName = switch (notice.getPriority()) {
      case 1 -> "普通";
      case 2 -> "重要";
      case 3 -> "紧急";
      default -> "普通";
    };

    String statusName = notice.getStatus() == 1 ? "已发布" : "草稿";

    return NoticeResponse.builder()
            .id(notice.getId())
            .title(notice.getTitle())
            .content(notice.getContent())
            .type(notice.getType())
            .typeName(typeName)
            .priority(notice.getPriority())
            .priorityName(priorityName)
            .publishTime(notice.getPublishTime())
            .status(notice.getStatus())
            .statusName(statusName)
            .authorId(notice.getAuthorId())
            .authorName(authorName)
            .viewCount(notice.getViewCount())
            .createdAt(notice.getCreatedAt())
            .updatedAt(notice.getUpdatedAt())
            .build();
  }
}
