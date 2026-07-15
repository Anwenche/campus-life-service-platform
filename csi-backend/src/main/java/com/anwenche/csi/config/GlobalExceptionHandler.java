package com.anwenche.csi.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.FieldError;
import org.springframework.web.HttpRequestMethodNotSupportedException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.util.HashMap;
import java.util.Map;

/**
 * 全局异常处理器
 */
@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

  /**
   * 请求方式不支持:405,需要POST方法,访问的是GET方法
   */
  @ExceptionHandler(HttpRequestMethodNotSupportedException.class)
  public ResponseEntity<?> handleHttpRequestMethodNotSupported(HttpRequestMethodNotSupportedException e,
                                                               HttpServletRequest request) {
    String requestURI = request.getRequestURI();
    log.error("请求地址'{}',不支持'{}'请求", requestURI, e.getMethod());
    return ResponseEntity.status(405).body(e.getMessage());
  }

  /**
   * 拦截未知的运行时异常
   */
  @ExceptionHandler(RuntimeException.class)
  public ResponseEntity<?> handleRuntimeException(RuntimeException e, HttpServletRequest request) {
    String requestURI = request.getRequestURI();
    log.error("请求地址'{}',发生未知运行时异常.", requestURI, e);
    return ResponseEntity.status(500).body(e.getMessage());
  }

  /**
   * 拦截未知的自定义业务异常
   */
  @ExceptionHandler(BusinessException.class)
  public ResponseEntity<?> handleBizException(BusinessException e, HttpServletRequest request) {
    String requestURI = request.getRequestURI();
    int status = e.getCode() == null ? 400 : e.getCode();
    log.warn("请求地址'{}',业务处理失败: {}", requestURI, e.getMessage());
    if (e.getErrorCode() != null) {
      Map<String, Object> body = new HashMap<>();
      body.put("errorCode", e.getErrorCode());
      body.put("message", e.getMessage());
      return ResponseEntity.status(status).body(body);
    }
    return ResponseEntity.status(status).body(e.getMessage());
  }

  /**
   * 参数校验异常
   */
  @ExceptionHandler(MethodArgumentNotValidException.class)
  public ResponseEntity<Map<String, String>> handleValidationExceptions(MethodArgumentNotValidException ex) {
    Map<String, String> errors = new HashMap<>();
    ex.getBindingResult().getAllErrors().forEach(error -> {
      String fieldName = ((FieldError) error).getField();
      String errorMessage = error.getDefaultMessage();
      errors.put(fieldName, errorMessage);
    });
    errors.put("flag", "true");
    return ResponseEntity.status(400).body(errors);
  }

  /**
   * 系统异常
   */
  @ExceptionHandler(Exception.class)
  public ResponseEntity<?> exception(HttpServletRequest request,
                                     HttpServletResponse response,
                                     Exception exception) {
    String requestURI = request.getRequestURI();
    log.error("请求地址'{}',发生系统异常.", requestURI, exception);
    return ResponseEntity.status(500).body(exception.getMessage());
  }
}
