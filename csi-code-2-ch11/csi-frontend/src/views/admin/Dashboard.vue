<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { employeeApi } from '@/api/employee'

import { noticeApi } from '@/api/notice'
import { articleApi } from '@/api/article'
import { 
  Users, 
  Clock, 
  Bell, 
  FileText,
  TrendingUp,
  ArrowUpRight,
  Heart,
  Eye as EyeIcon,
  Image as ImageIcon
} from 'lucide-vue-next'

const stats = ref({
  employeeCount: 0,
  attendanceRate: 0,
  noticeCount: 0,
  articleCount: 0
})

const recentNotices = ref<any[]>([])
const hotArticles = ref<any[]>([])


onMounted(async () => {
  await loadStats()
  await loadRecentNotices()
  await loadHotArticles()
})

async function loadStats() {
  try {
    const [employees, notices, articles] = await Promise.all([
      employeeApi.listAll(),
      noticeApi.getLatestNotices(100),
      articleApi.getHotArticles(100)
    ])
    
    stats.value.employeeCount = employees.length
    stats.value.noticeCount = notices.length
    stats.value.articleCount = articles.length
    stats.value.attendanceRate = 95.5
  } catch (error) {
    console.error('Failed to load stats:', error)
  }
}

async function loadRecentNotices() {
  try {
    recentNotices.value = await noticeApi.getLatestNotices(5)
  } catch (error) {
    console.error('Failed to load notices:', error)
  }
}

async function loadHotArticles() {
  try {
    hotArticles.value = await articleApi.getHotArticles(5)
  } catch (error) {
    console.error('Failed to load articles:', error)
  }
}

const statCards = [
  { 
    title: '员工总数', 
    icon: Users, 
    color: 'from-blue-500 to-blue-600',
    bgColor: 'bg-blue-50'
  },
  { 
    title: '考勤率', 
    icon: Clock, 
    color: 'from-green-500 to-green-600',
    bgColor: 'bg-green-50'
  },
  { 
    title: '通知公告', 
    icon: Bell, 
    color: 'from-purple-500 to-purple-600',
    bgColor: 'bg-purple-50'
  },
  { 
    title: '社区文章', 
    icon: FileText, 
    color: 'from-orange-500 to-orange-600',
    bgColor: 'bg-orange-50'
  }
]
</script>

<template>
  <div class="space-y-6">
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
      <div
        v-for="(card, index) in statCards"
        :key="card.title"
        class="bg-white rounded-card shadow-card p-6 hover:shadow-card-hover transition-all duration-300 transform hover:-translate-y-1"
      >
        <div class="flex items-center justify-between">
          <div>
            <p class="text-gray-500 text-sm font-medium">{{ card.title }}</p>
            <p class="text-2xl font-bold text-gray-800 mt-2">
              {{ index === 0 ? stats.employeeCount : index === 1 ? stats.attendanceRate + '%' : index === 2 ? stats.noticeCount : stats.articleCount }}
            </p>
          </div>
          <div :class="['w-12 h-12 rounded-xl flex items-center justify-center', card.bgColor]">
            <component :is="card.icon" :class="['w-6 h-6', index === 0 ? 'text-blue-500' : index === 1 ? 'text-green-500' : index === 2 ? 'text-purple-500' : 'text-orange-500']" />
          </div>
        </div>
        <div class="mt-4 flex items-center text-sm">
          <TrendingUp class="w-4 h-4 text-green-500 mr-1" />
          <span class="text-green-500">较上月增长 12%</span>
        </div>
      </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <div class="bg-white rounded-card shadow-card p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4 flex items-center"><Bell class="w-5 h-5 mr-2 text-purple-500" />最新通知</h2>
        <div class="space-y-4">
          <div
            v-for="notice in recentNotices"
            :key="notice.id"
            class="flex items-start space-x-3 p-3 rounded-lg hover:bg-gray-50 transition-colors cursor-pointer"
          >
            <div :class="[
              'w-2 h-2 rounded-full mt-2 flex-shrink-0',
              notice.priority === 3 ? 'bg-red-500' : notice.priority === 2 ? 'bg-yellow-500' : 'bg-green-500'
            ]"></div>
            <div class="flex-1 min-w-0">
              <p class="font-medium text-gray-800 truncate">{{ notice.title }}</p>
              <p class="text-sm text-gray-500 mt-1">{{ notice.authorName }} · {{ notice.publishTime?.slice(0, 10) }}</p>
            </div>
            <ArrowUpRight class="w-4 h-4 text-gray-400" />
          </div>
        </div>
      </div>

      <div class="bg-white rounded-card shadow-card p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4 flex items-center"><FileText class="w-5 h-5 mr-2 text-orange-500" />热门文章</h2>
        <div class="space-y-4">
          <div
            v-for="article in hotArticles"
            :key="article.id"
            class="flex items-start space-x-4 p-3 rounded-lg hover:bg-gray-50 transition-colors cursor-pointer"
          >
            <div class="w-16 h-16 rounded-lg bg-gray-100 flex items-center justify-center flex-shrink-0 overflow-hidden">
              <img 
                v-if="article.coverImage && article.coverImage.trim()"
                :src="article.coverImage" 
                :alt="article.title"
                class="w-full h-full object-cover"
              />
              <ImageIcon v-else class="w-8 h-8 text-gray-400" />
            </div>
            <div class="flex-1 min-w-0">
              <p class="font-medium text-gray-800 truncate text-base">{{ article.title }}</p>
              <p class="text-xs text-gray-400 mt-1 truncate">{{ article.categoryName }}</p>
              <div class="flex items-center space-x-3 mt-2 text-sm text-gray-500">
                <span>{{ article.authorName }}</span>
                <span class="flex items-center space-x-1"><EyeIcon class="w-3 h-3" /><span>{{ article.viewCount }}</span></span>
                <span class="flex items-center space-x-1"><Heart class="w-3 h-3" /><span>{{ article.likeCount }}</span></span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
