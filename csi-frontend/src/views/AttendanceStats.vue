<template>
  <div class="attendance-page">
    <section class="role-hero">
      <div>
        <el-tag type="success">{{ roleTitle }}</el-tag>
        <h2>{{ pageTitle }}</h2>
        <p>{{ pageSubtitle }}</p>
      </div>
      <div class="hero-actions">
        <el-input
          v-if="isStudent"
          v-model="courseCode"
          placeholder="输入课程码加入课程"
          clearable
          class="course-code-input"
        />
        <el-button v-if="isStudent" type="primary" @click="handleJoinCourse">加入课程</el-button>
        <el-button type="primary" plain @click="router.push('/attendance/record')">{{ recordButtonText }}</el-button>
      </div>
    </section>

    <section class="metric-grid">
      <el-card v-for="item in metricCards" :key="item.label" shadow="never" class="metric-card">
        <div class="metric-label">{{ item.label }}</div>
        <div class="metric-value">{{ item.value }}</div>
        <div class="metric-desc">{{ item.desc }}</div>
      </el-card>
    </section>

    <el-card shadow="never" class="content-card">
      <template #header>
        <div class="card-header">
          <span>{{ courseSectionTitle }}</span>
          <el-input
            v-model="keyword"
            placeholder="搜索课程、课程码或学院"
            clearable
            class="search-input"
            @keyup.enter="loadCourses"
          />
        </div>
      </template>

      <el-table v-loading="loading" :data="courses" stripe>
        <el-table-column prop="courseName" label="课程名称" min-width="180" show-overflow-tooltip />
        <el-table-column prop="courseCode" label="课程代码" width="130" />
        <el-table-column prop="collegeName" label="所属学院" min-width="140" />
        <el-table-column prop="semester" label="学期" min-width="180" show-overflow-tooltip />
        <el-table-column label="任课教师" min-width="160">
          <template #default="{ row }">
            {{ teacherNames(row) }}
          </template>
        </el-table-column>
        <el-table-column prop="studentCount" label="学生人数" width="100" />
        <el-table-column prop="signCount" label="签到次数" width="100" />
        <el-table-column label="平均出勤率" width="120">
          <template #default="{ row }">{{ row.averageAttendanceRate || 0 }}%</template>
        </el-table-column>
        <el-table-column label="状态" width="100">
          <template #default="{ row }">
            <el-tag :type="row.status === 1 ? 'success' : 'info'">{{ row.statusName }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column v-if="isTeacher || isAdmin" label="操作" width="180" fixed="right">
          <template #default="{ row }">
            <el-button v-if="isTeacher" type="primary" link @click="handleCreateSession(row.id)">发起签到</el-button>
            <el-button type="primary" link @click="openRecords(row.id)">查看记录</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        v-model:current-page="pageNum"
        v-model:page-size="pageSize"
        :total="total"
        :page-sizes="[10, 20, 50]"
        background
        layout="total, sizes, prev, pager, next"
        class="pager"
        @size-change="handleSizeChange"
        @current-change="loadCourses"
      />
    </el-card>

    <el-card v-if="isStudent" shadow="never" class="content-card">
      <template #header>
        <div class="card-header">
          <span>立即签到</span>
          <el-tag type="success">{{ activeSessions.length }} 场开放</el-tag>
        </div>
      </template>
      <el-table :data="activeSessions" stripe>
        <el-table-column prop="courseName" label="课程名称" min-width="180" />
        <el-table-column prop="title" label="签到活动" min-width="180" />
        <el-table-column label="校验方式" width="140">
          <template #default="{ row }">{{ sessionModeName(row.mode) }}</template>
        </el-table-column>
        <el-table-column prop="location" label="签到地点" min-width="140" />
        <el-table-column label="开始时间" width="160">
          <template #default="{ row }">{{ formatDateTime(row.startTime) }}</template>
        </el-table-column>
        <el-table-column label="迟到截止" width="160">
          <template #default="{ row }">{{ formatDateTime(row.lateDeadline || row.endTime) }}</template>
        </el-table-column>
        <el-table-column label="状态" width="110">
          <template #default="{ row }">
            <el-tag type="success">{{ row.statusName || '进行中' }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="130">
          <template #default="{ row }">
            <el-button type="primary" link @click="handleSign(row.id)">签到</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script lang="ts" setup>
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  createAttendanceSession,
  getCourseAttendanceCourses,
  getCourseAttendanceOverview,
  getCourseAttendanceSessions,
  joinCourseByCode,
  signAttendanceSession,
  type CourseAttendanceCourse,
  type CourseAttendanceOverview,
  type CourseAttendanceSession
} from '@/api/courseAttendance'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()
const overview = ref<CourseAttendanceOverview>({ role: 'STUDENT' })
const courses = ref<CourseAttendanceCourse[]>([])
const activeSessions = ref<CourseAttendanceSession[]>([])
const loading = ref(false)
const pageNum = ref(1)
const pageSize = ref(10)
const total = ref(0)
const keyword = ref('')
const courseCode = ref('')

const isAdmin = computed(() => userStore.hasRole('ADMIN'))
const isTeacher = computed(() => !isAdmin.value && userStore.hasRole('TEACHER'))
const isStudent = computed(() => !isAdmin.value && !isTeacher.value)

const roleTitle = computed(() => {
  if (isAdmin.value) return '管理员端'
  if (isTeacher.value) return '教师端'
  return '学生端'
})

const pageTitle = computed(() => {
  if (isAdmin.value) return '课程签到治理'
  if (isTeacher.value) return '我的课程签到'
  return '我的课程'
})

const pageSubtitle = computed(() => {
  if (isAdmin.value) return '查看课程级统计，治理异常课程，不默认展示学生个人流水。'
  if (isTeacher.value) return '管理自己负责的课程，发起签到并处理学生申诉。'
  return '通过课程码加入课程，完成签到并查看自己的出勤情况。'
})

const courseSectionTitle = computed(() => {
  if (isAdmin.value) return '课程管理'
  if (isTeacher.value) return '我负责的课程'
  return '我加入的课程'
})

const recordButtonText = computed(() => {
  if (isAdmin.value) return '异常监控'
  if (isTeacher.value) return '签到记录'
  return '我的签到'
})

const metricCards = computed(() => {
  const data = overview.value
  if (isAdmin.value) {
    return [
      { label: '课程总数', value: data.courseTotal || 0, desc: '平台课程池' },
      { label: '启用课程', value: data.activeCourseTotal || 0, desc: '可进行签到' },
      { label: '任课教师', value: data.teacherTotal || 0, desc: '已分配教师' },
      { label: '平均出勤率', value: `${data.averageAttendanceRate || 0}%`, desc: '课程整体表现' },
      { label: '异常课程', value: data.abnormalCourseTotal || 0, desc: '低出勤关注' }
    ]
  }
  if (isTeacher.value) {
    return [
      { label: '负责课程', value: data.courseTotal || 0, desc: '主讲或协同课程' },
      { label: '选课学生', value: data.studentTotal || 0, desc: '课程内学生' },
      { label: '签到场次', value: data.sessionTotal || 0, desc: '已创建签到' },
      { label: '待处理申诉', value: data.pendingAppealTotal || 0, desc: '需要教师确认' },
      { label: '平均出勤率', value: `${data.averageAttendanceRate || 0}%`, desc: '所负责课程' }
    ]
  }
  return [
    { label: '我的课程', value: data.courseTotal || 0, desc: '已加入课程' },
    { label: '签到记录', value: data.recordTotal || 0, desc: '个人记录' },
    { label: '可签到场次', value: data.activeSessionTotal || 0, desc: '当前开放' },
    { label: '待处理申诉', value: data.pendingAppealTotal || 0, desc: '请假或补签' },
    { label: '个人出勤率', value: `${data.averageAttendanceRate || 0}%`, desc: '我的课程表现' }
  ]
})

onMounted(async () => {
  await Promise.all([loadOverview(), loadCourses(), loadActiveSessions()])
})

const loadOverview = async () => {
  const response = await getCourseAttendanceOverview()
  overview.value = response.data
}

const loadCourses = async () => {
  loading.value = true
  try {
    const response = await getCourseAttendanceCourses({
      pageNum: pageNum.value,
      pageSize: pageSize.value,
      keyword: keyword.value || undefined
    })
    courses.value = response.data.records
    total.value = response.data.total
  } catch (error) {
    ElMessage.error('课程数据加载失败')
  } finally {
    loading.value = false
  }
}

const loadActiveSessions = async () => {
  if (!isStudent.value) return
  const response = await getCourseAttendanceSessions({ pageNum: 1, pageSize: 20, activeOnly: true })
  activeSessions.value = response.data.records
}

const handleJoinCourse = async () => {
  if (!courseCode.value.trim()) {
    ElMessage.warning('请输入课程码')
    return
  }
  await joinCourseByCode(courseCode.value.trim())
  ElMessage.success('已加入课程')
  courseCode.value = ''
  await Promise.all([loadOverview(), loadCourses(), loadActiveSessions()])
}

const handleCreateSession = async (courseId: number | string) => {
  const now = new Date()
  const start = new Date(now.getTime() - 60 * 1000)
  const normalDeadline = new Date(now.getTime() + 10 * 60 * 1000)
  const lateDeadline = new Date(now.getTime() + 20 * 60 * 1000)
  const endTime = new Date(now.getTime() + 30 * 60 * 1000)
  const response = await createAttendanceSession({
    courseId,
    title: '课堂签到',
    sessionName: '课堂签到',
    mode: 'LOCATION_AND_CODE',
    location: '明德楼A203',
    locationName: '明德楼A203',
    latitude: 20.060021,
    longitude: 110.33119,
    allowedRadiusMeters: 100,
    requiredAccuracyMeters: 80,
    startTime: toBackendDateTime(start),
    normalDeadline: toBackendDateTime(normalDeadline),
    lateDeadline: toBackendDateTime(lateDeadline),
    endTime: toBackendDateTime(endTime),
    codeRefreshSeconds: 60,
    allowMakeup: true
  })
  const currentCode = response.data?.currentCode
  if (currentCode) {
    await ElMessageBox.alert(`本次签到码：${currentCode}，有效期约 60 秒。`, '签到已发起', {
      confirmButtonText: '知道了'
    })
  } else {
    ElMessage.success('签到已发起')
  }
  await loadOverview()
  await loadActiveSessions()
}

const handleSign = async (sessionId: number | string) => {
  const session = activeSessions.value.find((item) => String(item.id) === String(sessionId))
  if (!session) {
    ElMessage.warning('签到场次不存在，请刷新页面')
    return
  }

  const payload: {
    latitude?: number
    longitude?: number
    accuracy?: number
    dynamicCode?: string
    deviceFingerprint?: string
  } = {
    deviceFingerprint: buildDeviceFingerprint()
  }

  if (session.requiresLocation) {
    ElMessage.info('正在获取定位，请允许浏览器定位权限')
    try {
      const position = await getCurrentPosition()
      payload.latitude = position.coords.latitude
      payload.longitude = position.coords.longitude
      payload.accuracy = position.coords.accuracy
    } catch (error) {
      ElMessage.error('请开启浏览器定位权限后重试')
      return
    }
  }

  if (session.requiresCode) {
    try {
      const result = await ElMessageBox.prompt('请输入教师展示的动态签到码', '签到码校验', {
        confirmButtonText: '提交签到',
        cancelButtonText: '取消',
        inputPattern: /^\d{4,6}$/,
        inputErrorMessage: '签到码应为 4 到 6 位数字'
      })
      payload.dynamicCode = result.value
    } catch (error) {
      return
    }
  }

  const response = await signAttendanceSession(sessionId, payload)
  ElMessage.success(response.data?.statusName ? `签到完成：${response.data.statusName}` : '签到已提交')
  await Promise.all([loadOverview(), loadActiveSessions()])
}

const openRecords = (courseId: number | string) => {
  router.push({ path: '/attendance/record', query: { courseId } })
}

const handleSizeChange = () => {
  pageNum.value = 1
  loadCourses()
}

const teacherNames = (course: CourseAttendanceCourse) => {
  if (!course.teachers?.length) return '-'
  return course.teachers.map((item) => item.teacherName).join('、')
}

const formatDateTime = (value?: string) => {
  if (!value) return '-'
  return value.replace('T', ' ').slice(0, 16)
}

const sessionModeName = (mode?: string) => {
  const names: Record<string, string> = {
    LOCATION: '定位',
    CODE: '签到码',
    QR_CODE: '二维码',
    LOCATION_AND_CODE: '定位+签到码'
  }
  return names[mode || ''] || '定位+签到码'
}

const toBackendDateTime = (date: Date) => {
  const pad = (value: number) => String(value).padStart(2, '0')
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}:${pad(date.getSeconds())}`
}

const getCurrentPosition = () =>
  new Promise<GeolocationPosition>((resolve, reject) => {
    if (!navigator.geolocation) {
      reject(new Error('geolocation unsupported'))
      return
    }
    navigator.geolocation.getCurrentPosition(resolve, reject, {
      enableHighAccuracy: true,
      timeout: 10000,
      maximumAge: 0
    })
  })

const buildDeviceFingerprint = () => {
  return [
    navigator.userAgent,
    navigator.language,
    screen.width,
    screen.height,
    Intl.DateTimeFormat().resolvedOptions().timeZone
  ].join('|')
}
</script>

<style scoped>
.attendance-page {
  display: flex;
  flex-direction: column;
  gap: 18px;
}

.role-hero {
  align-items: center;
  background: var(--cs-color-surface);
  border: 1px solid var(--cs-color-border);
  border-radius: 20px;
  display: flex;
  justify-content: space-between;
  padding: 24px;
}

.role-hero h2 {
  color: var(--cs-color-text);
  font-size: 28px;
  margin: 12px 0 8px;
}

.role-hero p {
  color: var(--cs-color-muted);
  margin: 0;
}

.hero-actions {
  align-items: center;
  display: flex;
  gap: 10px;
}

.course-code-input {
  width: 220px;
}

.metric-grid {
  display: grid;
  gap: 14px;
  grid-template-columns: repeat(5, minmax(0, 1fr));
}

.metric-card {
  border-radius: 16px;
}

.metric-label,
.metric-desc {
  color: var(--cs-color-muted);
}

.metric-value {
  color: var(--cs-color-text);
  font-size: 28px;
  font-weight: 800;
  margin: 8px 0;
}

.content-card {
  border-radius: 18px;
}

.card-header {
  align-items: center;
  display: flex;
  justify-content: space-between;
}

.search-input {
  width: 280px;
}

.pager {
  justify-content: flex-end;
  margin-top: 16px;
}

@media (max-width: 1100px) {
  .metric-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .role-hero,
  .card-header,
  .hero-actions {
    align-items: stretch;
    flex-direction: column;
  }

  .course-code-input,
  .search-input {
    width: 100%;
  }
}
</style>
