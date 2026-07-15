package com.anwenche.csi;

import org.junit.jupiter.api.Test;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class PasswordEncoderTests {

  @Test
  void bcryptShouldEncodeAndMatchRawPassword() {
    PasswordEncoder passwordEncoder = new BCryptPasswordEncoder();
    String rawPassword = "123456";
    String encodedPassword = passwordEncoder.encode(rawPassword);

    assertNotEquals(rawPassword, encodedPassword);
    assertTrue(passwordEncoder.matches(rawPassword, encodedPassword));
  }
}
