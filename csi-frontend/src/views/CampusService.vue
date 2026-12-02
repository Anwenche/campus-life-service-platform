<template>
  <div class="campus-page">
    <div class="page-title">
      <div>
        <span class="cs-kicker">服务大厅</span>
        <h2>找人帮忙，或处理订单</h2>
        <p>按场景筛选服务，提交需求后可在订单里追踪进度。</p>
      </div>
      <el-button v-if="canManageServices" type="primary" @click="openServiceDialog()">发布服务</el-button>
    </div>

    <el-row v-if="userStore.isLoggedIn" :gutter="16" class="stats-row">
      <el-col :xs="12" :md="6">
        <el-card>
          <div class="stat-label">全部订单</div>
          <div class="stat-number">{{ stats.total }}</div>
        </el-card>
      </el-col>
      <el-col :xs="12" :md="6">
        <el-card>
          <div class="stat-label">待接单</div>
          <div class="stat-number warning">{{ stats.pending }}</div>
        </el-card>
      </el-col>
      <el-col :xs="12" :md="6">
        <el-card>
          <div class="stat-label">进行中</div>
          <div class="stat-number primary">{{ stats.processing }}</div>
        </el-card>
      </el-col>
      <el-col :xs="12" :md="6">
        <el-card>
          <div class="stat-label">已完成</div>
          <div class="stat-number success">{{ stats.finished }}</div>
        </el-card>
      </el-col>
    </el-row>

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

      <el-empty
        v-if="!serviceLoading && !services.length"
        description="暂无匹配服务，换个关键词试试"
        class="service-empty"
      />
      <el-row v-else :gutter="16" v-loading="serviceLoading" class="service-grid">
        <el-col v-for="service in services" :key="service.id" :xs="24" :sm="12" :lg="8">
          <div class="service-card">
            <div class="service-cover">
              <img :src="serviceCoverImage(service.coverImage)" :alt="service.name" @error="handleServiceImageError" />
              <el-tag class="cover-tag" effect="dark">{{ service.category }}</el-tag>
            </div>
            <div class="service-body">
              <div class="service-top">
                <div>
                  <div class="service-name">{{ service.name }}</div>
                  <el-tag size="small" round>{{ service.category }}</el-tag>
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
                <el-button type="primary" @click="openOrderDialog(service)">发布需求</el-button>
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

    <el-card v-if="userStore.isLoggedIn" class="section">
      <template #header>
        <div class="section-header">
          <span>{{ canManageOrders ? '全部服务订单' : '我的服务订单' }}</span>
          <div class="toolbar">
            <el-input
              v-model="orderQuery.keyword"
              clearable
              placeholder="搜索订单"
              style="width: 220px"
              @keyup.enter="loadOrders"
              @clear="loadOrders"
            />
            <el-select v-model="orderQuery.status" clearable placeholder="全部状态" style="width: 140px" @change="loadOrders">
              <el-option label="已取消" :value="0" />
              <el-option label="待接单" :value="1" />
              <el-option label="进行中" :value="2" />
              <el-option label="已完成" :value="3" />
            </el-select>
            <el-button type="primary" @click="loadOrders">查询</el-button>
          </div>
        </div>
      </template>

      <el-table :data="orders" v-loading="orderLoading" style="width: 100%">
        <el-table-column prop="orderNo" label="订单号" width="150" />
        <el-table-column label="服务" min-width="150">
          <template #default="{ row }">
            <div class="strong-text">{{ row.serviceName }}</div>
            <div class="muted">{{ row.serviceCategory }}</div>
          </template>
        </el-table-column>
        <el-table-column prop="title" label="需求标题" min-width="180" show-overflow-tooltip />
        <el-table-column prop="userName" label="下单人" width="100" />
        <el-table-column prop="assigneeName" label="处理人" width="100" />
        <el-table-column label="费用" width="90">
          <template #default="{ row }">￥{{ Number(row.fee || 0).toFixed(2) }}</template>
        </el-table-column>
        <el-table-column label="状态" width="100">
          <template #default="{ row }">
            <el-tag :type="statusTagType(row.status)">{{ row.statusName }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="预约时间" width="160">
          <template #default="{ row }">{{ formatDate(row.appointmentTime) }}</template>
        </el-table-column>
        <el-table-column label="操作" width="220" fixed="right">
          <template #default="{ row }">
            <el-button v-if="canAcceptOrders && row.status === 1" link type="primary" @click="handleOrderStatus(row, 2)">接单</el-button>
            <el-button v-if="canAcceptOrders && row.status === 2" link type="success" @click="handleOrderStatus(row, 3)">完成</el-button>
            <el-button v-if="canReviewOrder(row)" link type="primary" @click="openReviewDialog(row)">评价</el-button>
            <el-tag v-if="row.reviewed" size="small" type="success">已评价</el-tag>
            <el-button v-if="row.status === 1" link type="danger" @click="handleOrderStatus(row, 0)">取消</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        v-model:current-page="orderQuery.pageNum"
        v-model:page-size="orderQuery.pageSize"
        :total="orderTotal"
        layout="total, sizes, prev, pager, next, jumper"
        class="pagination"
        @size-change="loadOrders"
        @current-change="loadOrders"
      />
    </el-card>

    <ServicePublishDialog
      v-model="orderDialogVisible"
      :service="selectedOrderService"
      @submitted="handleOrderSubmitted"
    />

    <el-dialog v-model="reviewDialogVisible" title="服务评价" width="480px">
      <el-form :model="reviewForm" label-width="76px">
        <el-form-item label="订单">
          <el-input v-model="reviewOrderTitle" disabled />
        </el-form-item>
        <el-form-item label="评分">
          <el-rate v-model="reviewForm.rating" />
        </el-form-item>
        <el-form-item label="评价">
          <el-input v-model="reviewForm.content" type="textarea" :rows="4" placeholder="说说这次服务体验" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="reviewDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitReview">提交评价</el-button>
      </template>
    </el-dialog>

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
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  addCampusReview,
  addCampusService,
  getCampusOrderPage,
  getCampusOrderStats,
  getCampusReviewPage,
  getCampusServicePage,
  toggleCampusServiceStatus,
  updateCampusOrderStatus,
  updateCampusService,
  type CampusOrderStats,
  type CampusService,
  type CampusServiceOrder,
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
const canAcceptOrders = computed(() => userStore.hasPermission('campus:order:manage'))
const canManageOrders = computed(() => userStore.hasPermission('campus:order:manage'))
const canManageServices = computed(() => userStore.hasPermission('campus:service:manage'))
const canCreateReviews = computed(() => userStore.hasPermission('campus:review:create'))
const canViewReviews = computed(() => userStore.hasPermission('campus:review:view'))

const serviceLoading = ref(false)
const orderLoading = ref(false)
const services = ref<CampusService[]>([])
const orders = ref<CampusServiceOrder[]>([])
const orderTotal = ref(0)
const stats = reactive<CampusOrderStats>({
  total: 0,
  pending: 0,
  processing: 0,
  finished: 0,
  canceled: 0
})

const serviceQuery = reactive({
  pageNum: 1,
  pageSize: 20,
  keyword: '',
  category: '',
  status: undefined as number | undefined
})

const orderQuery = reactive({
  pageNum: 1,
  pageSize: 10,
  keyword: '',
  status: undefined as number | undefined
})

const orderDialogVisible = ref(false)
const selectedOrderService = ref<CampusService | null>(null)

const serviceDialogVisible = ref(false)
const serviceForm = reactive<Partial<CampusService>>({})

const reviewDialogVisible = ref(false)
const reviewOrderTitle = ref('')
const reviewForm = reactive<Partial<CampusServiceReview>>({
  rating: 5,
  content: ''
})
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

const loadOrders = async () => {
  if (!userStore.isLoggedIn) return
  orderLoading.value = true
  try {
    const response = await getCampusOrderPage({
      ...orderQuery,
      keyword: orderQuery.keyword || undefined
    })
    orders.value = response.data.records
    orderTotal.value = response.data.total
  } finally {
    orderLoading.value = false
  }
}

const loadStats = async () => {
  if (!userStore.isLoggedIn) return
  const response = await getCampusOrderStats()
  Object.assign(stats, response.data)
}

const openOrderDialog = (service: CampusService) => {
  if (!userStore.isLoggedIn) {
    requireLoginAction('注册后即可发布需求并追踪订单进度')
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
  await Promise.all([loadOrders(), loadStats()])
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

const handleOrderStatus = async (order: CampusServiceOrder, status: number) => {
  if (!order.id) return
  const statusText = status === 0 ? '取消' : status === 2 ? '接单' : '完成'
  await ElMessageBox.confirm(`确定${statusText}该订单吗？`, '提示', { type: 'warning' })
  await updateCampusOrderStatus(order.id, { status })
  ElMessage.success('订单状态已更新')
  await Promise.all([loadOrders(), loadStats()])
}

const openReviewDialog = (order: CampusServiceOrder) => {
  reviewOrderTitle.value = `${order.serviceName || '校园服务'} - ${order.title || order.orderNo || ''}`
  Object.assign(reviewForm, {
    orderId: order.id,
    rating: 5,
    content: ''
  })
  reviewDialogVisible.value = true
}

const submitReview = async () => {
  if (!reviewForm.orderId || !reviewForm.rating || !reviewForm.content) {
    ElMessage.warning('请填写评分和评价内容')
    return
  }
  await addCampusReview(reviewForm)
  ElMessage.success('评价提交成功')
  reviewDialogVisible.value = false
  await loadOrders()
  await loadServices()
}

const canReviewOrder = (order: CampusServiceOrder) => {
  const loginUserId = userStore.user?.userId
  return canCreateReviews.value
    && order.status === 3
    && !order.reviewed
    && loginUserId != null
    && String(order.userId) === String(loginUserId)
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

const statusTagType = (status?: number) => {
  if (status === 0) return 'info'
  if (status === 2) return 'warning'
  if (status === 3) return 'success'
  return 'primary'
}

const formatDate = (value?: string) => value ? value.replace('T', ' ').slice(0, 16) : '-'

onMounted(async () => {
  await Promise.all([loadServices(), loadOrders(), loadStats()])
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

.stats-row,
.section {
  margin-top: var(--cs-space-5);
}

.section,
.stats-row :deep(.el-card) {
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-lg);
  box-shadow: var(--cs-shadow-sm);
}

.stat-label {
  color: var(--cs-color-muted);
  font-size: 13px;
}

.stat-number {
  color: var(--cs-color-text);
  font-size: 28px;
  font-weight: 850;
  margin-top: var(--cs-space-2);
}

.stat-number.primary {
  color: var(--cs-color-accent);
}

.stat-number.success {
  color: var(--cs-color-success);
}

.stat-number.warning {
  color: var(--cs-color-warning);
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

.service-cover {
  position: relative;
  overflow: hidden;
}

.service-card img {
  aspect-ratio: 16 / 9;
  display: block;
  object-fit: cover;
  width: 100%;
  transition: transform 260ms ease;
}

.service-card:hover img {
  transform: scale(1.04);
}

.cover-tag {
  position: absolute;
  left: 12px;
  bottom: 12px;
  backdrop-filter: blur(4px);
}

.service-empty {
  padding: 48px 0;
}

.service-grid {
  min-height: 180px;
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
  display: flex;
  flex-wrap: wrap;
  gap: var(--cs-space-2);
}

.service-actions :deep(.el-button) {
  border-radius: 10px;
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

.pagination {
  justify-content: flex-end;
  margin-top: var(--cs-space-4);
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
</style>
