package com.anwenche.csi.util;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

public final class PageUtils {
  public static final int DEFAULT_PAGE_NUM = 1;
  public static final int DEFAULT_PAGE_SIZE = 10;
  public static final int MAX_PAGE_SIZE = 100;
  public static final int MAX_HOME_LIMIT = 20;

  private PageUtils() {
  }

  public static int pageNum(Integer pageNum) {
    return pageNum == null || pageNum < 1 ? DEFAULT_PAGE_NUM : pageNum;
  }

  public static int pageSize(Integer pageSize) {
    if (pageSize == null || pageSize < 1) {
      return DEFAULT_PAGE_SIZE;
    }
    return Math.min(pageSize, MAX_PAGE_SIZE);
  }

  public static int limit(Integer limit, int defaultLimit, int maxLimit) {
    if (limit == null || limit < 1) {
      return defaultLimit;
    }
    return Math.min(limit, maxLimit);
  }

  public static <T> Page<T> page(Integer pageNum, Integer pageSize) {
    return new Page<>(pageNum(pageNum), pageSize(pageSize));
  }
}
