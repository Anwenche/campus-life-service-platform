<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { 
  Home, 
  Users, 
  Clock, 
  Bell, 
  FileText, 
  Menu, 
  X,
  User as UserIcon,
  LogOut
} from 'lucide-vue-next'

const router = useRouter()
const userStore = useUserStore()

const sidebarOpen = ref(true)
const activeMenu = ref('Dashboard')

const menuItems = [
  { name: 'Dashboard', icon: Home, path: '/dashboard', requiresAdmin: false },
  { name: '员工管理', icon: Users, path: '/employees', requiresAdmin: true },
  { name: '考勤管理', icon: Clock, path: '/attendance', requiresAdmin: false },
  { name: '通知公告', icon: Bell, path: '/notices', requiresAdmin: true },
  { name: '社区文章', icon: FileText, path: '/articles', requiresAdmin: false }
]

const filteredMenuItems = () => {
  const isAdmin = userStore.user?.isAdmin || false
  if (isAdmin) {
    return menuItems
  }
  return menuItems.filter(item => !item.requiresAdmin)
}

function handleLogout() {
  userStore.logout()
  localStorage.clear()
  router.push('/login')
  window.location.reload()
}

function setActiveMenu(name: string) {
  activeMenu.value = name
}
</script>

<template>
  <div class="min-h-screen bg-gray-50 flex">
    <aside 
      :class="[
        'bg-white shadow-card transition-all duration-300 flex flex-col',
        sidebarOpen ? 'w-64' : 'w-16'
      ]"
    >
      <div class="p-4 border-b border-gray-100 flex items-center justify-between">
        <div v-if="sidebarOpen" class="flex items-center space-x-3">
          <div class="w-8 h-8 bg-gradient-to-br from-primary-500 to-cyan-500 rounded-lg flex items-center justify-center">
            <UserIcon class="w-5 h-5 text-white" />
          </div>
          <span class="font-bold text-gray-800">CSI员工之家</span>
        </div>
        <div v-else class="w-8 h-8 bg-gradient-to-br from-primary-500 to-cyan-500 rounded-lg flex items-center justify-center mx-auto">
          <UserIcon class="w-5 h-5 text-white" />
        </div>
      </div>

      <nav class="flex-1 p-4 space-y-2">
        <button
          v-for="item in filteredMenuItems()"
          :key="item.name"
          @click="setActiveMenu(item.name); router.push(item.path)"
          :class="[
            'w-full flex items-center space-x-3 px-4 py-3 rounded-lg transition-all duration-200',
            activeMenu === item.name 
              ? 'bg-gradient-to-r from-primary-500 to-cyan-500 text-white shadow-lg' 
              : 'text-gray-600 hover:bg-gray-100 hover:text-gray-800'
          ]"
        >
          <component :is="item.icon" class="w-5 h-5 flex-shrink-0" />
          <span v-if="sidebarOpen" class="font-medium">{{ item.name }}</span>
        </button>
      </nav>

      <div class="p-4 border-t border-gray-100">
        <button
          @click="sidebarOpen = !sidebarOpen"
          class="w-full flex items-center justify-center p-2 text-gray-500 hover:text-gray-700 hover:bg-gray-100 rounded-lg transition-colors"
        >
          <Menu v-if="!sidebarOpen" class="w-5 h-5" />
          <X v-else class="w-5 h-5" />
        </button>
      </div>
    </aside>

    <main class="flex-1 flex flex-col overflow-hidden">
      <header class="bg-white shadow-sm px-6 py-4 flex items-center justify-between">
        <div class="flex items-center space-x-4">
          <button
            @click="sidebarOpen = !sidebarOpen"
            class="p-2 text-gray-500 hover:text-gray-700 hover:bg-gray-100 rounded-lg transition-colors lg:hidden"
          >
            <Menu class="w-5 h-5" />
          </button>
          <h1 class="text-xl font-semibold text-gray-800">{{ activeMenu }}</h1>
        </div>

        <div class="flex items-center space-x-4">
          <div class="hidden md:flex items-center space-x-3">
            <img 
              :src="userStore.user?.avatar || 'https://api.dicebear.com/7.x/avataaars/svg?seed=1'" 
              :alt="userStore.user?.realName"
              class="w-8 h-8 rounded-full object-cover bg-gray-200"
            />
            <div>
              <p class="text-sm font-medium text-gray-800">{{ userStore.user?.realName }}</p>
              <p class="text-xs text-gray-500">{{ userStore.user?.position }}</p>
            </div>
          </div>
          <button
            @click="handleLogout"
            class="flex items-center space-x-2 px-4 py-2 text-gray-600 hover:text-red-500 hover:bg-red-50 rounded-lg transition-colors"
          >
            <LogOut class="w-4 h-4" />
            <span class="hidden sm:inline">退出登录</span>
          </button>
        </div>
      </header>

      <div class="flex-1 overflow-auto p-6">
        <RouterView />
      </div>
    </main>
  </div>
</template>
