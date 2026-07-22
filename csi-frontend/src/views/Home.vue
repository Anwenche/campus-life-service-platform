<template>
  <div class="home-page cs-page">
    <section class="workspace-hero cs-hero-panel">
      <div>
        <span class="cs-kicker">今日工作台</span>
        <h1 class="cs-heading">今天需要什么？</h1>
        <p class="cs-subtitle">快速进入下单、订单、通告和社区内容。</p>
        <div class="hero-actions">
          <el-button type="primary" size="large" @click="goPublishDemand">立即下单</el-button>
          <el-button size="large" plain @click="goMyOrders">查看订单</el-button>
        </div>
      </div>
      <div class="hero-kpis">
        <div>
          <span>可用服务</span>
          <strong>{{ serviceTotal }}</strong>
        </div>
        <div>
          <span>待接单</span>
          <strong>{{ orderStats.pending }}</strong>
        </div>
        <div>
          <span>配送中</span>
          <strong>{{ orderStats.processing }}</strong>
        </div>
      </div>
    </section>

    <section class="quick-grid">
      <button v-for="item in quickEntries" :key="item.title" class="quick-card cs-card" @click="openQuickEntry(item)">
        <span class="quick-icon">
          <el-icon><component :is="item.icon" /></el-icon>
        </span>
        <strong>{{ item.title }}</strong>
        <small>{{ item.desc }}</small>
      </button>
    </section>

    <section class="stats-grid">
      <div v-for="item in statCards" :key="item.label" class="stat-card cs-card-static">
        <span>{{ item.label }}</span>
        <strong :class="item.className">{{ item.value }}</strong>
        <small>{{ item.desc }}</small>
      </div>
    </section>

    <section class="content-grid">
      <el-card class="feed-card">
        <template #header>
          <div class="card-header">
            <span>推荐服务</span>
            <el-button type="primary" link @click="router.push('/campus-services')">全部服务</el-button>
          </div>
        </template>
        <div v-for="service in recommendedServices" :key="service.id" class="service-feed" @click="openService(service.id)">
          <img :src="serviceCoverImage(service.coverImage)" :alt="service.name" @error="handleServiceImageError" />
          <div class="list-main">
            <strong>{{ service.name }}</strong>
            <span>{{ service.category }} · {{ service.orderCount || 0 }} 单 · {{ Number(service.avgRating || 0).toFixed(1) }} 分</span>
          </div>
          <b class="cs-price">￥{{ Number(service.basePrice || 0).toFixed(2) }}</b>
        </div>
        <el-empty v-if="recommendedServices.length === 0" description="暂无服务" />
      </el-card>

      <el-card class="feed-card">
        <template #header>
          <div class="card-header">
            <span>最新通告</span>
            <el-button type="primary" link @click="router.push('/notices')">查看全部</el-button>
          </div>
        </template>
        <div v-for="notice in latestNotices" :key="notice.id" class="notice-item" @click="openNotice(notice.id)">
          <el-tag :type="priorityType(notice.priority)" size="small">{{ notice.priorityName }}</el-tag>
          <div class="list-main">
            <strong>{{ notice.title }}</strong>
            <span>{{ notice.authorName }} · {{ formatDate(notice.publishTime) }}</span>
          </div>
        </div>
      </el-card>
    </section>

    <el-card class="article-strip">
      <template #header>
        <div class="card-header">
          <span>热门文章</span>
          <el-button type="primary" link @click="router.push('/articles')">进入社区</el-button>
        </div>
      </template>
      <div class="article-grid">
        <div v-for="article in hotArticles" :key="article.id" class="article-card cs-card" @click="openArticle(article.id)">
          <div class="article-cover">
            <img :src="article.coverImage || fallbackImage" :alt="article.title" @error="handleImageError" />
            <span class="article-tag">{{ article.categoryName || '校园生活' }}</span>
          </div>
          <div class="article-meta-line">
            <span>{{ formatDate(article.createdAt) }}</span>
            <span>{{ estimateReadTime(article) }} 分钟阅读</span>
          </div>
          <strong>{{ article.title }}</strong>
          <div class="article-author">
            <img :src="article.authorAvatar || fallbackAvatar" :alt="article.authorName || '校园作者'" @error="handleAvatarError" />
            <span>{{ article.authorName || '校园作者' }}</span>
            <span>阅读 {{ article.viewCount || 0 }}</span>
            <span>点赞 {{ article.likeCount || 0 }}</span>
          </div>
        </div>
      </div>
    </el-card>
  </div>
</template>

<script lang="ts" setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { getEmployeeCount } from '@/api/employee'
import { getArticlePage, getHotArticles, type Article } from '@/api/article'
import { getLatestNotices, getNoticePage, type Notice } from '@/api/notice'
import { getCampusOrderStats, getCampusServicePage, type CampusOrderStats, type CampusService } from '@/api/campusService'
import { dashboardStatsToOrderStats, getHomeDashboard } from '@/api/home'
import { useUserStore } from '@/stores/user'
import { requireLoginAction } from '@/utils/authPrompt'

const router = useRouter()
const userStore = useUserStore()
const employeeTotal = ref(0)
const noticeTotal = ref(0)
const articleTotal = ref(0)
const serviceTotal = ref(0)
const latestNotices = ref<Notice[]>([])
const hotArticles = ref<Article[]>([])
const recommendedServices = ref<CampusService[]>([])
const fallbackImage = '/images/articles/default-campus.webp'
const fallbackAvatar = '/images/articles/default-campus-avatar.webp'
const serviceFallbackImage = '/campus-content/campus-study.jpg'
const serviceImageVersion = '20260714-service-covers'
const orderStats = reactive<CampusOrderStats>({
  total: 0,
  pending: 0,
  processing: 0,
  finished: 0,
  canceled: 0
})

const quickEntries = [
  { title: '快递代取', desc: '校内跑腿配送', path: '/campus-services', icon: 'ShoppingBag' },
  { title: '常用地址', desc: '宿舍电话快填', path: '/campus-addresses', icon: 'Location', auth: true },
  { title: '校园通告', desc: '活动通知及时看', path: '/notices', icon: 'Bell' },
  { title: '课堂签到', desc: '保留教学入口', path: '/attendance', icon: 'Calendar', auth: true }
]

const statCards = computed(() => [
  { label: '平台用户', value: employeeTotal.value, desc: '已接入账号', className: '' },
  { label: '可用服务', value: serviceTotal.value, desc: '跑腿、报修、互助', className: 'success' },
  { label: '服务订单', value: orderStats.total, desc: '累计处理订单', className: 'warning' },
  { label: '社区内容', value: articleTotal.value, desc: '文章与通告入口', className: 'primary' }
])

onMounted(async () => {
  if (!userStore.isLoggedIn) {
    const [dashboardResponse, articlesResponse, articlePageResponse] = await Promise.all([
      getHomeDashboard(),
      getHotArticles(6),
      getArticlePage({ pageNum: 1, pageSize: 1 })
    ])
    const dashboard = dashboardResponse.data
    employeeTotal.value = dashboard.statistics.userCount || 0
    latestNotices.value = dashboard.notices.slice(0, 5)
    hotArticles.value = articlesResponse.data.slice(0, 3)
    noticeTotal.value = dashboard.statistics.noticeCount || dashboard.notices.length
    articleTotal.value = dashboard.statistics.articleCount || articlePageResponse.data.total
    serviceTotal.value = dashboard.statistics.serviceCount || dashboard.services.length
    recommendedServices.value = dashboard.services.slice(0, 4)
    Object.assign(orderStats, dashboardStatsToOrderStats(dashboard.statistics))
    return
  }

  const [employeeCountResponse, noticesResponse, articlesResponse, noticePageResponse, articlePageResponse, serviceResponse, orderStatsResponse] = await Promise.all([
    getEmployeeCount(),
    getLatestNotices(6),
    getHotArticles(6),
    getNoticePage({ pageNum: 1, pageSize: 1 }),
    getArticlePage({ pageNum: 1, pageSize: 1 }),
    getCampusServicePage({ pageNum: 1, pageSize: 6, status: 1 }),
    getCampusOrderStats()
  ])
  employeeTotal.value = employeeCountResponse.data
  latestNotices.value = noticesResponse.data.slice(0, 5)
  hotArticles.value = articlesResponse.data.slice(0, 3)
  noticeTotal.value = noticePageResponse.data.total
  articleTotal.value = articlePageResponse.data.total
  serviceTotal.value = serviceResponse.data.total
  recommendedServices.value = serviceResponse.data.records.slice(0, 4)
  Object.assign(orderStats, orderStatsResponse.data)
})

const goPublishDemand = async () => {
  if (!userStore.isLoggedIn) {
    const allowed = await requireLoginAction('注册后即可下单并查看处理进度')
    if (!allowed) return
  }
  router.push('/campus-services')
}

const goMyOrders = async () => {
  if (!userStore.isLoggedIn) {
    const allowed = await requireLoginAction('注册后即可查看你的服务订单')
    if (!allowed) return
  }
  router.push('/campus-orders')
}

const openQuickEntry = async (item: { path: string, auth?: boolean }) => {
  if (item.auth && !userStore.isLoggedIn) {
    const allowed = await requireLoginAction('注册后即可使用该功能')
    if (!allowed) return
  }
  router.push(item.path)
}

const openArticle = (id?: number | string) => {
  if (id) router.push(`/articles/${id}`)
}

const openNotice = (id?: number | string) => {
  if (id) router.push(`/notices/${id}`)
}

const openService = (id?: number | string) => {
  if (id) router.push(`/campus-services/${id}`)
}

const serviceCoverImage = (source?: string) => {
  const image = source || serviceFallbackImage
  const divider = image.includes('?') ? '&' : '?'
  return `${image}${divider}v=${serviceImageVersion}`
}

const handleServiceImageError = (event: Event) => {
  const target = event.target as HTMLImageElement
  if (target.dataset.fallbackApplied === '1') return
  target.dataset.fallbackApplied = '1'
  target.src = serviceCoverImage(serviceFallbackImage)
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

const estimateReadTime = (article: Article) => {
  const text = `${article.title || ''}${article.summary || ''}${article.content || ''}`
  return Math.max(1, Math.ceil(text.length / 420))
}

const formatDate = (value?: string) => {
  return value ? value.slice(0, 10) : '-'
}

const priorityType = (priority?: number) => {
  if (priority === 3) return 'danger'
  if (priority === 2) return 'warning'
  return 'success'
}
</script>

<style scoped>
.home-page {
  display: grid;
  gap: var(--cs-space-5);
}

.workspace-hero {
  align-items: center;
  display: grid;
  gap: var(--cs-space-8);
  grid-template-columns: minmax(0, 1fr) 380px;
  padding: var(--cs-space-8);
}

.hero-actions {
  display: flex;
  gap: var(--cs-space-3);
  margin-top: var(--cs-space-6);
}

.hero-kpis {
  background: #173840;
  border-radius: var(--cs-radius-lg);
  color: #fff;
  display: grid;
  gap: var(--cs-space-4);
  grid-template-columns: repeat(3, minmax(0, 1fr));
  padding: var(--cs-space-5);
}

.hero-kpis span,
.hero-kpis strong {
  display: block;
}

.hero-kpis span {
  color: #bdd1ce;
  font-size: 12px;
}

.hero-kpis strong {
  font-size: 28px;
  margin-top: var(--cs-space-2);
}

.quick-grid,
.stats-grid,
.content-grid,
.article-grid {
  display: grid;
  gap: var(--cs-space-4);
}

.quick-grid {
  grid-template-columns: repeat(4, minmax(0, 1fr));
}

.quick-card {
  border: 1px solid var(--cs-color-border);
  cursor: pointer;
  min-height: 128px;
  padding: var(--cs-space-5);
  text-align: left;
}

.quick-card strong,
.quick-card small,
.stat-card span,
.stat-card strong,
.stat-card small {
  display: block;
}

.quick-icon {
  align-items: center;
  background: var(--cs-color-brand-soft);
  border-radius: var(--cs-radius-md);
  color: var(--cs-color-brand);
  display: flex;
  font-size: 22px;
  height: 42px;
  justify-content: center;
  margin-bottom: var(--cs-space-4);
  width: 42px;
}

.quick-card small,
.stat-card span,
.stat-card small,
.list-main span,
.article-card span {
  color: var(--cs-color-muted);
  font-size: 12px;
  margin-top: var(--cs-space-2);
}

.stats-grid {
  grid-template-columns: repeat(4, minmax(0, 1fr));
}

.stat-card {
  padding: var(--cs-space-5);
}

.stat-card strong {
  color: var(--cs-color-text);
  font-size: 30px;
  margin-top: var(--cs-space-3);
}

.stat-card strong.primary {
  color: var(--cs-color-accent);
}

.stat-card strong.success {
  color: var(--cs-color-success);
}

.stat-card strong.warning {
  color: var(--cs-color-warning);
}

.content-grid {
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.card-header,
.service-feed,
.notice-item {
  align-items: center;
  display: flex;
}

.card-header {
  justify-content: space-between;
}

.service-feed,
.notice-item {
  border-bottom: 1px solid var(--cs-color-border);
  cursor: pointer;
  gap: var(--cs-space-3);
  padding: 13px 0;
  transition: transform 180ms ease;
}

.service-feed:hover,
.notice-item:hover {
  transform: translateX(2px);
}

.service-feed:last-child,
.notice-item:last-child {
  border-bottom: none;
}

.service-feed img {
  border-radius: var(--cs-radius-md);
  height: 58px;
  object-fit: cover;
  width: 76px;
}

.list-main {
  flex: 1;
  min-width: 0;
}

.list-main strong,
.article-card strong {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.article-grid {
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

.article-card {
  cursor: pointer;
  padding: var(--cs-space-4);
}

.article-cover {
  aspect-ratio: 16 / 9;
  border-radius: var(--cs-radius-md);
  overflow: hidden;
  position: relative;
}

.article-cover img {
  display: block;
  height: 100%;
  object-fit: cover;
  transition: transform 180ms ease;
  width: 100%;
}

.article-card:hover .article-cover img {
  transform: scale(1.03);
}

.article-tag {
  background: rgba(20, 71, 76, 0.88);
  border-radius: 999px;
  bottom: 10px;
  color: #fff;
  font-size: 12px;
  left: 10px;
  line-height: 1;
  padding: 6px 9px;
  position: absolute;
}

.article-meta-line,
.article-author {
  align-items: center;
  color: var(--cs-text-muted);
  display: flex;
  flex-wrap: wrap;
  font-size: 13px;
  gap: 8px;
}

.article-meta-line {
  margin-top: var(--cs-space-3);
}

.article-card strong {
  margin-top: var(--cs-space-2);
}

.article-author {
  margin-top: var(--cs-space-2);
}

.article-author img {
  border-radius: 50%;
  height: 22px;
  object-fit: cover;
  width: 22px;
}

@media (max-width: 1000px) {
  .workspace-hero,
  .content-grid {
    grid-template-columns: 1fr;
  }

  .quick-grid,
  .stats-grid,
  .article-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 640px) {
  .workspace-hero {
    padding: var(--cs-space-5);
  }

  .hero-kpis,
  .quick-grid,
  .stats-grid,
  .article-grid {
    grid-template-columns: 1fr;
  }
}

/* v4 interaction polish */
.card, .service-card { transition: transform .2s ease, box-shadow .2s ease; }
.card:hover, .service-card:hover { transform: translateY(-3px); }
.empty-tip { padding: 40px; text-align:center; }
</style>
