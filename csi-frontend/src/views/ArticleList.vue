<template>
  <div class="article-page">
    <el-card class="article-shell" shadow="never">
      <template #header>
        <div class="page-header">
          <div>
            <h2>社区文章</h2>
            <p>查看校园生活、学习互助和服务经验</p>
          </div>
          <el-button type="primary" @click="goCreateArticle">写文章</el-button>
        </div>
      </template>

      <div class="toolbar-panel">
        <div class="toolbar-copy">
          <strong>发现校园内容</strong>
          <span>按分类或关键词筛选文章</span>
        </div>
        <div class="toolbar">
        <el-select v-model="query.categoryId" clearable placeholder="全部分类" style="width: 170px" @change="resetAndLoad">
          <el-option v-for="item in categories" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>
        <el-input v-model="query.keyword" clearable placeholder="搜索标题或摘要" style="width: 260px" @keyup.enter="resetAndLoad" />
        <el-button type="primary" @click="resetAndLoad">搜索</el-button>
        </div>
      </div>

      <el-empty v-if="!loading && articles.length === 0" description="暂无文章" />
      <div v-else v-loading="loading" class="article-grid">
        <el-card v-for="article in articles" :key="article.id" class="article-card" shadow="hover">
          <div class="cover-wrap" @click="openDetail(article.id)">
            <img :src="article.coverImage || fallbackImage" :alt="article.title" class="cover" @error="handleImageError" />
            <el-tag class="cover-tag" size="small" effect="dark">{{ article.categoryName || '校园生活' }}</el-tag>
          </div>
          <div class="article-body">
            <div class="article-topline">
              <span>{{ formatDate(article.createdAt) }}</span>
              <span>{{ estimateReadTime(article) }} 分钟阅读</span>
            </div>
            <div class="article-title" @click="openDetail(article.id)">{{ article.title }}</div>
            <div class="article-summary">{{ article.summary || '暂无摘要' }}</div>
            <div class="article-meta">
              <img :src="article.authorAvatar || fallbackAvatar" :alt="article.authorName || '校园作者'" class="author-avatar" @error="handleAvatarError" />
              <span class="author-name">{{ article.authorName || '校园作者' }}</span>
              <span>阅读 {{ article.viewCount || 0 }}</span>
              <span>点赞 {{ article.likeCount || 0 }}</span>
            </div>
            <div class="article-actions">
              <el-button link type="primary" @click="openDetail(article.id)">详情</el-button>
              <el-button link type="success" @click="handleLike(article.id)">点赞</el-button>
              <el-button link @click="goEditArticle(article.id)">编辑</el-button>
              <el-button v-if="article.status !== 1" link type="success" @click="handlePublish(article.id)">发布</el-button>
              <el-button link type="danger" @click="handleDelete(article.id)">删除</el-button>
            </div>
          </div>
        </el-card>
      </div>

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
import {
  deleteArticle,
  getArticleCategories,
  getArticlePage,
  likeArticle,
  publishArticle,
  type Article,
  type ArticleCategory
} from '@/api/article'
import { useUserStore } from '@/stores/user'
import { requireLoginAction } from '@/utils/authPrompt'

const router = useRouter()
const userStore = useUserStore()
const loading = ref(false)
const articles = ref<Article[]>([])
const categories = ref<ArticleCategory[]>([])
const total = ref(0)
const fallbackImage = '/images/articles/default-campus.webp'
const fallbackAvatar = '/images/articles/default-campus-avatar.webp'
const query = reactive({
  pageNum: 1,
  pageSize: 8,
  categoryId: undefined as number | string | undefined,
  keyword: ''
})

const loadCategories = async () => {
  const response = await getArticleCategories()
  categories.value = response.data
}

const loadData = async () => {
  loading.value = true
  try {
    const response = await getArticlePage(query)
    articles.value = response.data.records
    total.value = response.data.total
  } finally {
    loading.value = false
  }
}

const resetAndLoad = () => {
  query.pageNum = 1
  loadData()
}

const openDetail = (id?: number | string) => {
  if (id) router.push(`/articles/${id}`)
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

const formatDate = (value?: string) => {
  if (!value) return '刚刚更新'
  const datePart = value.replace('T', ' ').slice(5, 16)
  return datePart || value
}

const estimateReadTime = (article: Article) => {
  const text = `${article.title || ''}${article.summary || ''}${article.content || ''}`
  return Math.max(1, Math.ceil(text.length / 420))
}

const handleLike = async (id?: number | string) => {
  if (!id) return
  if (!await ensureRegistered('注册后即可点赞文章')) return
  await likeArticle(id)
  ElMessage.success('点赞成功')
  await loadData()
}

const handlePublish = async (id?: number | string) => {
  if (!id) return
  if (!await ensureRegistered('注册后即可发布文章')) return
  await publishArticle(id)
  ElMessage.success('发布成功')
  await loadData()
}

const handleDelete = async (id?: number | string) => {
  if (!id) return
  if (!await ensureRegistered('注册后即可管理文章')) return
  await ElMessageBox.confirm('确定删除这篇文章吗？', '提示', { type: 'warning' })
  await deleteArticle(id)
  ElMessage.success('删除成功')
  await loadData()
}

const ensureRegistered = async (message: string) => {
  if (userStore.isLoggedIn) return true
  return requireLoginAction(message)
}

const goCreateArticle = async () => {
  if (!await ensureRegistered('注册后即可发布社区文章')) return
  router.push('/articles/create')
}

const goEditArticle = async (id?: number | string) => {
  if (!id) return
  if (!await ensureRegistered('注册后即可编辑文章')) return
  router.push(`/articles/${id}/edit`)
}

onMounted(async () => {
  await loadCategories()
  await loadData()
})
</script>

<style scoped>
.article-page { min-width: 0; }
.article-shell { border: 1px solid #e7edf3; border-radius: 18px; }
.article-shell :deep(.el-card__header) { background: linear-gradient(135deg, #f7fbff 0%, #fff 72%); border-bottom: 1px solid #edf1f5; padding: 24px 26px; }
.article-shell :deep(.el-card__body) { padding: 22px 26px 26px; }
.page-header { align-items: center; display: flex; gap: 20px; justify-content: space-between; }
.page-header h2 { color: #243442; font-size: 24px; margin: 0; }
.page-header p { color: #7b8995; margin: 7px 0 0; }
.page-header :deep(.el-button) { border-radius: 10px; min-height: 38px; padding-inline: 18px; }
.toolbar-panel { align-items: center; background: #f8fafc; border: 1px solid #e9eef3; border-radius: 14px; display: flex; gap: 20px; justify-content: space-between; margin-bottom: 20px; padding: 14px 16px; }
.toolbar-copy { color: #334553; display: flex; flex-direction: column; font-size: 14px; gap: 3px; }
.toolbar-copy span { color: #8b98a3; font-size: 12px; }
.toolbar { display: flex; flex-wrap: wrap; gap: 10px; justify-content: flex-end; }
.toolbar :deep(.el-input__wrapper), .toolbar :deep(.el-select__wrapper) { border-radius: 9px; }
.article-grid { display: grid; gap: 20px; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); min-height: 160px; }
.article-card { border: 1px solid #e7edf3; border-radius: 16px; overflow: hidden; transition: box-shadow 180ms ease, transform 180ms ease; }
.article-card:hover { box-shadow: 0 14px 32px rgba(42, 65, 84, .12); transform: translateY(-4px); }
.article-card :deep(.el-card__body) { padding: 0; }
.cover-wrap { aspect-ratio: 16 / 9; cursor: pointer; overflow: hidden; position: relative; }
.cover-wrap::after { background: linear-gradient(180deg, transparent 55%, rgba(20, 38, 52, .28)); content: ''; inset: 0; pointer-events: none; position: absolute; }
.cover { display: block; height: 100%; object-fit: cover; transition: transform 220ms ease; width: 100%; }
.article-card:hover .cover { transform: scale(1.045); }
.cover-tag { backdrop-filter: blur(4px); background: rgba(19, 64, 68, .86); border: 0; bottom: 12px; left: 12px; position: absolute; z-index: 1; }
.article-body { padding: 16px 16px 14px; }
.article-topline { align-items: center; color: #8a98a3; display: flex; font-size: 12px; gap: 10px; justify-content: space-between; margin-bottom: 9px; }
.article-title { color: #273845; cursor: pointer; display: -webkit-box; font-size: 17px; font-weight: 750; line-height: 1.45; min-height: 49px; overflow: hidden; -webkit-box-orient: vertical; -webkit-line-clamp: 2; }
.article-title:hover { color: #1976a8; }
.article-summary { color: #687680; display: -webkit-box; height: 46px; -webkit-line-clamp: 2; -webkit-box-orient: vertical; line-height: 22px; margin-top: 8px; overflow: hidden; }
.article-meta { align-items: center; color: #909ba5; display: flex; flex-wrap: wrap; font-size: 12px; gap: 8px; margin-top: 14px; }
.author-avatar { border: 2px solid #eef3f6; border-radius: 50%; height: 26px; object-fit: cover; width: 26px; }
.author-name { color: #4b5963; font-weight: 650; margin-right: auto; }
.article-actions { border-top: 1px solid #edf1f4; display: flex; flex-wrap: wrap; gap: 6px; margin-top: 13px; padding-top: 10px; }
.article-actions :deep(.el-button) { margin-left: 0; }
.pagination { justify-content: flex-end; margin-top: 24px; }
@media (max-width: 760px) {
  .article-shell :deep(.el-card__header), .article-shell :deep(.el-card__body) { padding: 18px; }
  .page-header, .toolbar-panel { align-items: stretch; flex-direction: column; }
  .toolbar { justify-content: stretch; }
  .toolbar :deep(.el-select), .toolbar :deep(.el-input) { width: 100% !important; }
  .article-grid { grid-template-columns: 1fr; }
  .pagination { justify-content: center; overflow-x: auto; }
}
</style>
