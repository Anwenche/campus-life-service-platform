<template>
  <div class="service-shell">
    <el-container class="shell-container">
      <el-aside :width="isCollapse ? '76px' : '238px'" class="shell-aside">
        <div class="brand" :class="{ collapsed: isCollapse }">
          <div class="brand-mark">校</div>
          <div v-if="!isCollapse" class="brand-copy">
            <strong>校园服务台</strong>
            <span>Campus Life Hub</span>
          </div>
        </div>

        <el-menu
          router
          :default-active="activePath"
          class="service-menu"
          :collapse="isCollapse"
          :collapse-transition="false"
        >
          <el-menu-item index="/home">
            <el-icon><House /></el-icon>
            <span>服务首页</span>
          </el-menu-item>
          <el-menu-item index="/campus-services">
            <el-icon><ShoppingBag /></el-icon>
            <span>校园服务</span>
          </el-menu-item>
          <el-menu-item index="/campus-orders">
            <el-icon><Tickets /></el-icon>
            <span>{{ canManageOrders ? '订单管理' : '我的订单' }}</span>
          </el-menu-item>
          <el-menu-item v-if="userStore.hasPermission('campus:address:manage')" index="/campus-addresses">
            <el-icon><Location /></el-icon>
            <span>常用地址</span>
          </el-menu-item>
          <el-menu-item index="/notices">
            <el-icon><Bell /></el-icon>
            <span>校园通告</span>
          </el-menu-item>
          <el-menu-item index="/articles">
            <el-icon><Document /></el-icon>
            <span>社区文章</span>
          </el-menu-item>

          <el-sub-menu index="attendance">
            <template #title>
              <el-icon><Clock /></el-icon>
              <span>{{ attendanceMenuTitle }}</span>
            </template>
            <el-menu-item v-for="item in attendanceMenuItems" :key="item.path" :index="item.path">
              <el-icon><Calendar /></el-icon>
              <template #title>{{ item.label }}</template>
            </el-menu-item>
          </el-sub-menu>

          <el-sub-menu v-if="hasManageMenu" index="manage">
            <template #title>
              <el-icon><Setting /></el-icon>
              <span>后台管理</span>
            </template>
            <el-menu-item v-if="userStore.isAdmin" index="/department">
              <el-icon><OfficeBuilding /></el-icon>
              <template #title>学院与组织</template>
            </el-menu-item>
            <el-menu-item v-if="userStore.isAdmin" index="/employee">
              <el-icon><User /></el-icon>
              <template #title>校园用户</template>
            </el-menu-item>
            <el-menu-item v-if="userStore.hasPermission('system:permission:view')" index="/permissions">
              <el-icon><Lock /></el-icon>
              <template #title>权限管理</template>
            </el-menu-item>
          </el-sub-menu>
        </el-menu>
      </el-aside>

      <el-container class="content-container">
        <el-header class="shell-header">
          <div class="header-left">
            <el-button class="fold-button" text @click="changeIcon">
              <el-icon>
                <component :is="isCollapse ? 'Expand' : 'Fold'"></component>
              </el-icon>
            </el-button>
            <div>
              <div class="page-name">{{ pageName }}</div>
              <div class="page-subtitle">处理校园服务、订单、内容与签到</div>
            </div>
          </div>
          <div class="header-right">
            <div class="user-card">
              <div class="avatar">{{ avatarText }}</div>
              <div class="user-copy">
                <span>{{ headerGreeting }}</span>
                <small>{{ headerRole }}</small>
              </div>
            </div>
            <template v-if="userStore.isLoggedIn">
              <el-button type="primary" plain @click="handleLogout">退出</el-button>
            </template>
            <template v-else>
              <el-button plain @click="router.push('/login')">登录</el-button>
              <el-button type="primary" @click="router.push('/register')">注册</el-button>
            </template>
          </div>
        </el-header>
        <el-main class="shell-main">
          <router-view />
        </el-main>
      </el-container>
    </el-container>
  </div>
</template>

<script lang="ts" setup>
import { computed, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useUserStore } from '@/stores/user'

const isCollapse = ref(false)
const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const activePath = computed(() => {
  if (route.path.startsWith('/campus-services/')) return '/campus-services'
  if (isTeacher.value && route.path === '/attendance/sign') return '/attendance/courses'
  if (isTeacher.value && route.path === '/attendance/students') return '/attendance/teacher-records'
  return route.path
})
const hasManageMenu = computed(() => userStore.isAdmin || userStore.hasPermission('system:permission:view'))
const canManageOrders = computed(() => userStore.hasPermission('campus:order:manage'))
const isTeacher = computed(() => !userStore.isAdmin && userStore.hasRole('TEACHER'))
const attendanceMenuTitle = computed(() => userStore.isAdmin ? '课程与签到' : '课堂签到')
const attendanceMenuItems = computed(() => {
  if (userStore.isAdmin) {
    return [
      { path: '/attendance/admin-courses', label: '课程管理' },
      { path: '/attendance/teacher-assignment', label: '教师分配' },
      { path: '/attendance/overview', label: '签到概览' },
      { path: '/attendance/abnormal', label: '异常监控' }
    ]
  }
  if (isTeacher.value) {
    return [
      { path: '/attendance/courses', label: '我的课程' },
      { path: '/attendance/teacher-records', label: '签到记录' },
      { path: '/attendance/stats', label: '出勤统计' },
      { path: '/attendance/appeals', label: '申诉处理' }
    ]
  }
  return [
    { path: '/attendance/courses', label: '我的课程' },
    { path: '/attendance/sign', label: '立即签到' },
    { path: '/attendance/my-records', label: '我的签到' },
    { path: '/attendance/appeals', label: '请假与申诉' }
  ]
})

const pageName = computed(() => {
  if (route.path.startsWith('/campus-services/')) return '服务详情'
  const pageTitleMap: Record<string, string> = {
    '/home': '校园工作台',
    '/campus-services': '服务大厅',
    '/campus-orders': canManageOrders.value ? '订单处理' : '我的订单',
    '/campus-addresses': '常用地址',
    '/notices': '校园通告',
    '/articles': '社区文章',
    '/attendance': userStore.isAdmin ? '课程签到治理' : isTeacher.value ? '教师课程签到' : '我的课程',
    '/attendance/record': userStore.isAdmin ? '异常监控' : isTeacher.value ? '课程签到记录' : '我的签到',
    '/attendance/courses': '我的课程',
    '/attendance/sign': isTeacher.value ? '我的课程' : '立即签到',
    '/attendance/my-records': '我的签到',
    '/attendance/appeals': isTeacher.value ? '申诉处理' : '请假与申诉',
    '/attendance/students': '签到记录',
    '/attendance/teacher-records': '签到记录',
    '/attendance/stats': '出勤统计',
    '/attendance/admin-courses': '课程管理',
    '/attendance/teacher-assignment': '教师分配',
    '/attendance/overview': '签到概览',
    '/attendance/abnormal': '异常监控',
    '/department': '学院与组织',
    '/employee': '校园用户',
    '/permissions': '权限管理'
  }
  return pageTitleMap[route.path] || '校园服务台'
})
const headerGreeting = computed(() => userStore.isLoggedIn
  ? `欢迎您，${userStore.user?.realName || userStore.username}`
  : '游客浏览')
const headerRole = computed(() => userStore.isLoggedIn
  ? (userStore.user?.position || (userStore.isAdmin ? '运营管理员' : '校园用户'))
  : '注册后可下单、签到和管理订单')
const avatarText = computed(() => (userStore.user?.realName || userStore.username || '游').slice(0, 1).toUpperCase())

const changeIcon = () => {
  isCollapse.value = !isCollapse.value
}

const handleLogout = () => {
  userStore.logout()
  router.replace('/login')
}
</script>

<style scoped>
.service-shell {
  background: var(--cs-color-bg);
  min-height: 100vh;
}

.shell-container {
  min-height: 100vh;
}

.shell-aside {
  background: #102f35;
  box-shadow: 8px 0 24px rgba(31, 52, 64, 0.1);
  color: #fff;
  transition: width 0.2s ease;
}

.brand {
  align-items: center;
  display: flex;
  gap: 12px;
  height: 86px;
  padding: 0 18px;
}

.brand.collapsed {
  justify-content: center;
  padding: 0;
}

.brand-mark {
  align-items: center;
  background: var(--cs-color-brand);
  border-radius: 18px;
  color: #fff;
  display: flex;
  flex: 0 0 44px;
  font-size: 20px;
  font-weight: 800;
  height: 44px;
  justify-content: center;
  width: 44px;
}

.brand-copy {
  display: flex;
  flex-direction: column;
  gap: 3px;
  min-width: 0;
}

.brand-copy strong {
  color: #fff;
  font-size: 18px;
  letter-spacing: 0;
}

.brand-copy span {
  color: rgba(255, 255, 255, 0.68);
  font-size: 12px;
}

.service-menu {
  --el-menu-active-color: #ffffff;
  --el-menu-bg-color: transparent;
  --el-menu-hover-bg-color: rgba(255, 255, 255, 0.1);
  --el-menu-text-color: rgba(255, 255, 255, 0.76);
  border-right: none;
  padding: 8px 10px 20px;
}

.service-menu :deep(.el-menu-item),
.service-menu :deep(.el-sub-menu__title) {
  border-radius: 12px;
  height: 46px;
  line-height: 46px;
  margin: 4px 0;
}

.service-menu :deep(.el-menu-item.is-active) {
  background: var(--cs-color-brand);
  box-shadow: 0 10px 20px rgba(31, 159, 122, 0.24);
}

.content-container {
  min-width: 0;
}

.shell-header {
  align-items: center;
  background: var(--cs-color-surface);
  border-bottom: 1px solid var(--cs-color-border);
  display: flex;
  height: 76px;
  justify-content: space-between;
  padding: 0 28px;
}

.header-left,
.header-right,
.user-card {
  align-items: center;
  display: flex;
}

.header-left {
  gap: 14px;
}

.fold-button {
  border-radius: 12px;
  color: var(--cs-color-text);
  font-size: 18px;
}

.page-name {
  color: var(--cs-color-text);
  font-size: 18px;
  font-weight: 700;
}

.page-subtitle {
  color: var(--cs-color-muted);
  font-size: 12px;
  margin-top: 3px;
}

.header-right {
  gap: 14px;
}

.user-card {
  background: var(--cs-color-surface-soft);
  border: 1px solid var(--cs-color-border);
  border-radius: 16px;
  gap: 10px;
  padding: 8px 12px;
}

.avatar {
  align-items: center;
  background: var(--cs-color-brand);
  border-radius: 50%;
  color: #fff;
  display: flex;
  font-weight: 700;
  height: 34px;
  justify-content: center;
  width: 34px;
}

.user-copy {
  display: flex;
  flex-direction: column;
}

.user-copy span {
  color: var(--cs-color-text);
  font-size: 14px;
  font-weight: 600;
}

.user-copy small {
  color: var(--cs-color-muted);
  font-size: 12px;
  margin-top: 2px;
}

.shell-main {
  padding: 24px 28px 36px;
}

@media (max-width: 900px) {
  .shell-aside {
    width: 76px !important;
  }

  .brand-copy,
  .page-subtitle,
  .user-copy small {
    display: none;
  }

  .shell-header {
    padding: 0 16px;
  }

  .shell-main {
    padding: 16px;
  }
}
</style>
