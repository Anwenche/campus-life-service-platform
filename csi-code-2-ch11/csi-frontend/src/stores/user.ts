import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { authApi } from '@/api/auth'
import { storage } from '@/utils/storage'
import type { LoginRequest, LoginResponse } from '@/types/auth'

export const useUserStore = defineStore('user', () => {
  const token = ref<string | null>(storage.getToken())
  const user = ref<LoginResponse | null>(storage.getUser<LoginResponse>())
  const isLoggedIn = computed(() => !!token.value && !!user.value)

  async function login(data: LoginRequest): Promise<void> {
    const response = await authApi.login(data)
    token.value = response.token
    user.value = response
    storage.setToken(response.token)
    storage.setUser(response)
  }

  function logout(): void {
    token.value = null
    user.value = null
    storage.clear()
  }

  function setUser(newUser: LoginResponse): void {
    user.value = newUser
    storage.setUser(newUser)
  }

  return {
    token,
    user,
    isLoggedIn,
    login,
    logout,
    setUser
  }
})