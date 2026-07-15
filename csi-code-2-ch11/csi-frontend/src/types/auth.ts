export interface LoginRequest {
  username: string
  password: string
}

export interface LoginResponse {
  token: string
  userId: number
  username: string
  realName: string
  email: string
  avatar: string
  departmentId: number
  position: string
  isAdmin: boolean
}
