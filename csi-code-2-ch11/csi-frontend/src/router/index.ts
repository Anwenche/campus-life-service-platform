import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '@/stores/user'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    {
      path: '/login',
      name: 'Login',
      component: () => import('@/views/auth/Login.vue')
    },
    {
      path: '/',
      name: 'Home',
      component: () => import('@/layouts/DefaultLayout.vue'),
      redirect: '/dashboard',
      children: [
        {
          path: '/dashboard',
          name: 'Dashboard',
          component: () => import('@/views/admin/Dashboard.vue')
        },
        {
          path: '/employees',
          name: 'EmployeeList',
          component: () => import('@/views/admin/employee/EmployeeList.vue'),
          meta: { requiresAdmin: true }
        },
        {
          path: '/employees/create',
          name: 'EmployeeCreate',
          component: () => import('@/views/admin/employee/EmployeeForm.vue'),
          meta: { requiresAdmin: true }
        },
        {
          path: '/employees/:id/edit',
          name: 'EmployeeEdit',
          component: () => import('@/views/admin/employee/EmployeeForm.vue'),
          meta: { requiresAdmin: true }
        },
        {
          path: '/attendance',
          name: 'Attendance',
          component: () => import('@/views/admin/attendance/AttendanceStats.vue')
        },
        {
          path: '/attendance/record',
          name: 'AttendanceRecord',
          component: () => import('@/views/admin/attendance/AttendanceRecord.vue')
        },
        {
          path: '/notices',
          name: 'NoticeList',
          component: () => import('@/views/admin/notice/NoticeList.vue'),
          meta: { requiresAdmin: true }
        },
        {
          path: '/notices/create',
          name: 'NoticeCreate',
          component: () => import('@/views/admin/notice/NoticeForm.vue'),
          meta: { requiresAdmin: true }
        },
        {
          path: '/notices/:id/edit',
          name: 'NoticeEdit',
          component: () => import('@/views/admin/notice/NoticeForm.vue'),
          meta: { requiresAdmin: true }
        },
        {
          path: '/articles',
          name: 'ArticleList',
          component: () => import('@/views/admin/article/ArticleList.vue')
        },
        {
          path: '/articles/create',
          name: 'ArticleCreate',
          component: () => import('@/views/admin/article/ArticleEditor.vue')
        },
        {
          path: '/articles/:id/edit',
          name: 'ArticleEdit',
          component: () => import('@/views/admin/article/ArticleEditor.vue')
        },
        {
          path: '/articles/:id/detail',
          name: 'ArticleDetail',
          component: () => import('@/views/admin/article/ArticleDetail.vue')
        }
      ]
    }
  ]
})

router.beforeEach((to, _from, next) => {
  const userStore = useUserStore()
  
  if (to.path !== '/login' && !userStore.isLoggedIn) {
    next('/login')
  } else if (to.path === '/login' && userStore.isLoggedIn) {
    next('/dashboard')
  } else if (to.meta.requiresAdmin && !userStore.user?.isAdmin) {
    next('/dashboard')
  } else {
    next()
  }
})

export default router