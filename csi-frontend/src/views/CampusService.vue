<template>
  <div class="campus-page">
    <div class="page-title">
      <div>
        <span class="cs-kicker">服务大厅</span>
        <h2>按需选择校园服务</h2>
        <p>快递代取、食堂代买、校园报修和学习互助等服务都在这里。</p>
      </div>
      <el-button v-if="canManageServices" type="primary" @click="openServiceDialog()">发布服务</el-button>
    </div>

    <el-card class="section">
      <template #header>
        <div class="section-header">
          <span>可用服务</span>
          <div class="toolbar">
            <el-input
              v-model="serviceQuery.keyword"
              clearable
              placeholder="搜索快递、报修、打印"
              style="width: 220px"
              @keyup.enter="loadServices"
              @clear="loadServices"
            />
            <el-select v-model="serviceQuery.category" clearable placeholder="全部分类" style="width: 150px" @change="loadServices">
              <el-option label="跑腿配送" value="跑腿配送" />
              <el-option label="生活服务" value="生活服务" />
              <el-option label="二手交易" value="二手交易" />
              <el-option label="学习服务" value="学习服务" />
              <el-option label="校园代办" value="校园代办" />
            </el-select>
            <el-button type="primary" @click="loadServices">筛选</el-button>
          </div>
        </div>
      </template>

      <el-row :gutter="16" v-loading="serviceLoading">
        <el-col v-for="service in services" :key="service.id" :xs="24" :sm="12" :lg="8">
          <div class="service-card">
            <img :src="serviceCoverImage(service.coverImage)" :alt="service.name" @error="handleServiceImageError" />
            <div class="service-body">
              <div class="service-top">
                <div>
                  <div class="service-name">{{ service.name }}</div>
                  <el-tag size="small">{{ service.category }}</el-tag>
                </div>
                <div class="price">￥{{ Number(service.basePrice || 0).toFixed(2) }}</div>
              </div>
              <p>{{ service.description }}</p>
              <div class="service-meta">
                <span>评分 {{ Number(service.avgRating || 0).toFixed(1) }}</span>
                <span>{{ service.reviewCount || 0 }} 条评价</span>
                <span>{{ service.orderCount || 0 }} 单</span>
              </div>
              <div class="service-actions">
                <el-button type="primary" @click="openOrderDialog(service)">立即下单</el-button>
                <el-button @click="openServiceDetail(service)">详情</el-button>
                <el-button v-if="canViewReviews" @click="openServiceReviewDialog(service)">评价</el-button>
                <template v-if="canManageServices">
                  <el-button @click="openServiceDialog(service)">编辑</el-button>
                  <el-button :type="service.status === 1 ? 'warning' : 'success'" @click="handleToggleService(service)">
                    {{ service.status === 1 ? '停用' : '启用' }}
                  </el-button>
                </template>
              </div>
            </div>
          </div>
        </el-col>
      </el-row>
    </el-card>

    <ServicePublishDialog
      v-model="orderDialogVisible"
      :service="selectedOrderService"
      @submitted="handleOrderSubmitted"
    />

    <el-dialog v-model="serviceReviewDialogVisible" :title="`${selectedReviewServiceName}评价`" width="620px">
      <div v-loading="serviceReviewLoading">
        <el-empty v-if="serviceReviews.length === 0" description="暂无评价" />
        <div v-for="review in serviceReviews" :key="review.id" class="review-item">
          <div class="review-head">
            <div>
              <span class="strong-text">{{ review.userName || '用户' }}</span>
              <span class="muted">评价 {{ review.orderTitle || review.serviceName }}</span>
            </div>
            <el-rate :model-value="review.rating" disabled size="small" />
          </div>
          <p>{{ review.content }}</p>
          <div class="muted">{{ formatDate(review.createdAt) }}</div>
        </div>
      </div>
      <template #footer>
        <el-button @click="serviceReviewDialogVisible = false">关闭</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="serviceDialogVisible" :title="serviceForm.id ? '编辑服务' : '发布服务'" width="560px">
      <el-form :model="serviceForm" label-width="92px">
        <el-form-item label="服务名称">
          <el-input v-model="serviceForm.name" />
        </el-form-item>
        <el-form-item label="分类">
          <el-select v-model="serviceForm.category" style="width: 100%">
            <el-option label="跑腿配送" value="跑腿配送" />
            <el-option label="生活服务" value="生活服务" />
            <el-option label="二手交易" value="二手交易" />
            <el-option label="学习服务" value="学习服务" />
            <el-option label="校园代办" value="校园代办" />
          </el-select>
        </el-form-item>
        <el-form-item label="基础费用">
          <el-input-number v-model="serviceForm.basePrice" :min="0" :precision="2" style="width: 100%" />
        </el-form-item>
        <el-form-item label="排序">
          <el-input-number v-model="serviceForm.sort" :min="0" style="width: 100%" />
        </el-form-item>
        <el-form-item label="封面图">
          <el-input v-model="serviceForm.coverImage" />
        </el-form-item>
        <el-form-item label="说明">
          <el-input v-model="serviceForm.description" type="textarea" :rows="3" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="serviceDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitService">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  addCampusService,
  getCampusReviewPage,
  getCampusServicePage,
  toggleCampusServiceStatus,
  updateCampusService,
  type CampusService,
  type CampusServiceReview
} from '@/api/campusService'
import { useUserStore } from '@/stores/user'
import { requireLoginAction } from '@/utils/authPrompt'
import ServicePublishDialog from '@/components/ServicePublishDialog.vue'

const userStore = useUserStore()
const router = useRouter()
const fallbackImage = '/campus-content/campus-study.jpg'
const serviceImageVersion = '20260714-service-covers'
const canCreateOrders = computed(() => userStore.hasPermission('campus:order:create'))
const canManageServices = computed(() => userStore.hasPermission('campus:service:manage'))
const canViewReviews = computed(() => userStore.hasPermission('campus:review:view'))

const serviceLoading = ref(false)
const services = ref<CampusService[]>([])

const serviceQuery = reactive({
  pageNum: 1,
  pageSize: 20,
  keyword: '',
  category: '',
  status: undefined as number | undefined
})

const orderDialogVisible = ref(false)
const selectedOrderService = ref<CampusService | null>(null)

const serviceDialogVisible = ref(false)
const serviceForm = reactive<Partial<CampusService>>({})

const serviceReviewDialogVisible = ref(false)
const serviceReviewLoading = ref(false)
const selectedReviewServiceName = ref('')
const serviceReviews = ref<CampusServiceReview[]>([])

const serviceCoverImage = (source?: string) => {
  const image = source || fallbackImage
  const divider = image.includes('?') ? '&' : '?'
  return `${image}${divider}v=${serviceImageVersion}`
}

const handleServiceImageError = (event: Event) => {
  const target = event.target as HTMLImageElement
  if (target.dataset.fallbackApplied === '1') return
  target.dataset.fallbackApplied = '1'
  target.src = serviceCoverImage(fallbackImage)
}

const loadServices = async () => {
  serviceLoading.value = true
  try {
    const response = await getCampusServicePage({
      ...serviceQuery,
      category: serviceQuery.category || undefined,
      status: canManageServices.value ? undefined : 1
    })
    services.value = response.data.records
  } finally {
    serviceLoading.value = false
  }
}

const openOrderDialog = (service: CampusService) => {
  if (!userStore.isLoggedIn) {
    requireLoginAction('注册后即可下单并追踪订单进度')
    return
  }
  if (!canCreateOrders.value) {
    ElMessage.warning('当前账号暂无下单权限')
    return
  }
  selectedOrderService.value = service
  orderDialogVisible.value = true
}

const handleOrderSubmitted = async () => {
  await loadServices()
}

const openServiceDialog = (service?: CampusService) => {
  Object.assign(serviceForm, service || {
    id: undefined,
    name: '',
    category: '跑腿配送',
    description: '',
    basePrice: 0,
    coverImage: '',
    sort: 0,
    status: 1
  })
  serviceDialogVisible.value = true
}

const submitService = async () => {
  if (!serviceForm.name || !serviceForm.category) {
    ElMessage.warning('请填写服务名称和分类')
    return
  }
  if (serviceForm.id) {
    await updateCampusService(serviceForm.id, serviceForm)
  } else {
    await addCampusService(serviceForm)
  }
  ElMessage.success('保存成功')
  serviceDialogVisible.value = false
  await loadServices()
}

const handleToggleService = async (service: CampusService) => {
  if (!service.id) return
  await toggleCampusServiceStatus(service.id)
  ElMessage.success('状态已更新')
  await loadServices()
}

const openServiceDetail = (service: CampusService) => {
  if (service.id) router.push(`/campus-services/${service.id}`)
}

const openServiceReviewDialog = async (service: CampusService) => {
  if (!service.id) return
  selectedReviewServiceName.value = service.name
  serviceReviewDialogVisible.value = true
  serviceReviewLoading.value = true
  try {
    const response = await getCampusReviewPage({
      pageNum: 1,
      pageSize: 20,
      serviceId: service.id
    })
    serviceReviews.value = response.data.records
  } finally {
    serviceReviewLoading.value = false
  }
}

const formatDate = (value?: string) => value ? value.replace('T', ' ').slice(0, 16) : '-'

onMounted(async () => {
  await loadServices()
})
</script>

<style scoped>
.campus-page {
  color: var(--cs-color-text);
}

.page-title,
.section-header,
.service-top,
.service-actions,
.review-head {
  align-items: center;
  display: flex;
}

.page-title,
.section-header,
.service-top,
.review-head {
  justify-content: space-between;
}

.page-title {
  background: var(--cs-color-surface);
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-xl);
  box-shadow: var(--cs-shadow-sm);
  min-height: 132px;
  padding: var(--cs-space-6);
}

.page-title h2 {
  font-size: 30px;
  line-height: 1.2;
  margin: var(--cs-space-2) 0 0;
}

.page-title p {
  color: var(--cs-color-text-soft);
  margin: var(--cs-space-2) 0 0;
}

.section {
  margin-top: var(--cs-space-5);
}

.section {
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-lg);
  box-shadow: var(--cs-shadow-sm);
}

.toolbar {
  display: flex;
  flex-wrap: wrap;
  gap: var(--cs-space-3);
}

.service-card {
  background: var(--cs-color-surface);
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-lg);
  box-shadow: var(--cs-shadow-sm);
  margin-bottom: var(--cs-space-4);
  overflow: hidden;
  transition: transform 180ms ease, box-shadow 180ms ease, border-color 180ms ease;
}

.service-card:hover {
  border-color: var(--cs-color-border-strong);
  box-shadow: var(--cs-shadow-hover);
  transform: translateY(-2px);
}

.service-card img {
  aspect-ratio: 16 / 9;
  display: block;
  object-fit: cover;
  width: 100%;
}

.service-body {
  padding: var(--cs-space-4);
}

.service-name,
.strong-text {
  color: var(--cs-color-text);
  font-weight: 750;
}

.price {
  color: #d86d25;
  font-size: 18px;
  font-weight: 850;
}

.service-body p {
  -webkit-box-orient: vertical;
  -webkit-line-clamp: 2;
  color: var(--cs-color-text-soft);
  display: -webkit-box;
  line-height: 1.6;
  margin: var(--cs-space-3) 0;
  min-height: 44px;
  overflow: hidden;
}

.service-actions {
  flex-wrap: wrap;
  gap: var(--cs-space-2);
}

.service-meta {
  background: var(--cs-color-surface-soft);
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-md);
  color: var(--cs-color-muted);
  display: flex;
  flex-wrap: wrap;
  font-size: 12px;
  gap: var(--cs-space-3);
  margin-bottom: var(--cs-space-3);
  padding: 9px 10px;
}

.review-item {
  border-bottom: 1px solid var(--cs-color-border);
  padding: 14px 0;
}

.review-item:first-child {
  padding-top: 0;
}

.review-item:last-child {
  border-bottom: none;
}

.review-item p {
  color: var(--cs-color-text-soft);
  line-height: 1.7;
  margin: var(--cs-space-2) 0;
}

.muted {
  color: var(--cs-color-muted);
  font-size: 12px;
  margin-top: var(--cs-space-1);
}

@media (max-width: 900px) {
  .page-title,
  .section-header {
    align-items: flex-start;
    flex-direction: column;
    gap: var(--cs-space-4);
  }

  .toolbar {
    width: 100%;
  }
}

/* v4 interaction polish */
.card, .service-card { transition: transform .2s ease, box-shadow .2s ease; }
.card:hover, .service-card:hover { transform: translateY(-3px); }
.empty-tip { padding: 40px; text-align:center; }
</style>
