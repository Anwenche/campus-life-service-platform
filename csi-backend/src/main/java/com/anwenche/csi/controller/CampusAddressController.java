package com.anwenche.csi.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.anwenche.csi.config.BusinessException;
import com.anwenche.csi.entity.CampusAddress;
import com.anwenche.csi.mapper.CampusAddressMapper;
import com.anwenche.csi.service.PermissionService;
import com.anwenche.csi.util.PageUtils;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/campus-addresses")
@Tag(name = "校园地址管理", description = "校园便利服务常用地址相关接口")
public class CampusAddressController {
  private final CampusAddressMapper addressMapper;
  private final PermissionService permissionService;

  @GetMapping
  @Operation(summary = "我的地址列表", description = "查询当前登录用户的常用校园地址")
  public ResponseEntity<?> list(HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:address:manage");
    Page<CampusAddress> page = addressMapper.selectPage(PageUtils.page(1, 50), new LambdaQueryWrapper<CampusAddress>()
      .eq(CampusAddress::getUserId, permissionService.getLoginUserId(request))
      .eq(CampusAddress::getStatus, 1)
      .orderByDesc(CampusAddress::getIsDefault)
      .orderByDesc(CampusAddress::getUpdatedAt)
      .orderByDesc(CampusAddress::getId));
    return ResponseEntity.ok(page.getRecords());
  }

  @PostMapping
  @Operation(summary = "新增地址", description = "新增当前登录用户的常用校园地址")
  public ResponseEntity<?> create(@RequestBody CampusAddress address, HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:address:manage");
    validate(address);
    address.setId(null);
    address.setUserId(permissionService.getLoginUserId(request));
    address.setStatus(1);
    if (address.getIsDefault() == null) {
      address.setIsDefault(0);
    }
    fillDefaultFields(address);
    if (address.getIsDefault() == 1) {
      clearDefault(address.getUserId());
    }
    addressMapper.insert(address);
    return ResponseEntity.ok(address);
  }

  @PutMapping("/{id}")
  @Operation(summary = "修改地址", description = "修改当前登录用户的常用校园地址")
  public ResponseEntity<?> update(@PathVariable Long id, @RequestBody CampusAddress address, HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:address:manage");
    CampusAddress existing = requireOwnAddress(id, request);
    validate(address);
    address.setId(existing.getId());
    address.setUserId(existing.getUserId());
    address.setStatus(1);
    if (address.getIsDefault() == null) {
      address.setIsDefault(existing.getIsDefault());
    }
    fillDefaultFields(address);
    if (address.getIsDefault() == 1) {
      clearDefault(existing.getUserId());
    }
    addressMapper.updateById(address);
    return ResponseEntity.ok(addressMapper.selectById(id));
  }

  @PutMapping("/{id}/default")
  @Operation(summary = "设置默认地址", description = "把当前地址设置为默认地址")
  public ResponseEntity<?> setDefault(@PathVariable Long id, HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:address:manage");
    CampusAddress address = requireOwnAddress(id, request);
    clearDefault(address.getUserId());
    address.setIsDefault(1);
    addressMapper.updateById(address);
    return ResponseEntity.ok("设置成功");
  }

  @DeleteMapping("/{id}")
  @Operation(summary = "删除地址", description = "逻辑删除当前登录用户的常用校园地址")
  public ResponseEntity<?> delete(@PathVariable Long id, HttpServletRequest request) {
    permissionService.requirePermission(request, "campus:address:manage");
    CampusAddress address = requireOwnAddress(id, request);
    address.setStatus(0);
    address.setIsDefault(0);
    addressMapper.updateById(address);
    return ResponseEntity.ok("删除成功");
  }

  private CampusAddress requireOwnAddress(Long id, HttpServletRequest request) {
    CampusAddress address = addressMapper.selectById(id);
    Long loginUserId = permissionService.getLoginUserId(request);
    if (address == null || !loginUserId.equals(address.getUserId()) || address.getStatus() == null || address.getStatus() != 1) {
      throw new BusinessException(HttpStatus.NOT_FOUND.value(), "地址不存在");
    }
    return address;
  }

  private void validate(CampusAddress address) {
    if (!StringUtils.hasText(address.getContactName())
      || !StringUtils.hasText(address.getContactPhone())
      || !StringUtils.hasText(address.getDetailAddress())) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "联系人、手机号和详细地址不能为空");
    }
    address.setContactPhone(address.getContactPhone().replaceAll("[\\s-]", ""));
    if (!address.getContactPhone().matches("^1[3-9]\\d{9}$")) {
      throw new BusinessException(HttpStatus.BAD_REQUEST.value(), "手机号格式不正确");
    }
  }

  private void fillDefaultFields(CampusAddress address) {
    if (!StringUtils.hasText(address.getCampusName())) {
      address.setCampusName("主校区");
    }
    if (!StringUtils.hasText(address.getAddressTag())) {
      address.setAddressTag(address.getIsDefault() != null && address.getIsDefault() == 1 ? "默认地址" : "常用地址");
    }
    if (address.getUsageCount() == null) {
      address.setUsageCount(0);
    }
  }

  private void clearDefault(Long userId) {
    CampusAddress update = new CampusAddress();
    update.setIsDefault(0);
    addressMapper.update(update, new LambdaQueryWrapper<CampusAddress>()
      .eq(CampusAddress::getUserId, userId)
      .eq(CampusAddress::getStatus, 1));
  }
}
