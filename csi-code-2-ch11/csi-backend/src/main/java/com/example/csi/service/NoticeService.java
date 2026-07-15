package com.example.csi.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.csi.dto.request.NoticeCreateRequest;
import com.example.csi.dto.response.NoticeResponse;
import com.example.csi.entity.Notice;

import java.util.List;

/**
 * 通知公告服务接口
 */
public interface NoticeService extends IService<Notice> {

  /**
   * 分页查询通知
   */
  IPage<NoticeResponse> page(Page<Notice> page, Integer type);

  /**
   * 获取最新通知列表
   */
  List<NoticeResponse> getLatestNotices(Integer limit);

  /**
   * 发布通知
   */
  NoticeResponse publish(Long id);

  /**
   * 增加浏览次数
   */
  void incrementViewCount(Long id);

  /**
   * 转换为响应对象
   */
  NoticeResponse convertToResponse(Notice notice);
}
