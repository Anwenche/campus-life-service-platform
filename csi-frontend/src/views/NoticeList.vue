<template>
  <div class="notice-page">
    <el-card>
      <template #header>
        <div class="page-header">
          <div>
            <h2>通知公告</h2>
            <p>查看校园通知、公告和新闻动态</p>
          </div>
          <el-button v-if="userStore.isAdmin" type="primary" @click="router.push('/notices/create')">
            新增通知
          </el-button>
        </div>
      </template>

      <div class="toolbar">
        <el-select v-model="query.type" clearable placeholder="全部类型" style="width: 160px" @change="loadData">
          <el-option label="通知" :value="1" />
          <el-option label="公告" :value="2" />
          <el-option label="新闻" :value="3" />
        </el-select>
      </div>

      <el-table :data="tableData" v-loading="loading" style="width: 100%">
        <el-table-column label="标题" min-width="220" show-overflow-tooltip>
          <template #default="{ row }">
            <el-button link type="primary" @click="router.push(`/notices/${row.id}`)">{{ row.title }}</el-button>
          </template>
        </el-table-column>
        <el-table-column label="类型" width="90">
          <template #default="{ row }">
            <el-tag>{{ row.typeName }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="优先级" width="100">
          <template #default="{ row }">
            <el-tag :type="priorityType(row.priority)">{{ row.priorityName }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="authorName" label="发布人" width="110" />
        <el-table-column label="发布时间" width="160">
          <template #default="{ row }">{{ formatDate(row.publishTime) }}</template>
        </el-table-column>
        <el-table-column prop="viewCount" label="浏览" width="80" />
        <el-table-column label="状态" width="90">
          <template #default="{ row }">
            <el-tag :type="row.status === 1 ? 'success' : 'info'">{{ row.statusName }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column v-if="userStore.isAdmin" label="操作" width="210" fixed="right">
          <template #default="{ row }">
            <el-button link type="primary" @click="router.push(`/notices/${row.id}/edit`)">编辑</el-button>
            <el-button v-if="row.status !== 1" link type="success" @click="handlePublish(row.id)">发布</el-button>
            <el-button link type="danger" @click="handleDelete(row.id)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        v-model:current-page="query.pageNum"
        v-model:page-size="query.pageSize"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        class="pagination"
        @size-change="loadData"
        @current-change="loadData"
      />
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { deleteNotice, getNoticePage, publishNotice, type Notice } from '@/api/notice'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()
const loading = ref(false)
const tableData = ref<Notice[]>([])
const total = ref(0)
const query = reactive({
  pageNum: 1,
  pageSize: 10,
  type: undefined as number | undefined
})

const loadData = async () => {
  loading.value = true
  try {
    const response = await getNoticePage(query)
    tableData.value = response.data.records
    total.value = response.data.total
  } finally {
    loading.value = false
  }
}

const handlePublish = async (id: number | string) => {
  await publishNotice(id)
  ElMessage.success('发布成功')
  await loadData()
}

const handleDelete = async (id: number | string) => {
  await ElMessageBox.confirm('确定删除这条通知吗？', '提示', { type: 'warning' })
  await deleteNotice(id)
  ElMessage.success('删除成功')
  await loadData()
}

const formatDate = (value?: string) => value ? value.replace('T', ' ').slice(0, 16) : '-'

const priorityType = (priority?: number) => {
  if (priority === 3) return 'danger'
  if (priority === 2) return 'warning'
  return 'success'
}

onMounted(loadData)
</script>

<style scoped>
.page-header {
  align-items: center;
  display: flex;
  justify-content: space-between;
}

.page-header h2 {
  font-size: 20px;
  margin: 0;
}

.page-header p {
  color: #909399;
  margin: 6px 0 0;
}

.toolbar {
  margin-bottom: 16px;
}

.pagination {
  justify-content: flex-end;
  margin-top: 16px;
}

/* v4 interaction polish */
.card, .service-card { transition: transform .2s ease, box-shadow .2s ease; }
.card:hover, .service-card:hover { transform: translateY(-3px); }
.empty-tip { padding: 40px; text-align:center; }
</style>
