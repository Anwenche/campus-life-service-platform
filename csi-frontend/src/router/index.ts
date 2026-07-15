import { createRouter, createWebHistory } from 'vue-router'
import { ElMessage } from 'element-plus'
import { useUserStore } from '@/stores/user'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'publicHome',
      component: () => import('../views/PublicHome.vue'),
      meta: { public: true },
    },
    {
      path: '/login',
      name: 'login',
      component: () => import('../views/Login.vue'),
      meta: { public: true },
    },
    {
      path: '/register',
      name: 'register',
      component: () => import('../views/Register.vue'),
      meta: { public: true },
    },
    {
      path: '/',
      name: 'Layout',
      component: () => import('../views/Layout.vue'),
      redirect: '/home',
      children: [
        {
          path: '/home',
          name: 'home',
          component: () => import('../views/Home.vue'),
          meta: { guestView: true },
        },
        {
          path: '/employee',
          name: 'employee',
          component: () => import('../views/Employee.vue'),
          meta: { requiresAdmin: true },
        },
        {
          path: '/department',
          name: 'department',
          component: () => import('../views/Department.vue'),
          meta: { requiresAdmin: true },
        },
        {
          path: '/attendance',
          name: 'attendance',
          component: () => import('../views/AttendanceStats.vue'),
          alias: [
            '/attendance/courses',
            '/attendance/sign',
            '/attendance/stats',
            '/attendance/admin-courses',
            '/attendance/teacher-assignment',
            '/attendance/overview'
          ],
          meta: { requiresAuth: true },
        },
        {
          path: '/attendance/record',
          name: 'attendanceRecord',
          component: () => import('../views/AttendanceRecord.vue'),
          alias: [
            '/attendance/my-records',
            '/attendance/appeals',
            '/attendance/students',
            '/attendance/teacher-records',
            '/attendance/abnormal'
          ],
          meta: { requiresAuth: true },
        },
        {
          path: '/notices',
          name: 'notices',
          component: () => import('../views/NoticeList.vue'),
          meta: { guestView: true },
        },
        {
          path: '/notices/create',
          name: 'noticeCreate',
          component: () => import('../views/NoticeForm.vue'),
          meta: { requiresAdmin: true },
        },
        {
          path: '/notices/:id/edit',
          name: 'noticeEdit',
          component: () => import('../views/NoticeForm.vue'),
          meta: { requiresAdmin: true },
        },
        {
          path: '/notices/:id',
          name: 'noticeDetail',
          component: () => import('../views/NoticeDetail.vue'),
          meta: { guestView: true },
        },
        {
          path: '/articles',
          name: 'articles',
          component: () => import('../views/ArticleList.vue'),
          meta: { guestView: true },
        },
        {
          path: '/articles/create',
          name: 'articleCreate',
          component: () => import('../views/ArticleEditor.vue'),
          meta: { requiresAuth: true },
        },
        {
          path: '/articles/:id/edit',
          name: 'articleEdit',
          component: () => import('../views/ArticleEditor.vue'),
          meta: { requiresAuth: true },
        },
        {
          path: '/articles/:id',
          name: 'articleDetail',
          component: () => import('../views/ArticleDetail.vue'),
          meta: { guestView: true },
        },
        {
          path: '/campus-services',
          name: 'campusServices',
          component: () => import('../views/CampusService.vue'),
          meta: { guestView: true },
        },
        {
          path: '/campus-services/:id',
          name: 'campusServiceDetail',
          component: () => import('../views/CampusServiceDetail.vue'),
          meta: { guestView: true },
        },
        {
          path: '/campus-orders',
          name: 'campusOrders',
          component: () => import('../views/CampusOrderList.vue'),
          meta: { requiresAuth: true },
        },
        {
          path: '/campus-addresses',
          name: 'campusAddresses',
          component: () => import('../views/CampusAddress.vue'),
          meta: { requiresAuth: true, permission: 'campus:address:manage' },
        },
        {
          path: '/permissions',
          name: 'permissions',
          component: () => import('../views/PermissionManage.vue'),
          meta: { permission: 'system:permission:view' },
        }
      ]
    },
  ],
})

// 全局前置守卫
router.beforeEach((to) => {
  const userStore = useUserStore()
  if (userStore.isLoggedIn) {
    if (to.path === '/') {
      return '/home'
    }
    if (to.path === '/login') {
      return '/home'
    }
    if (to.path === '/register') {
      return '/home'
    }
    if (to.meta.requiresAdmin && !userStore.isAdmin) {
      ElMessage.warning('没有权限访问')
      return '/home'
    }
    if (to.meta.permission && !userStore.hasPermission(String(to.meta.permission))) {
      ElMessage.warning('没有权限访问')
      return '/home'
    }
    return true
  }

  if (to.meta.public || to.meta.guestView) {
    return true
  }

  if (to.meta.requiresAuth || to.meta.requiresAdmin || to.meta.permission) {
    ElMessage.warning('注册后即可使用该功能')
    return '/register'
  }

  ElMessage.warning('注册后即可使用该功能')
  return '/register'
})

export default router
