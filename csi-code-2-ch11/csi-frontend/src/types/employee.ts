import type { BaseEntity } from './common'

export interface Employee extends BaseEntity {
  username: string
  realName: string
  email: string
  phone: string
  avatar: string
  departmentId: number
  departmentName: string
  position: string
  status: number
  updatedAt: string
}

export interface EmployeeCreateRequest {
  username: string
  password: string
  realName: string
  email?: string
  phone?: string
  avatar?: string
  departmentId?: number
  position?: string
  status?: number
}

export interface EmployeeUpdateRequest {
  username?: string
  password?: string
  realName?: string
  email?: string
  phone?: string
  avatar?: string
  departmentId?: number
  position?: string
  status?: number
}