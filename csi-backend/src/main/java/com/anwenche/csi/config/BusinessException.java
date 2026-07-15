package com.anwenche.csi.config;

import lombok.Getter;

/**
 * 自定义封装的业务异常类
 */
@Getter
public class BusinessException extends RuntimeException {
  private Integer code;
  private String errorCode;

  public BusinessException() {
    super();
  }

  public BusinessException(String message) {
    super(message);
  }

  public BusinessException(Integer code, String message) {
    super(message);
    this.code = code;
  }

  public BusinessException(Integer code, String errorCode, String message) {
    super(message);
    this.code = code;
    this.errorCode = errorCode;
  }
}
