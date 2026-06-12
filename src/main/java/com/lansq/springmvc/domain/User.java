package com.lansq.springmvc.domain;

import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
public class User {
  private Long id;
  private String username;
  private Integer age;
  private List<Long> ids = new ArrayList<>();
}
