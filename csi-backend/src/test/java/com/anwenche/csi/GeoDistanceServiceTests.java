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
  void invalidCoordinateThrowsException() {
    assertThrows(IllegalArgumentException.class,
      () -> geoDistanceService.haversineMeters(120.0, 110.331190, 20.060021, 110.331190));
  }
}
