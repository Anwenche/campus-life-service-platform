<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { attendanceApi } from '@/api/attendance'
import { useUserStore } from '@/stores/user'
import { ElMessage } from 'element-plus'
import { 
  Clock, 
  CheckCircle, 
  AlertCircle, 
  XCircle,
  Calendar,
  ArrowRight
} from 'lucide-vue-next'

const router = useRouter()
const userStore = useUserStore()

const currentMonthRecords = ref<any[]>([])
const todayRecord = ref<any>(null)
const stats = ref({
  normalDays: 0,
  lateDays: 0,
  earlyDays: 0,
  absentDays: 0,
  totalDays: 0
})

onMounted(async () => {
  await loadCurrentMonthRecords()
})

async function loadCurrentMonthRecords() {
  try {
    const records = await attendanceApi.getCurrentMonthRecords(userStore.user?.userId || 1)
    currentMonthRecords.value = records
    calculateStats()
    findTodayRecord()
  } catch (error) {
    ElMessage.error('加载失败')
  }
}

function calculateStats() {
  const today = new Date()
  console.log(today)
  const daysInMonth = new Date(today.getFullYear(), today.getMonth() + 1, 0).getDate()  
  console.log(daysInMonth)

  stats.value.totalDays = daysInMonth
  stats.value.normalDays = currentMonthRecords.value.filter(r => r.status === 1).length
  stats.value.lateDays = currentMonthRecords.value.filter(r => r.status === 2).length
  stats.value.earlyDays = currentMonthRecords.value.filter(r => r.status === 3).length
  stats.value.absentDays = daysInMonth - currentMonthRecords.value.filter(r => r.status !== 0).length
}

function findTodayRecord() {
  const today = new Date().toISOString().split('T')[0]
  todayRecord.value = currentMonthRecords.value.find(r => r.date === today)
}

async function handleCheckIn() {
  try {
    await attendanceApi.checkIn(userStore.user?.userId || 1)
    ElMessage.success('打卡成功')
    await loadCurrentMonthRecords()
  } catch (error) {
    ElMessage.error('打卡失败')
  }
}

async function handleCheckOut() {
  try {
    await attendanceApi.checkOut(userStore.user?.userId || 1)
    ElMessage.success('打卡成功')
    await loadCurrentMonthRecords()
  } catch (error) {
    ElMessage.error('打卡失败')
  }
}

function goToRecord() {
  router.push('/attendance/record')
}

const statusMap: Record<number, string> = {
  0: '缺勤',
  1: '正常',
  2: '迟到',
  3: '早退'
}

const statusClass: Record<number, string> = {
  0: 'bg-red-100 text-red-600',
  1: 'bg-green-100 text-green-600',
  2: 'bg-yellow-100 text-yellow-600',
  3: 'bg-orange-100 text-orange-600'
}

function getDayClass(day: number): string {
  const record = currentMonthRecords.value.find(r => 
    r.date.endsWith(`-${String(day).padStart(2, '0')}`)
  )
  if (!record) return 'bg-gray-100 text-gray-400'
  return statusClass[record.status] || 'bg-gray-100 text-gray-400'
}
</script>

<template>
  <div class="space-y-6">
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
      <div class="bg-white rounded-card shadow-card p-6">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-gray-500 text-sm">本月正常</p>
            <p class="text-2xl font-bold text-green-600 mt-2">{{ stats.normalDays }} 天</p>
          </div>
          <div class="w-12 h-12 bg-green-50 rounded-xl flex items-center justify-center">
            <CheckCircle class="w-6 h-6 text-green-500" />
          </div>
        </div>
      </div>

      <div class="bg-white rounded-card shadow-card p-6">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-gray-500 text-sm">本月迟到</p>
            <p class="text-2xl font-bold text-yellow-600 mt-2">{{ stats.lateDays }} 天</p>
          </div>
          <div class="w-12 h-12 bg-yellow-50 rounded-xl flex items-center justify-center">
            <AlertCircle class="w-6 h-6 text-yellow-500" />
          </div>
        </div>
      </div>

      <div class="bg-white rounded-card shadow-card p-6">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-gray-500 text-sm">本月早退</p>
            <p class="text-2xl font-bold text-orange-600 mt-2">{{ stats.earlyDays }} 天</p>
          </div>
          <div class="w-12 h-12 bg-orange-50 rounded-xl flex items-center justify-center">
            <Clock class="w-6 h-6 text-orange-500" />
          </div>
        </div>
      </div>

      <div class="bg-white rounded-card shadow-card p-6">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-gray-500 text-sm">本月缺勤</p>
            <p class="text-2xl font-bold text-red-600 mt-2">{{ stats.absentDays }} 天</p>
          </div>
          <div class="w-12 h-12 bg-red-50 rounded-xl flex items-center justify-center">
            <XCircle class="w-6 h-6 text-red-500" />
          </div>
        </div>
      </div>
    </div>

    <div class="bg-white rounded-card shadow-card p-6">
      <div class="flex items-center justify-between mb-6">
        <h2 class="text-lg font-semibold text-gray-800">今日打卡</h2>
        <button
          @click="goToRecord"
          class="flex items-center space-x-2 text-primary-500 hover:text-primary-600 transition-colors"
        >
          <span>查看考勤记录</span>
          <ArrowRight class="w-4 h-4" />
        </button>
      </div>

      <div class="flex items-center space-x-6">
        <div class="flex-1">
          <div class="flex items-center space-x-4 mb-4">
            <Calendar class="w-6 h-6 text-gray-400" />
            <span class="text-gray-600">{{ new Date().toLocaleDateString('zh-CN') }}</span>
          </div>

          <div v-if="todayRecord" class="space-y-4">
            <div class="flex items-center justify-between p-4 bg-gray-50 rounded-lg">
              <span class="text-gray-600">上班时间</span>
              <span class="font-medium text-gray-800">{{ todayRecord.checkIn?.slice(11, 16) || '-' }}</span>
            </div>
            <div class="flex items-center justify-between p-4 bg-gray-50 rounded-lg">
              <span class="text-gray-600">下班时间</span>
              <span class="font-medium text-gray-800">{{ todayRecord.checkOut?.slice(11, 16) || '-' }}</span>
            </div>
            <div class="flex items-center justify-between p-4 bg-gray-50 rounded-lg">
              <span class="text-gray-600">状态</span>
              <span :class="['px-3 py-1 rounded-full text-sm font-medium', statusClass[todayRecord.status]]">
                {{ statusMap[todayRecord.status] }}
              </span>
            </div>
          </div>

          <div v-else class="text-center py-8">
            <Clock class="w-12 h-12 text-gray-300 mx-auto mb-4" />
            <p class="text-gray-500">今日暂无打卡记录</p>
          </div>
        </div>

        <div class="flex flex-col space-y-4">
          <button
            v-if="!todayRecord || !todayRecord.checkIn"
            @click="handleCheckIn"
            class="px-8 py-4 bg-gradient-to-r from-green-500 to-green-600 text-white font-medium rounded-xl hover:from-green-600 hover:to-green-700 transition-all shadow-lg hover:shadow-xl"
          >
            打卡上班
          </button>
          <button
            v-if="todayRecord?.checkIn && !todayRecord?.checkOut"
            @click="handleCheckOut"
            class="px-8 py-4 bg-gradient-to-r from-blue-500 to-blue-600 text-white font-medium rounded-xl hover:from-blue-600 hover:to-blue-700 transition-all shadow-lg hover:shadow-xl"
          >
            打卡下班
          </button>
          <div v-if="todayRecord?.checkOut" class="px-8 py-4 bg-gray-100 text-gray-500 text-center rounded-xl">
            今日已完成打卡
          </div>
        </div>
      </div>
    </div>

    <div class="bg-white rounded-card shadow-card p-6">
      <h2 class="text-lg font-semibold text-gray-800 mb-4">本月考勤日历</h2>
      <div class="grid grid-cols-7 gap-2">
        <div v-for="day in 31" :key="day" class="relative">
          <div 
            v-if="day <= stats.totalDays"
            :class="[
              'aspect-square rounded-lg flex items-center justify-center text-sm font-medium transition-all',
              getDayClass(day)
            ]"
          >
            {{ day }}
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
