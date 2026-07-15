<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { noticeApi } from '@/api/notice'
import type { Notice, NoticeCreateRequest } from '@/types/notice'
import { useUserStore } from '@/stores/user'
import { ElMessage } from 'element-plus'
import { ArrowLeft, Save } from 'lucide-vue-next'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const isEdit = ref(false)
const noticeId = ref<number | null>(null)

const form = reactive({
  title: '',
  content: '',
  type: 1,
  priority: 1,
  publishTime: '',
  status: 0,
  authorId: 0
})

const typeOptions = [
  { value: 1, label: '通知' },
  { value: 2, label: '公告' },
  { value: 3, label: '新闻' }
]

const priorityOptions = [
  { value: 1, label: '普通' },
  { value: 2, label: '重要' },
  { value: 3, label: '紧急' }
]

onMounted(async () => {
  form.authorId = userStore.user?.userId || 1
  
  const id = route.params.id
  if (id) {
    isEdit.value = true
    noticeId.value = Number(id)
    await loadNotice()
  }
})

async function loadNotice() {
  try {
    const notice: Notice = await noticeApi.getById(noticeId.value!)
    form.title = notice.title
    form.content = notice.content
    form.type = notice.type
    form.priority = notice.priority
    form.publishTime = notice.publishTime?.slice(0, 16) || ''
    form.status = notice.status
    form.authorId = notice.authorId
  } catch (error) {
    ElMessage.error('加载失败')
    router.push('/notices')
  }
}

async function handleSubmit() {
  if (!form.title || !form.content) {
    ElMessage.error('请填写标题和内容')
    return
  }

  try {
    if (isEdit.value) {
      const data: Notice = {
        id: noticeId.value!,
        title: form.title,
        content: form.content,
        type: form.type,
        priority: form.priority,
        publishTime: form.publishTime,
        status: form.status,
        authorId: form.authorId,
        authorName: '',
        typeName: '',
        priorityName: '',
        statusName: '',
        viewCount: 0,
        createdAt: '',
        updatedAt: ''
      }
      await noticeApi.update(noticeId.value!, data)
      ElMessage.success('更新成功')
    } else {
      const data: NoticeCreateRequest = {
        title: form.title,
        content: form.content,
        type: form.type,
        priority: form.priority,
        publishTime: form.publishTime || new Date().toISOString().slice(0, 16),
        status: form.status,
        authorId: form.authorId
      }
      await noticeApi.create(data)
      ElMessage.success('创建成功')
    }
    router.push('/notices')
  } catch (error) {
    ElMessage.error('操作失败')
  }
}

function handleCancel() {
  router.push('/notices')
}
</script>

<template>
  <div class="bg-white rounded-card shadow-card p-6">
    <div class="flex items-center space-x-4 mb-6">
      <button
        @click="handleCancel"
        class="p-2 text-gray-500 hover:text-gray-700 hover:bg-gray-100 rounded-lg transition-colors"
      >
        <ArrowLeft class="w-5 h-5" />
      </button>
      <h2 class="text-lg font-semibold text-gray-800">{{ isEdit ? '编辑通知' : '新增通知' }}</h2>
    </div>

    <form @submit.prevent="handleSubmit" class="space-y-6">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">标题 *</label>
        <input
          v-model="form.title"
          type="text"
          placeholder="请输入标题"
          class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
        />
      </div>

      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">类型</label>
          <select
            v-model="form.type"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          >
            <option v-for="opt in typeOptions" :key="opt.value" :value="opt.value">
              {{ opt.label }}
            </option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">优先级</label>
          <select
            v-model="form.priority"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          >
            <option v-for="opt in priorityOptions" :key="opt.value" :value="opt.value">
              {{ opt.label }}
            </option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">发布时间</label>
          <input
            v-model="form.publishTime"
            type="datetime-local"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">内容 *</label>
        <textarea
          v-model="form.content"
          rows="8"
          placeholder="请输入内容"
          class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent resize-none"
        ></textarea>
      </div>

      <div class="flex items-center justify-end space-x-4 pt-4">
        <button
          type="button"
          @click="handleCancel"
          class="px-6 py-2 text-gray-600 bg-gray-100 rounded-lg hover:bg-gray-200 transition-colors"
        >
          取消
        </button>
        <button
          type="submit"
          class="flex items-center space-x-2 px-6 py-2 bg-gradient-to-r from-primary-500 to-cyan-500 text-white rounded-lg hover:from-primary-600 hover:to-cyan-600 transition-all"
        >
          <Save class="w-4 h-4" />
          <span>{{ isEdit ? '保存修改' : '创建' }}</span>
        </button>
      </div>
    </form>
  </div>
</template>
