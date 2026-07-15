<template>
  <div class="detail-page">
    <el-card v-loading="loading">
      <template #header>
        <div class="page-header">
          <el-button @click="router.back()">返回</el-button>
          <div>
            <el-button type="success" @click="handleLike">点赞</el-button>
            <el-button type="primary" @click="goEditArticle">编辑</el-button>
          </div>
        </div>
      </template>

      <template v-if="article">
        <div class="hero-wrap">
          <img :src="article.coverImage || fallbackImage" :alt="article.title" class="hero-image" @error="handleImageError" />
          <el-tag class="hero-tag" effect="dark">{{ article.categoryName || '校园生活' }}</el-tag>
        </div>
        <h1>{{ article.title }}</h1>
        <div class="meta">
          <img :src="article.authorAvatar || fallbackAvatar" :alt="article.authorName || '校园作者'" class="author-avatar" @error="handleAvatarError" />
          <span>{{ article.authorName || '校园作者' }}</span>
          <span>点赞 {{ article.likeCount || 0 }}</span>
          <span>阅读 {{ article.viewCount || 0 }}</span>
          <span>{{ estimateReadTime(article) }} 分钟阅读</span>
          <span>{{ formatDate(article.createdAt) }}</span>
        </div>
        <p class="summary">{{ article.summary }}</p>
        <div class="content">{{ article.content }}</div>
      </template>
    </el-card>

    <el-card class="comment-card">
      <template #header>
        <div class="page-header">
          <span>评论</span>
          <span class="comment-count">{{ comments.length }} 条</span>
        </div>
      </template>

      <div class="comment-editor">
        <el-input v-model="commentContent" type="textarea" :rows="3" placeholder="写下你的评论" />
        <el-button type="primary" @click="handleAddComment">发表评论</el-button>
      </div>

      <el-empty v-if="comments.length === 0" description="暂无评论" />
      <div v-for="comment in comments" :key="comment.id" class="comment-item">
        <div class="comment-meta">用户 {{ comment.userId || '-' }} · {{ formatDate(comment.createdAt) }}</div>
        <div>{{ comment.content }}</div>
        <el-button v-if="userStore.isAdmin" link type="danger" @click="handleDeleteComment(comment.id)">删除</el-button>
      </div>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  addArticleComment,
  deleteArticleComment,
  getArticle,
  getArticleComments,
  likeArticle,
  type Article,
  type ArticleComment
} from '@/api/article'
import { useUserStore } from '@/stores/user'
import { requireLoginAction } from '@/utils/authPrompt'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const loading = ref(false)
const article = ref<Article>()
const comments = ref<ArticleComment[]>([])
const commentContent = ref('')
const fallbackImage = '/images/articles/default-campus.webp'
const fallbackAvatar = '/images/articles/default-campus-avatar.webp'

const articleId = () => route.params.id as string

const loadArticle = async () => {
  loading.value = true
  try {
    const response = await getArticle(articleId())
    article.value = response.data
  } finally {
    loading.value = false
  }
}

const loadComments = async () => {
  const response = await getArticleComments(articleId())
  comments.value = response.data
}

const handleLike = async () => {
  if (!await ensureRegistered('注册后即可点赞文章')) return
  await likeArticle(articleId())
  ElMessage.success('点赞成功')
  await loadArticle()
}

const handleAddComment = async () => {
  if (!await ensureRegistered('注册后即可发表评论')) return
  if (!commentContent.value.trim()) {
    ElMessage.warning('请先输入评论内容')
    return
  }
  await addArticleComment({
    articleId: articleId(),
    userId: userStore.user?.userId || 1,
    content: commentContent.value.trim(),
    status: 1
  })
  commentContent.value = ''
  ElMessage.success('评论成功')
  await loadComments()
}

const handleDeleteComment = async (id?: number | string) => {
  if (!id) return
  await deleteArticleComment(id)
  ElMessage.success('删除成功')
  await loadComments()
}

const ensureRegistered = async (message: string) => {
  if (userStore.isLoggedIn) return true
  return requireLoginAction(message)
}

const goEditArticle = async () => {
  if (!await ensureRegistered('注册后即可编辑文章')) return
  router.push(`/articles/${route.params.id}/edit`)
}

const formatDate = (value?: string) => value ? value.replace('T', ' ').slice(0, 16) : '-'

const estimateReadTime = (target?: Article) => {
  const text = `${target?.title || ''}${target?.summary || ''}${target?.content || ''}`
  return Math.max(1, Math.ceil(text.length / 420))
}

const handleImageError = (event: Event) => {
  const target = event.target as HTMLImageElement
  if (!target.src.endsWith(fallbackImage)) {
    target.src = fallbackImage
  }
}

const handleAvatarError = (event: Event) => {
  const target = event.target as HTMLImageElement
  if (!target.src.endsWith(fallbackAvatar)) {
    target.src = fallbackAvatar
  }
}

onMounted(async () => {
  await loadArticle()
  await loadComments()
})
</script>

<style scoped>
.detail-page {
  display: grid;
  gap: 16px;
}

.page-header {
  align-items: center;
  display: flex;
  justify-content: space-between;
}

.hero-wrap {
  aspect-ratio: 16 / 9;
  border-radius: 6px;
  overflow: hidden;
  position: relative;
}

.hero-image {
  display: block;
  height: 100%;
  object-fit: cover;
  width: 100%;
}

.hero-tag {
  background: rgba(19, 64, 68, 0.88);
  border: 0;
  bottom: 14px;
  left: 14px;
  position: absolute;
}

h1 {
  font-size: 28px;
  margin: 18px 0 10px;
}

.meta {
  color: #909399;
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.author-avatar {
  border-radius: 50%;
  height: 28px;
  object-fit: cover;
  width: 28px;
}

.summary {
  background: #f5f7fa;
  border-radius: 6px;
  color: #606266;
  line-height: 1.7;
  padding: 12px;
}

.content {
  color: #303133;
  line-height: 1.9;
  white-space: pre-wrap;
}

.comment-editor {
  display: grid;
  gap: 10px;
  justify-items: end;
  margin-bottom: 16px;
}

.comment-count,
.comment-meta {
  color: #909399;
  font-size: 13px;
}

.comment-item {
  border-bottom: 1px solid #ebeef5;
  line-height: 1.8;
  padding: 12px 0;
}
</style>
