import { computed, ref } from 'vue'
import { defineStore } from 'pinia'
import { ElMessage } from 'element-plus'
import { loginApi, registerApi, type LoginResponse, type RegisterPayload } from '@/api/auth'
import router from '@/router'

const TOKEN_KEY = 'token'
const USERNAME_KEY = 'username'
const USER_KEY = 'user'

const getStoredUser = () => {
  const rawUser = sessionStorage.getItem(USER_KEY)
  if (!rawUser) return null
  try {
    return JSON.parse(rawUser) as LoginResponse
  } catch (error) {
    sessionStorage.removeItem(USER_KEY)
    return null
  }
}

export const useUserStore = defineStore('user', () => {
  const token = ref<string>(sessionStorage.getItem(TOKEN_KEY) || '')
  const username = ref<string>(sessionStorage.getItem(USERNAME_KEY) || '')
  const user = ref<LoginResponse | null>(getStoredUser())
  const isLoggedIn = computed(() => !!token.value && !!user.value)
  const isAdmin = computed(() => user.value?.isAdmin || false)
  const roles = computed(() => user.value?.roles || [])
  const permissions = computed(() => user.value?.permissions || [])
  const hasRole = (roleCode: string) => isAdmin.value || roles.value.includes(roleCode)
  const hasPermission = (permissionCode: string) => isAdmin.value || permissions.value.includes('*') || permissions.value.includes(permissionCode)

  function setUserInfo(loginData: LoginResponse) {
    token.value = loginData.token
    username.value = loginData.username
    user.value = loginData
    sessionStorage.setItem(TOKEN_KEY, loginData.token)
    sessionStorage.setItem(USERNAME_KEY, loginData.username)
    sessionStorage.setItem(USER_KEY, JSON.stringify(loginData))
  }

  async function login(userName: string, password: string) {
    const response = await loginApi(userName, password)
    const loginData = response?.data
    if (loginData) {
      setUserInfo(loginData)
      ElMessage.success('登录成功')
      await router.push('/home')
    }
  }

  async function register(data: RegisterPayload) {
    const response = await registerApi(data)
    const loginData = response?.data
    if (loginData) {
      setUserInfo(loginData)
      ElMessage.success('注册成功，已自动登录')
      await router.push('/home')
    }
  }

  function logout() {
    token.value = ''
    username.value = ''
    user.value = null
    sessionStorage.removeItem(TOKEN_KEY)
    sessionStorage.removeItem(USERNAME_KEY)
    sessionStorage.removeItem(USER_KEY)
  }

  return { token, username, user, isLoggedIn, isAdmin, roles, permissions, hasRole, hasPermission, login, register, logout }
})
