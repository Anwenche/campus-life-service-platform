<template>
  <el-card v-loading="loading">
    <template #header>
      <div class="page-header">
        <el-button @click="router.back()">返回</el-button>
        <el-button v-if="userStore.isAdmin && notice" type="primary" @click="router.push(`/notices/${notice.id}/edit`)">
          编辑
        </el-button>
      </div>
    </template>

    <template v-if="notice">
      <div class="notice-title">
        <el-tag :type="priorityType(notice.priority)">{{ notice.priorityName }}</el-tag>
        <h1>{{ notice.title }}</h1>
      </div>
      <div class="meta">
        <span>{{ notice.typeName }}</span>
        <span>{{ notice.authorName }}</span>
        <span>{{ formatDate(notice.publishTime) }}</span>
        <span>浏览 {{ notice.viewCount || 0 }}</span>
        <span>{{ notice.statusName }}</span>
      </div>
      <div class="content">{{ notice.content }}</div>
    </template>
  </el-card>
</template>

<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getNotice, type Notice } from '@/api/notice'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const loading = ref(false)
const notice = ref<Notice>()

const loadData = async () => {
  loading.value = true
  try {
    const response = await getNotice(route.params.id as string)
    notice.value = response.data
  } finally {
    loading.value = false
  }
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

.notice-title {
  align-items: center;
  display: flex;
  gap: 12px;
}

h1 {
  font-size: 26px;
  margin: 0;
}

.meta {
  color: #909399;
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  margin-top: 14px;
}

.content {
  color: #303133;
  font-size: 16px;
  line-height: 1.9;
  margin-top: 28px;
  white-space: pre-wrap;
}
</style>
