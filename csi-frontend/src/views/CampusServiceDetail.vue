<template>
  <div class="detail-page" v-loading="loading">
    <el-button class="back-button" text @click="router.back()">
      <el-icon><ArrowLeft /></el-icon>
      返回服务
    </el-button>

    <section v-if="service" class="service-hero">
      <img :src="service.coverImage || fallbackImage" :alt="service.name" />
      <div class="hero-copy">
        <el-tag effect="dark">{{ service.category }}</el-tag>
        <h1>{{ service.name }}</h1>
        <p>{{ service.description || '下单时写清楚地点、时间和联系方式。' }}</p>
        <div class="hero-meta">
          <span>￥{{ Number(service.basePrice || 0).toFixed(2) }} 起</span>
          <span>评分 {{ Number(service.avgRating || 0).toFixed(1) }}</span>
          <span>{{ service.reviewCount || 0 }} 条评价</span>
          <span>{{ service.orderCount || 0 }} 单</span>
        </div>
        <div class="hero-actions">
          <el-button type="primary" size="large" @click="openOrderDialog">
            发布需求
          </el-button>
          <el-button size="large" plain @click="router.push('/campus-orders')">查看我的订单</el-button>
        </div>
      </div>
    </section>

    <el-row v-if="service" :gutter="16" class="content-row">
      <el-col :xs="24" :lg="15">
        <el-card class="section-card">
          <template #header>
            <div class="card-header">
              <span>服务说明</span>
              <el-tag :type="service.status === 1 ? 'success' : 'info'">
                {{ service.status === 1 ? '正常接单' : '已停用' }}
              </el-tag>
            </div>
          </template>
          <div class="description">
            {{ service.description || '该服务暂时没有填写详细说明，下单时请在需求说明里写清楚地点、时间和注意事项。' }}
          </div>
          <div class="tips-grid">
            <div v-for="tip in tips" :key="tip.title" class="tip-item">
              <el-icon><component :is="tip.icon" /></el-icon>
              <strong>{{ tip.title }}</strong>
              <span>{{ tip.text }}</span>
            </div>
          </div>
        </el-card>
      </el-col>

      <el-col :xs="24" :lg="9">
        <el-card class="section-card">
          <template #header>发布前确认</template>
          <div class="order-guide">
            <div>1. 地点写到楼栋或快递架。</div>
            <div>2. 联系电话保持可接通。</div>
            <div>3. 完成后记得评价服务。</div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-card v-if="service" class="section-card review-card">
      <template #header>
        <div class="card-header">
          <span>用户评价</span>
          <el-button type="primary" link @click="loadReviews">刷新</el-button>
        </div>
      </template>
      <div v-loading="reviewLoading">
        <el-empty v-if="reviews.length === 0" description="暂无评价" />
        <div v-for="review in reviews" :key="review.id" class="review-item">
          <div class="review-head">
            <div>
              <strong>{{ review.userName || '校园用户' }}</strong>
              <span>{{ formatDate(review.createdAt) }}</span>
            </div>
            <el-rate :model-value="review.rating" disabled size="small" />
          </div>
          <p>{{ review.content }}</p>
        </div>
      </div>
    </el-card>

    <ServicePublishDialog
      v-model="orderDialogVisible"
      :service="service"
      @submitted="handleOrderSubmitted"
    />
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  getCampusReviewPage,
  getCampusService,
  type CampusService,
  type CampusServiceReview
} from '@/api/campusService'
import { useUserStore } from '@/stores/user'
import { requireLoginAction } from '@/utils/authPrompt'
import ServicePublishDialog from '@/components/ServicePublishDialog.vue'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const service = ref<CampusService | null>(null)
const reviews = ref<CampusServiceReview[]>([])
const loading = ref(false)
const reviewLoading = ref(false)
const orderDialogVisible = ref(false)
const fallbackImage = 'https://images.unsplash.com/photo-1523580494863-6f3031224c94?w=1200'
const canCreateOrders = computed(() => userStore.hasPermission('campus:order:create'))
const serviceId = computed(() => String(route.params.id || ''))

const tips = [
  { icon: 'Location', title: '地点清楚', text: '尽量写楼栋、门牌、快递架编号。' },
  { icon: 'Clock', title: '时间明确', text: '预约时间会直接进入订单信息。' },
  { icon: 'ChatDotRound', title: '备注完整', text: '特殊要求写在需求说明中。' }
]

const loadService = async () => {
  if (!serviceId.value) return
  loading.value = true
  try {
    const response = await getCampusService(serviceId.value)
    service.value = response.data
  } finally {
    loading.value = false
  }
}

const loadReviews = async () => {
  if (!serviceId.value) return
  reviewLoading.value = true
  try {
    const response = await getCampusReviewPage({
      pageNum: 1,
      pageSize: 20,
      serviceId: serviceId.value
    })
    reviews.value = response.data.records
  } finally {
    reviewLoading.value = false
  }
}

const openOrderDialog = () => {
  if (!service.value?.id) return
  if (!userStore.isLoggedIn) {
    requireLoginAction('注册后即可发布需求并查看处理进度')
    return
  }
  if (!canCreateOrders.value) {
    ElMessage.warning('当前账号暂无下单权限')
    return
  }
  orderDialogVisible.value = true
}

const handleOrderSubmitted = async () => {
  await Promise.all([loadService(), loadReviews()])
}

const formatDate = (value?: string) => value ? value.replace('T', ' ').slice(0, 16) : '-'

onMounted(async () => {
  await Promise.all([loadService(), loadReviews()])
})
</script>

<style scoped>
.detail-page {
  color: var(--cs-color-text);
}

.back-button {
  margin-bottom: 14px;
}

.service-hero {
  background: var(--cs-color-surface);
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-xl);
  box-shadow: var(--cs-shadow-sm);
  display: grid;
  gap: 24px;
  grid-template-columns: minmax(280px, 420px) 1fr;
  overflow: hidden;
  padding: 18px;
}

.service-hero img {
  border-radius: var(--cs-radius-lg);
  height: 300px;
  object-fit: cover;
  width: 100%;
}

.hero-copy {
  display: flex;
  flex-direction: column;
  justify-content: center;
  min-width: 0;
}

.hero-copy h1 {
  font-size: 34px;
  margin: 16px 0 8px;
}

.hero-copy p {
  color: var(--cs-color-text-soft);
  font-size: 16px;
  line-height: 1.7;
  margin: 0;
}

.hero-meta,
.hero-actions,
.card-header,
.review-head {
  align-items: center;
  display: flex;
}

.hero-meta {
  color: var(--cs-color-text-soft);
  flex-wrap: wrap;
  gap: 10px;
  margin: 18px 0 22px;
}

.hero-meta span {
  background: var(--cs-color-brand-soft);
  border-radius: 999px;
  padding: 8px 12px;
}

.hero-actions {
  gap: 12px;
}

.content-row,
.review-card {
  margin-top: 16px;
}

.section-card {
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-lg);
  box-shadow: var(--cs-shadow-sm);
}

.card-header {
  justify-content: space-between;
}

.description {
  color: var(--cs-color-text-soft);
  line-height: 1.8;
}

.tips-grid {
  display: grid;
  gap: 12px;
  grid-template-columns: repeat(3, 1fr);
  margin-top: 18px;
}

.tip-item {
  background: var(--cs-color-surface-soft);
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-md);
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding: 16px;
}

.tip-item .el-icon {
  color: var(--cs-color-brand);
  font-size: 24px;
}

.tip-item span,
.order-guide,
.review-head span {
  color: #7a8b91;
}

.order-guide {
  display: grid;
  gap: 14px;
  line-height: 1.7;
}

.review-item {
  border-bottom: 1px solid var(--cs-color-border);
  padding: 14px 0;
}

.review-item:last-child {
  border-bottom: none;
}

.review-head {
  justify-content: space-between;
}

.review-head div {
  display: flex;
  gap: 10px;
}

.review-item p {
  color: var(--cs-color-text-soft);
  margin: 10px 0 0;
}

@media (max-width: 900px) {
  .service-hero {
    grid-template-columns: 1fr;
  }

  .tips-grid {
    grid-template-columns: 1fr;
  }
}
</style>
