package com.anwenche.csi.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import com.fasterxml.jackson.databind.ser.std.ToStringSerializer;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("course_teacher")
public class CourseTeacher {
  @TableId(type = IdType.AUTO)
  @JsonSerialize(using = ToStringSerializer.class)
  private Long id;
  private Long courseId;
  private Long teacherId;
  private String teacherRole;
  @TableField(fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
}
