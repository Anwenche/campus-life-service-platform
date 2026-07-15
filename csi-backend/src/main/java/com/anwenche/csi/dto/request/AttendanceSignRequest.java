package com.anwenche.csi.dto.request;

import lombok.Data;

@Data
public class AttendanceSignRequest {
  private Double latitude;
  private Double longitude;
  private Double accuracy;
  private String dynamicCode;
  private String deviceFingerprint;
}
