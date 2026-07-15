<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { articleApi } from '@/api/article'
import type { Article, ArticleCreateRequest } from '@/types/article'
import { useUserStore } from '@/stores/user'
import { ElMessage } from 'element-plus'
import { ArrowLeft, Save, Image } from 'lucide-vue-next'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const isEdit = ref(false)
const articleId = ref<number | null>(null)

const form = reactive({
  title: '',
  content: '',
  summary: '',
  coverImage: '',
  authorId: 0,
  categoryId: null as number | null,
  status: 0
})

onMounted(async () => {
  form.authorId = userStore.user?.userId || 1
  
  const id = route.params.id
  if (id) {
    isEdit.value = true
    articleId.value = Number(id)
    await loadArticle()
  }
})

async function loadArticle() {
  try {
    const article: Article = await articleApi.getById(articleId.value!)
    form.title = article.title
    form.content = article.content
    form.summary = article.summary
    form.coverImage = article.coverImage
    form.categoryId = article.categoryId
    form.status = article.status
  } catch (error) {
    ElMessage.error('加载失败')
    router.push('/articles')
  }
}

async function handleSubmit() {
  if (!form.title || !form.content) {
    ElMessage.error('请填写标题和内容')
    return
  }

  try {
    if (isEdit.value) {
      const data: Article = {
        id: articleId.value!,
        title: form.title,
        content: form.content,
        summary: form.summary || form.content.slice(0, 200) + '...',
        coverImage: form.coverImage,
        authorId: form.authorId,
        categoryId: form.categoryId || 0,
        authorName: '',
        categoryName: '',
        viewCount: 0,
        likeCount: 0,
        status: form.status,
        statusName: '',
        createdAt: '',
        updatedAt: ''
      }
      await articleApi.update(articleId.value!, data)
      ElMessage.success('更新成功')
    } else {
      const data: ArticleCreateRequest = {
        title: form.title,
        content: form.content,
        summary: form.summary || form.content.slice(0, 200) + '...',
        coverImage: form.coverImage,
        authorId: form.authorId,
        categoryId: form.categoryId || 0,
        status: form.status
      }
      await articleApi.create(data)
      ElMessage.success('创建成功')
    }
    router.push('/articles')
  } catch (error) {
    ElMessage.error('操作失败')
  }
}

function handleCancel() {
  router.push('/articles')
}

function generateSummary() {
  if (form.content && !form.summary) {
    form.summary = form.content.length > 200 
      ? form.content.substring(0, 200) + '...' 
      : form.content
  }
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
      <h2 class="text-lg font-semibold text-gray-800">{{ isEdit ? '编辑文章' : '写文章' }}</h2>
    </div>

    <form @submit.prevent="handleSubmit" class="space-y-6">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">标题 *</label>
        <input
          v-model="form.title"
          type="text"
          placeholder="请输入文章标题"
          class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent text-lg"
        />
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">封面图片</label>
        <div class="flex items-center space-x-4">
          <input
            v-model="form.coverImage"
            type="text"
            placeholder="请输入图片URL"
            class="flex-1 px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
          <button
            type="button"
            class="flex items-center space-x-2 px-4 py-2 bg-gray-100 text-gray-700 rounded-lg hover:bg-gray-200 transition-colors"
          >
            <Image class="w-4 h-4" />
            <span>上传</span>
          </button>
        </div>
        <div v-if="form.coverImage" class="mt-4">
          <img 
            :src="form.coverImage" 
            :alt="form.title"
            class="max-w-xs rounded-lg"
          />
        </div>
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">摘要</label>
        <div class="flex items-center space-x-4">
          <textarea
            v-model="form.summary"
            rows="3"
            placeholder="文章摘要，用于列表展示"
            class="flex-1 px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent resize-none"
          ></textarea>
          <button
            type="button"
            @click="generateSummary"
            class="px-4 py-2 bg-gray-100 text-gray-700 rounded-lg hover:bg-gray-200 transition-colors"
          >
            自动生成
          </button>
        </div>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">分类ID</label>
          <input
            v-model.number="form.categoryId"
            type="number"
            placeholder="请输入分类ID"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">状态</label>
          <select
            v-model="form.status"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          >
            <option :value="0">草稿</option>
            <option :value="1">已发布</option>
          </select>
        </div>
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">内容 *</label>
        <textarea
          v-model="form.content"
          rows="12"
          placeholder="请输入文章内容..."
          class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent resize-none text-gray-800"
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
          <span>{{ isEdit ? '保存修改' : '发布文章' }}</span>
        </button>
      </div>
    </form>
  </div>
</template>
