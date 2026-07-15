<template>
  <div class="record-page">
    <el-card shadow="never" class="toolbar-card">
      <div class="toolbar">
        <el-select
          v-if="!isStudent"
          v-model="courseId"
          clearable
          filterable
          placeholder="请选择课程"
          class="course-select"
          @change="handleSearch"
        >
          <el-option
            v-for="course in courseOptions"
            :key="course.id"
            :label="`${course.courseName}（${course.courseCode}）`"
            :value="course.id"
          />
        </el-select>
        <el-input v-model="keyword" placeholder="搜索课程名称或课程码" clearable class="keyword-input" @keyup.enter="loadCourses" />
        <el-button type="primary" @click="handleSearch">查询记录</el-button>
        <el-button plain @click="router.push('/attendance')">返回课程</el-button>
      </div>
      <el-alert
        v-if="isAdmin && !courseId"
        type="info"
        show-icon
        title="管理员默认查看课程级治理数据；如需查看学生明细，请先选择课程。"
        :closable="false"
      />
    </el-card>

    <el-card shadow="never" class="record-card">
      <template #header>
        <div class="card-header">
          <span>{{ tableTitle }}</span>
          <el-tag>{{ roleLabel }}</el-tag>
        </div>
      </template>

      <el-table v-loading="loading" :data="records" stripe>
        <el-table-column prop="courseName" label="课程名称" min-width="180" show-overflow-tooltip />
        <el-table-column prop="courseCode" label="课程代码" width="130" />
        <el-table-column prop="sessionName" label="签到活动" min-width="170" show-overflow-tooltip />
        <el-table-column prop="location" label="签到地点" min-width="130" show-overflow-tooltip />
        <el-table-column v-if="!isStudent" prop="studentName" label="签到人" width="120" />
        <el-table-column v-if="!isStudent" prop="account" label="账号" width="120" />
        <el-table-column v-if="!isStudent" prop="collegeName" label="所属学院" min-width="130" />
        <el-table-column prop="identity" label="身份/专业" min-width="130" />
        <el-table-column label="签到时间" width="150">
          <template #default="{ row }">{{ formatDateTime(row.signInTime) }}</template>
        </el-table-column>
        <el-table-column label="签退时间" width="150">
          <template #default="{ row }">{{ formatDateTime(row.signOutTime) }}</template>
        </el-table-column>
        <el-table-column label="状态" width="120">
          <template #default="{ row }">
            <el-tag :type="statusType(row.status)">{{ row.statusName }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="remark" label="备注" min-width="150" show-overflow-tooltip />
        <el-table-column label="操作" width="180" fixed="right">
          <template #default="{ row }">
            <el-button v-if="isStudent" type="primary" link @click="openAppeal(row)">请假/申诉</el-button>
            <el-button v-if="!isStudent" type="primary" link @click="openEdit(row)">修正记录</el-button>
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
        @current-change="loadRecords"
      />
    </el-card>

    <el-dialog v-model="appealVisible" title="提交请假与签到申诉" width="520px">
      <el-form label-width="90px">
        <el-form-item label="课程">
          <span>{{ currentRecord?.courseName }}</span>
        </el-form-item>
        <el-form-item label="原因">
          <el-input v-model="appealForm.reason" type="textarea" :rows="4" placeholder="说明请假、补签或申诉原因" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="appealVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSubmitAppeal">提交</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="editVisible" title="修正签到记录" width="520px">
      <el-form label-width="90px">
        <el-form-item label="签到人">
          <span>{{ currentRecord?.studentName }}</span>
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="editForm.status" placeholder="请选择状态">
            <el-option label="正常" value="PRESENT" />
            <el-option label="迟到" value="LATE" />
            <el-option label="缺勤" value="ABSENT" />
            <el-option label="请假" value="LEAVE" />
            <el-option label="申诉通过" value="EXCUSED" />
            <el-option label="待审核" value="PENDING_REVIEW" />
          </el-select>
        </el-form-item>
        <el-form-item label="备注">
          <el-input v-model="editForm.remark" />
        </el-form-item>
        <el-form-item label="修改原因" required>
          <el-input v-model="editForm.reason" type="textarea" :rows="3" placeholder="管理员修改必须填写原因，教师建议填写处理说明" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="editVisible = false">取消</el-button>
        <el-button type="primary" @click="handleUpdateRecord">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script lang="ts" setup>
import { computed, onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  getCourseAttendanceCourses,
  getCourseAttendanceRecords,
  submitAttendanceAppeal,
  updateCourseAttendanceRecord,
  type CourseAttendanceCourse,
  type CourseAttendanceRecord,
  type CourseAttendanceStatus
} from '@/api/courseAttendance'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const records = ref<CourseAttendanceRecord[]>([])
const courseOptions = ref<CourseAttendanceCourse[]>([])
const loading = ref(false)
const pageNum = ref(1)
const pageSize = ref(10)
const total = ref(0)
const courseId = ref<number | string | undefined>(route.query.courseId as string | undefined)
const keyword = ref('')
const appealVisible = ref(false)
const editVisible = ref(false)
const currentRecord = ref<CourseAttendanceRecord | null>(null)
const appealForm = ref({ reason: '' })
const editForm = ref<{ status: CourseAttendanceStatus; remark: string; reason: string }>({
  status: 'PRESENT',
  remark: '',
  reason: ''
})

const isAdmin = computed(() => userStore.hasRole('ADMIN'))
const isTeacher = computed(() => !isAdmin.value && userStore.hasRole('TEACHER'))
const isStudent = computed(() => !isAdmin.value && !isTeacher.value)
const roleLabel = computed(() => (isAdmin.value ? '管理员课程明细' : isTeacher.value ? '教师课程范围' : '学生个人记录'))
const tableTitle = computed(() => (isStudent.value ? '我的签到记录' : '课程签到记录'))

onMounted(async () => {
  await loadCourses()
  await loadRecords()
})

const loadCourses = async () => {
  const response = await getCourseAttendanceCourses({
    pageNum: 1,
    pageSize: 100,
    keyword: keyword.value || undefined
  })
  courseOptions.value = response.data.records
}

const loadRecords = async () => {
  if (isAdmin.value && !courseId.value) {
    records.value = []
    total.value = 0
    return
  }
  loading.value = true
  try {
    const response = await getCourseAttendanceRecords({
      pageNum: pageNum.value,
      pageSize: pageSize.value,
      courseId: courseId.value
    })
    records.value = response.data.records
    total.value = response.data.total
  } catch (error) {
    ElMessage.error('签到记录加载失败')
  } finally {
    loading.value = false
  }
}

const handleSearch = async () => {
  pageNum.value = 1
  await loadCourses()
  await loadRecords()
}

const handleSizeChange = () => {
  pageNum.value = 1
  loadRecords()
}

const openAppeal = (record: CourseAttendanceRecord) => {
  currentRecord.value = record
  appealForm.value.reason = ''
  appealVisible.value = true
}

const handleSubmitAppeal = async () => {
  if (!currentRecord.value) return
  if (!appealForm.value.reason.trim()) {
    ElMessage.warning('请填写申诉原因')
    return
  }
  await submitAttendanceAppeal(currentRecord.value.id, { reason: appealForm.value.reason.trim() })
  ElMessage.success('申诉已提交')
  appealVisible.value = false
}

const openEdit = (record: CourseAttendanceRecord) => {
  currentRecord.value = record
  editForm.value = {
    status: record.status,
    remark: record.remark || '',
    reason: ''
  }
  editVisible.value = true
}

const handleUpdateRecord = async () => {
  if (!currentRecord.value) return
  if (!editForm.value.reason.trim()) {
    ElMessage.warning('请填写修改原因')
    return
  }
  await updateCourseAttendanceRecord(currentRecord.value.id, {
    status: editForm.value.status,
    remark: editForm.value.remark,
    reason: editForm.value.reason.trim()
  })
  ElMessage.success('签到记录已更新')
  editVisible.value = false
  await loadRecords()
}

const formatDateTime = (value?: string) => {
  if (!value) return '-'
  return value.replace('T', ' ').slice(0, 16)
}

const statusType = (status: CourseAttendanceStatus) => {
  const typeMap: Record<CourseAttendanceStatus, 'success' | 'warning' | 'danger' | 'info' | 'primary'> = {
    PRESENT: 'success',
    LATE: 'warning',
    ABSENT: 'danger',
    LEAVE: 'info',
    EXCUSED: 'primary',
    PENDING_REVIEW: 'info'
  }
  return typeMap[status] || 'info'
}
</script>

<style scoped>
.record-page {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.toolbar-card,
.record-card {
  border-radius: 18px;
}

.toolbar {
  align-items: center;
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-bottom: 12px;
}

.course-select {
  width: 320px;
}

.keyword-input {
  width: 260px;
}

.card-header {
  align-items: center;
  display: flex;
  justify-content: space-between;
}

.pager {
  justify-content: flex-end;
  margin-top: 16px;
}
</style>
