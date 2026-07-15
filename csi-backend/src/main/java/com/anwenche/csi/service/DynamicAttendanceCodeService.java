package com.anwenche.csi.service;

import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.HexFormat;

@Service
public class DynamicAttendanceCodeService {
  private final SecureRandom secureRandom = new SecureRandom();

  public String generateCode(Integer digits) {
    int safeDigits = Math.min(Math.max(digits == null ? 6 : digits, 4), 6);
    int min = (int) Math.pow(10, safeDigits - 1);
    int max = (int) Math.pow(10, safeDigits) - 1;
    return String.valueOf(secureRandom.nextInt(max - min + 1) + min);
  }

  public String hashCode(Long sessionId, String code) {
    if (sessionId == null || !StringUtils.hasText(code)) {
      return null;
    }
    return sha256("attendance-code:" + sessionId + ":" + code.trim());
  }

  public boolean matches(Long sessionId, String rawCode, String expectedHash) {
    if (!StringUtils.hasText(rawCode) || !StringUtils.hasText(expectedHash)) {
      return false;
    }
    String actualHash = hashCode(sessionId, rawCode);
    return MessageDigest.isEqual(
      actualHash.getBytes(StandardCharsets.UTF_8),
      expectedHash.getBytes(StandardCharsets.UTF_8)
    );
  }

  public String hashDeviceFingerprint(String fingerprint) {
    if (!StringUtils.hasText(fingerprint)) {
      return null;
    }
    return sha256("attendance-device:" + fingerprint.trim());
  }

  private String sha256(String text) {
    try {
      MessageDigest digest = MessageDigest.getInstance("SHA-256");
      byte[] hashed = digest.digest(text.getBytes(StandardCharsets.UTF_8));
      return HexFormat.of().formatHex(hashed);
    } catch (NoSuchAlgorithmException e) {
      throw new IllegalStateException("SHA-256算法不可用", e);
    }
  }
}
