package com.anwenche.csi.util;

import com.anwenche.csi.config.BusinessException;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

/**
 * JWT工具类
 */
@Component
public class JwtUtil {
  @Value("${jwt.secret}")
  private String secret;

  @Value("${jwt.expiration}")
  private Duration expiration;

  public String generateToken(Long userId, String username) {
    Date now = new Date();
    Date expiryDate = new Date(now.getTime() + expiration.toMillis());

    Map<String, Object> claims = new HashMap<>();
    claims.put("userId", userId);
    claims.put("username", username);

    SecretKey key = Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));

    return Jwts.builder()
      .claims(claims)
      .subject(username)
      .issuedAt(now)
      .expiration(expiryDate)
      .signWith(key)
      .compact();
  }

  public Claims parseToken(String token) {
    try {
      SecretKey key = Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));
      return Jwts.parser()
        .verifyWith(key)
        .build()
        .parseSignedClaims(token)
        .getPayload();
    } catch (JwtException | IllegalArgumentException e) {
      throw new BusinessException(500, "解析JWT Token出现异常" + e.getMessage());
    }
  }

  public Long getUserIdFromToken(String token) {
    Claims claims = parseToken(token);
    return claims != null ? claims.get("userId", Long.class) : null;
  }

  public String getUsernameFromToken(String token) {
    Claims claims = parseToken(token);
    return claims != null ? claims.getSubject() : null;
  }

  public boolean isTokenExpired(String token) {
    try {
      Claims claims = parseToken(token);
      if (claims == null) {
        return true;
      }
      return claims.getExpiration().before(new Date());
    } catch (Exception e) {
      return true;
    }
  }

  public boolean validateToken(String token) {
    try {
      Claims claims = parseToken(token);
      return claims != null && !isTokenExpired(token);
    } catch (Exception e) {
      return false;
    }
  }
}
