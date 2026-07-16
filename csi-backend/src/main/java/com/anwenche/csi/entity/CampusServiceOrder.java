package com.anwenche.csi.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import com.fasterxml.jackson.databind.ser.std.ToStringSerializer;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@TableName("campus_service_order")
public class CampusServiceOrder {
  @TableId(type = IdType.AUTO)
  @JsonSerialize(using = ToStringSerializer.class)
  private Long id;
  private String orderNo;
  private Long serviceId;
  private Long userId;
  private Long assigneeId;
  private String title;
  private String description;
  private Long pickupAddressId;
  private Long deliveryAddressId;
  private String pickupAddress;
  private String deliveryAddress;
  private String contactPhone;
  private LocalDateTime appointmentTime;
  private String timePreference;
  private String servicePayload;
  private BigDecimal fee;
  private Integer status = 1;
  private String remark;
  @TableField(fill = FieldFill.INSERT)
  private LocalDateTime createdAt;
  @TableField(fill = FieldFill.UPDATE)
  private LocalDateTime updatedAt;

    public void setTotalAmount(double v) {
    }

    public void setOrderStatus(int i) {

    }
}
