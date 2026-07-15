import { ElMessageBox } from 'element-plus'
import router from '@/router'
import { useUserStore } from '@/stores/user'

export const requireLoginAction = async (message = '注册后即可使用该功能') => {
  const userStore = useUserStore()
  if (userStore.isLoggedIn) return true

  try {
    await ElMessageBox.confirm(message, '需要注册', {
      confirmButtonText: '去注册',
      cancelButtonText: '先看看',
      type: 'info'
    })
    await router.push('/register')
  } catch {
    // 用户选择继续浏览，不打断当前页面。
  }

  return false
}
