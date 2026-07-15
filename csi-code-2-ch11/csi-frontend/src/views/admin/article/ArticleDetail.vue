<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { articleApi } from '@/api/article'
import type { Article } from '@/types/article'
import { ElMessage } from 'element-plus'
import { ArrowLeft, Heart, Eye, Calendar, User, Tag, Share2 } from 'lucide-vue-next'

const router = useRouter()
const route = useRoute()

const article = ref<Article | null>(null)
const loading = ref(true)
const liked = ref(false)

onMounted(async () => {
  const id = route.params.id
  if (id) {
    await loadArticle(Number(id))
  }
})

async function loadArticle(id: number) {
  try {
    article.value = await articleApi.getById(id)
  } catch (error) {
    ElMessage.error('加载失败')
    router.push('/articles')
  } finally {
    loading.value = false
  }
}

async function handleLike() {
  if (!article.value) return
  
  try {
    await articleApi.like(article.value.id)
    article.value.likeCount++
    liked.value = true
    ElMessage.success('点赞成功')
  } catch (error) {
    ElMessage.error('点赞失败')
  }
}

function handleBack() {
  router.push('/articles')
}

function handleEdit() {
  if (article.value) {
    router.push(`/articles/${article.value.id}/edit`)
  }
}
</script>

<template>
  <div class="max-w-3xl mx-auto">
    <div class="bg-white rounded-card shadow-card p-6 mb-6">
      <div class="flex items-center space-x-4 mb-6">
        <button
          @click="handleBack"
          class="p-2 text-gray-500 hover:text-gray-700 hover:bg-gray-100 rounded-lg transition-colors"
        >
          <ArrowLeft class="w-5 h-5" />
        </button>
        <button
          @click="handleEdit"
          class="px-4 py-2 text-gray-600 bg-gray-100 rounded-lg hover:bg-gray-200 transition-colors"
        >
          编辑文章
        </button>
      </div>

      <div v-if="loading" class="text-center py-12">
        <div class="inline-block animate-spin rounded-full h-10 w-10 border-4 border-primary-500 border-t-transparent"></div>
        <p class="mt-4 text-gray-500">加载中...</p>
      </div>

      <div v-else-if="article" class="space-y-6">
        <div>
          <h1 class="text-2xl font-bold text-gray-800 mb-4">{{ article.title }}</h1>
          
          <div class="flex flex-wrap items-center gap-4 text-sm text-gray-500">
            <span class="flex items-center space-x-2">
              <User class="w-4 h-4" />
              <span>{{ article.authorName }}</span>
            </span>
            <span class="flex items-center space-x-2">
              <Calendar class="w-4 h-4" />
              <span>{{ article.createdAt?.slice(0, 10) }}</span>
            </span>
            <span v-if="article.categoryName" class="flex items-center space-x-2">
              <Tag class="w-4 h-4" />
              <span>{{ article.categoryName }}</span>
            </span>
          </div>
        </div>

        <div v-if="article.coverImage" class="rounded-lg overflow-hidden">
          <img 
            :src="article.coverImage" 
            :alt="article.title"
            class="w-full h-64 object-cover"
          />
        </div>

        <div class="prose prose-gray max-w-none">
          <p class="text-gray-700 leading-relaxed whitespace-pre-wrap">{{ article.content }}</p>
        </div>

        <div class="flex items-center justify-between pt-6 border-t border-gray-200">
          <div class="flex items-center space-x-6">
            <span class="flex items-center space-x-2 text-gray-500">
              <Eye class="w-5 h-5" />
              <span>{{ article.viewCount }}</span>
            </span>
            <button
              @click="handleLike"
              :class="[
                'flex items-center space-x-2 transition-colors',
                liked ? 'text-red-500' : 'text-gray-500 hover:text-red-500'
              ]"
            >
              <Heart :class="['w-5 h-5', liked ? 'fill-current' : '']" />
              <span>{{ article.likeCount }}</span>
            </button>
          </div>
          <button class="flex items-center space-x-2 text-gray-500 hover:text-primary-500 transition-colors">
            <Share2 class="w-5 h-5" />
            <span>分享</span>
          </button>
        </div>
      </div>

      <div v-else class="text-center py-12">
        <p class="text-gray-500">文章不存在</p>
      </div>
    </div>

    <div class="bg-white rounded-card shadow-card p-6">
      <h3 class="text-lg font-semibold text-gray-800 mb-4">评论区</h3>
      <div class="space-y-4">
        <div class="p-4 bg-gray-50 rounded-lg">
          <div class="flex items-center space-x-3">
            <img 
              src="https://api.dicebear.com/7.x/avataaars/svg?seed=1" 
              alt="用户头像"
              class="w-8 h-8 rounded-full object-cover bg-gray-200"
            />
            <input
              type="text"
              placeholder="写下你的评论..."
              class="flex-1 px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
            />
            <button class="px-4 py-2 bg-gradient-to-r from-primary-500 to-cyan-500 text-white rounded-lg hover:from-primary-600 hover:to-cyan-600 transition-all">
              发表
            </button>
          </div>
        </div>

        <div class="text-center py-8 text-gray-500">
          暂无评论，快来发表第一条评论吧！
        </div>
      </div>
    </div>
  </div>
</template>
