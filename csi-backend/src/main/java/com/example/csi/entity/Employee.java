package com.example.csi.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
//@TableName("employee")
//当java的类名和数据库的表名不一致的时候，需要
public class Employee {
  //配置数据表的主键生成策略
  @TableId(type = IdType.AUTO)
  private Long id;
  private String username;
  private String password;
}