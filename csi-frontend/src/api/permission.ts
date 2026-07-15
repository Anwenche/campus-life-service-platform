import request from '@/utils/request'

export interface SysRole {
  id: number | string
  roleCode: string
  roleName: string
  description?: string
  sort?: number
  status?: number
}

export interface SysPermission {
  id: number | string
  permissionCode: string
  permissionName: string
  module: string
  description?: string
  sort?: number
  status?: number
}

export interface AccessProfile {
  isAdmin: boolean
  roles: string[]
  permissions: string[]
}

export function getMyPermissions() {
  return request.get<AccessProfile>('/permissions/me')
}

export function getRoleList() {
  return request.get<SysRole[]>('/permissions/roles')
}

export function getPermissionList() {
  return request.get<SysPermission[]>('/permissions/list')
}

export function getEmployeeRoles(employeeId: number | string) {
  return request.get<SysRole[]>(`/permissions/employees/${employeeId}/roles`)
}

export function updateEmployeeRoles(employeeId: number | string, roleIds: Array<number | string>) {
  return request.put<SysRole[]>(`/permissions/employees/${employeeId}/roles`, { roleIds })
}
