import request from '@/utils/request'

export interface LoginResponse {
  token: string
  userId: number | string
  username: string
  realName?: string
  email?: string
  phone?: string
  avatar?: string
  departmentId?: number | string
  position?: string
  isAdmin: boolean
  roles?: string[]
  permissions?: string[]
}

export function loginApi(username: string, password: string) {
  return request.post<LoginResponse>('/auth/login', { username, password })
}

export interface RegisterPayload {
  username: string
  password: string
  realName: string
  email?: string
  phone?: string
}

export function registerApi(data: RegisterPayload) {
  return request.post<LoginResponse>('/auth/register', data)
}
