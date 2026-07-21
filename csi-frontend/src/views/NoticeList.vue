<template>
  <div class="notice-page">
    <el-card class="notice-shell" shadow="never">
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

      <div class="toolbar-panel">
        <div class="toolbar-copy">
          <span class="toolbar-title">公告筛选</span>
          <span class="toolbar-tip">按内容类型快速查找校园动态</span>
        </div>
        <div class="toolbar">
        <el-select v-model="query.type" clearable placeholder="全部类型" style="width: 160px" @change="loadData">
          <el-option label="通知" :value="1" />
          <el-option label="公告" :value="2" />
          <el-option label="新闻" :value="3" />
        </el-select>
        </div>
      </div>

      <el-empty v-if="!loading && tableData.length === 0" description="暂无符合条件的通知公告" />
      <el-table v-else :data="tableData" v-loading="loading" style="width: 100%">
        <el-table-column label="标题" min-width="220" show-overflow-tooltip>
          <template #default="{ row }">
            <button class="notice-title" type="button" @click="router.push(`/notices/${row.id}`)">
              <span v-if="row.priority === 3" class="important-dot" aria-hidden="true"></span>
              {{ row.title }}
            </button>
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
.notice-page {
  min-width: 0;
}

.notice-shell {
  border: 1px solid #e7edf3;
  border-radius: 18px;
}

.notice-shell :deep(.el-card__header) {
  background: linear-gradient(135deg, #f7fbff 0%, #ffffff 70%);
  border-bottom: 1px solid #edf1f5;
  padding: 24px 26px;
}

.notice-shell :deep(.el-card__body) {
  padding: 22px 26px 26px;
}

.page-header {
  align-items: center;
  display: flex;
  gap: 20px;
  justify-content: space-between;
}

.page-header h2 {
  color: #243442;
  font-size: 24px;
  letter-spacing: .02em;
  margin: 0;
}

.page-header p {
  color: #7b8995;
  margin: 7px 0 0;
}

.page-header :deep(.el-button) {
  border-radius: 10px;
  min-height: 38px;
  padding-inline: 18px;
}

.toolbar-panel {
  align-items: center;
  background: #f8fafc;
  border: 1px solid #e9eef3;
  border-radius: 14px;
  display: flex;
  gap: 20px;
  justify-content: space-between;
  margin-bottom: 18px;
  padding: 14px 16px;
}

.toolbar-copy {
  display: flex;
  flex-direction: column;
  gap: 3px;
}

.toolbar-title {
  color: #334553;
  font-size: 14px;
  font-weight: 700;
}

.toolbar-tip {
  color: #8b98a3;
  font-size: 12px;
}

.toolbar {
  flex: 0 0 auto;
}

.notice-shell :deep(.el-table) {
  border-radius: 12px;
  overflow: hidden;
}

.notice-shell :deep(.el-table th.el-table__cell) {
  background: #f5f8fb;
  color: #5d6b76;
  font-weight: 700;
}

.notice-shell :deep(.el-table__row) {
  transition: background-color 160ms ease, transform 160ms ease;
}

.notice-shell :deep(.el-table__row:hover > td.el-table__cell) {
  background: #f5faff;
}

.notice-title {
  align-items: center;
  background: transparent;
  border: 0;
  color: #245f8f;
  cursor: pointer;
  display: inline-flex;
  font: inherit;
  font-weight: 650;
  gap: 8px;
  max-width: 100%;
  overflow: hidden;
  padding: 4px 0;
  text-align: left;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.notice-title:hover {
  color: #0f7ec2;
}

.important-dot {
  background: #f56c6c;
  border-radius: 50%;
  box-shadow: 0 0 0 4px rgba(245, 108, 108, .12);
  flex: 0 0 auto;
  height: 7px;
  width: 7px;
}

.pagination {
  justify-content: flex-end;
  margin-top: 22px;
}

@media (max-width: 760px) {
  .notice-shell :deep(.el-card__header),
  .notice-shell :deep(.el-card__body) {
    padding: 18px;
  }

  .page-header,
  .toolbar-panel {
    align-items: stretch;
    flex-direction: column;
  }

  .toolbar :deep(.el-select) {
    width: 100% !important;
  }

  .pagination {
    justify-content: center;
    overflow-x: auto;
  }
}
</style>
