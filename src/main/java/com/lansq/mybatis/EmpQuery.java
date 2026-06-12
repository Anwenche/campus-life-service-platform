package com.lansq.mybatis;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class EmpQuery {
  private BigDecimal minSalary;
  private BigDecimal maxSalary;
  private Long deptId;
  private String keyword;

  public EmpQuery(BigDecimal minSalary, BigDecimal maxSalary) {
    this.minSalary = minSalary;
    this.maxSalary = maxSalary;
  }
}
