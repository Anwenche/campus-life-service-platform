package com.anwenche.csi;

import com.anwenche.csi.service.GeoDistanceService;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class GeoDistanceServiceTests {
  private final GeoDistanceService geoDistanceService = new GeoDistanceService();

  @Test
  void samePointReturnsZeroMeters() {
    double distance = geoDistanceService.haversineMeters(20.060021, 110.331190, 20.060021, 110.331190);

    assertEquals(0.0, distance, 0.01);
  }

  @Test
  void nearbyPointIsInsideTypicalClassroomRadius() {
    double distance = geoDistanceService.haversineMeters(20.060021, 110.331190, 20.060321, 110.331390);

    assertTrue(distance > 0);
    assertTrue(distance < 100);
  }

  @Test
  void farPointIsOutsideTypicalCampusRadius() {
    double distance = geoDistanceService.haversineMeters(20.060021, 110.331190, 20.080021, 110.351190);

    assertTrue(distance > 1000);
  }

  @Test
  void distanceIsSymmetric() {
    double forward = geoDistanceService.haversineMeters(20.060021, 110.331190, 20.080021, 110.351190);
    double backward = geoDistanceService.haversineMeters(20.080021, 110.351190, 20.060021, 110.331190);

    assertEquals(forward, backward, 0.01);
  }

  @Test
  void equatorLongitudeDifferenceProducesExpectedApproximation() {
    double distance = geoDistanceService.haversineMeters(0.0, 0.0, 0.0, 1.0);

    assertEquals(111_195, distance, 200);
  }

  @Test
  void nullCoordinateThrowsException() {
    IllegalArgumentException exception = assertThrows(IllegalArgumentException.class,
      () -> geoDistanceService.haversineMeters(null, 110.331190, 20.060021, 110.331190));

    assertEquals("经纬度不能为空", exception.getMessage());
  }

  @Test
  void invalidLatitudeThrowsException() {
    IllegalArgumentException exception = assertThrows(IllegalArgumentException.class,
      () -> geoDistanceService.haversineMeters(120.0, 110.331190, 20.060021, 110.331190));

    assertEquals("纬度范围不合法", exception.getMessage());
  }

  @Test
  void invalidLongitudeThrowsException() {
    IllegalArgumentException exception = assertThrows(IllegalArgumentException.class,
      () -> geoDistanceService.haversineMeters(20.060021, 200.0, 20.060021, 110.331190));

    assertEquals("经度范围不合法", exception.getMessage());
  }
}
