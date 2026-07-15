package com.anwenche.csi.dto.response;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LoginResponse {
  @JsonProperty(access = JsonProperty.Access.WRITE_ONLY)
  private Long id;
  private Long userId;
  private String username;
  private String token;
  private String realName;
  private String email;
  private String phone;
  private String avatar;
  private Long departmentId;
  private String position;
  private Boolean isAdmin;
  private List<String> roles;
  private List<String> permissions;

  public LoginResponse(Long id, String username) {
    this.id = id;
    this.userId = id;
    this.username = username;
    this.roles = List.of();
    this.permissions = List.of();
  }
}
