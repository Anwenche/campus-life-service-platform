import request from '@/utils/request'
import type { LoginRequest, LoginResponse } from '@/types/auth'

export const authApi = {
  login(data: LoginRequest): Promise<LoginResponse> {
    return request.post('/auth/login', data)
  },

  validateToken(token: string): Promise<boolean> {
    return request.post('/auth/validate-token', { token })
  }
}