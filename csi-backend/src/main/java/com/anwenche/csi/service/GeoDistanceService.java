package com.anwenche.csi.service;

import org.springframework.stereotype.Service;

@Service
public class GeoDistanceService {
  private static final double EARTH_RADIUS_METERS = 6371008.8;

  public double haversineMeters(Double fromLatitude, Double fromLongitude, Double toLatitude, Double toLongitude) {
    validateCoordinate(fromLatitude, fromLongitude);
    validateCoordinate(toLatitude, toLongitude);

    double lat1 = Math.toRadians(fromLatitude);
    double lat2 = Math.toRadians(toLatitude);
    double deltaLat = Math.toRadians(toLatitude - fromLatitude);
    double deltaLng = Math.toRadians(toLongitude - fromLongitude);

    double a = Math.sin(deltaLat / 2) * Math.sin(deltaLat / 2)
      + Math.cos(lat1) * Math.cos(lat2) * Math.sin(deltaLng / 2) * Math.sin(deltaLng / 2);
    double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    return EARTH_RADIUS_METERS * c;
  }

  private void validateCoordinate(Double latitude, Double longitude) {
    if (latitude == null || longitude == null) {
      throw new IllegalArgumentException("经纬度不能为空");
    }
    if (latitude < -90 || latitude > 90) {
      throw new IllegalArgumentException("纬度范围不合法");
    }
    if (longitude < -180 || longitude > 180) {
      throw new IllegalArgumentException("经度范围不合法");
    }
  }
}
