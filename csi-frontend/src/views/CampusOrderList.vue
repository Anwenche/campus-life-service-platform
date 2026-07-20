<template>
  <div class="order-page">
    <section class="page-hero">
      <div>
        <span class="cs-kicker">{{ canManageOrders ? '订单处理' : '我的订单' }}</span>
        <h2>{{ canManageOrders ? '待办订单队列' : '服务进度' }}</h2>
        <p>{{ canManageOrders ? '接单、处理、完成，一张表看清状态。' : '查看需求是否接单、处理中或已完成。' }}</p>
      </div>
      <el-button type="primary" size="large" @click="router.push('/campus-services')">立即下单</el-button>
    </section>

    <el-row :gutter="16" class="stats-row">
      <el-col v-for="item in statCards" :key="item.label" :xs="12" :md="6">
        <el-card class="stat-card">
          <div class="stat-label">{{ item.label }}</div>
          <div class="stat-number" :class="item.className">{{ item.value }}</div>
        </el-card>
      </el-col>
    </el-row>

    <el-card class="section">
      <template #header>
        <div class="section-header">
          <span>订单记录</span>
          <div class="toolbar">
            <el-input
              v-model="query.keyword"
              clearable
              placeholder="搜索标题、说明或手机号"
              style="width: 230px"
              @keyup.enter="loadOrders"
              @clear="loadOrders"
            />
            <el-select v-model="query.status" clearable placeholder="全部状态" style="width: 140px" @change="loadOrders">
              <el-option label="已取消" :value="0" />
              <el-option label="待接单" :value="1" />
              <el-option label="配送中" :value="2" />
              <el-option label="已完成" :value="3" />
            </el-select>
            <el-button type="primary" @click="loadOrders">筛选</el-button>
          </div>
        </div>
      </template>

      <el-empty
        v-if="!loading && orders.length === 0"
        description="暂无符合条件的订单"
        :image-size="120"
      >
        <el-button type="primary" @click="resetFilters">清空筛选</el-button>
      </el-empty>

      <el-table v-else :data="orders" v-loading="loading" class="order-table" style="width: 100%">
        <el-table-column prop="orderNo" label="订单号" min-width="150" />
        <el-table-column label="服务" min-width="170">
          <template #default="{ row }">
            <div class="strong-text">{{ row.serviceName }}</div>
            <div class="muted">{{ row.serviceCategory }}</div>
          </template>
        </el-table-column>
        <el-table-column prop="title" label="需求标题" min-width="180" show-overflow-tooltip />
        <el-table-column v-if="canManageOrders" prop="userName" label="下单人" width="110" />
        <el-table-column prop="assigneeName" label="处理人" width="110" />
        <el-table-column label="费用" width="100">
          <template #default="{ row }">￥{{ Number(row.fee || 0).toFixed(2) }}</template>
        </el-table-column>
        <el-table-column label="状态" width="110">
          <template #default="{ row }">
            <el-tag :type="statusTagType(row.status)">{{ orderStatusText(row) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="预约时间" min-width="160">
          <template #default="{ row }">{{ formatDate(row.appointmentTime) }}</template>
        </el-table-column>
        <el-table-column label="操作" width="230" fixed="right">
          <template #default="{ row }">
            <el-button link type="primary" @click="openDetail(row)">详情</el-button>
            <el-button v-if="canAcceptOrders && row.status === 1" link type="primary" @click="handleOrderStatus(row, 2)">接单</el-button>
            <el-button v-if="canAcceptOrders && row.status === 2" link type="success" @click="handleOrderStatus(row, 3)">送达</el-button>
            <el-button v-if="canReviewOrder(row)" link type="primary" @click="openReviewDialog(row)">评价</el-button>
            <el-tag v-if="row.reviewed" size="small" type="success">已评价</el-tag>
            <el-button v-if="row.status === 1 && canCancelOrder(row)" link type="danger" @click="handleOrderStatus(row, 0)">取消</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        v-model:current-page="query.pageNum"
        v-model:page-size="query.pageSize"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        class="pagination"
        @size-change="loadOrders"
        @current-change="loadOrders"
      />
    </el-card>

    <el-dialog v-model="detailDialogVisible" title="订单详情" width="620px">
      <el-descriptions v-if="selectedOrder" :column="1" border>
        <el-descriptions-item label="订单号">{{ selectedOrder.orderNo }}</el-descriptions-item>
        <el-descriptions-item label="服务项目">{{ selectedOrder.serviceName }} / {{ selectedOrder.serviceCategory }}</el-descriptions-item>
        <el-descriptions-item label="订单状态">
          <el-tag :type="statusTagType(selectedOrder.status)">{{ orderStatusText(selectedOrder) }}</el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="需求标题">{{ selectedOrder.title }}</el-descriptions-item>
        <el-descriptions-item label="需求说明">{{ selectedOrder.description || '-' }}</el-descriptions-item>
        <el-descriptions-item label="取件地点">{{ selectedOrder.pickupAddress || '-' }}</el-descriptions-item>
        <el-descriptions-item label="送达地点">{{ selectedOrder.deliveryAddress || '-' }}</el-descriptions-item>
        <el-descriptions-item label="联系电话">{{ selectedOrder.contactPhone || '-' }}</el-descriptions-item>
        <el-descriptions-item label="预约时间">{{ formatDate(selectedOrder.appointmentTime) }}</el-descriptions-item>
        <el-descriptions-item label="预计完成">{{ orderPayload(selectedOrder).estimatedArrival || formatDate(selectedOrder.appointmentTime) }}</el-descriptions-item>
        <el-descriptions-item label="创建时间">{{ formatDate(selectedOrder.createdAt) }}</el-descriptions-item>
        <el-descriptions-item label="支付方式">{{ orderPayload(selectedOrder).paymentMethod || '微信支付（模拟）' }}</el-descriptions-item>
        <el-descriptions-item label="配送状态">{{ orderStatusText(selectedOrder) }}</el-descriptions-item>
        <el-descriptions-item label="服务人员">{{ selectedOrder.assigneeName || '待接单后显示' }}</el-descriptions-item>
        <el-descriptions-item label="备注">{{ selectedOrder.remark || '-' }}</el-descriptions-item>
      </el-descriptions>
    </el-dialog>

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
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  addCampusReview,
  getCampusOrderPage,
  getCampusOrderStats,
  updateCampusOrderStatus,
  type CampusOrderStats,
  type CampusServiceOrder,
  type CampusServiceReview
} from '@/api/campusService'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()
const loading = ref(false)
const orders = ref<CampusServiceOrder[]>([])
const total = ref(0)
const canAcceptOrders = computed(() => userStore.hasPermission('campus:order:manage'))
const canManageOrders = computed(() => userStore.hasPermission('campus:order:manage'))
const canCreateReviews = computed(() => userStore.hasPermission('campus:review:create'))
const stats = reactive<CampusOrderStats>({
  total: 0,
  pending: 0,
  processing: 0,
  finished: 0,
  canceled: 0
})

const query = reactive({
  pageNum: 1,
  pageSize: 10,
  keyword: '',
  status: undefined as number | undefined
})

const selectedOrder = ref<CampusServiceOrder | null>(null)
const detailDialogVisible = ref(false)
const reviewDialogVisible = ref(false)
const reviewOrderTitle = ref('')
const reviewForm = reactive<Partial<CampusServiceReview>>({
  rating: 5,
  content: ''
})

const statCards = computed(() => [
  { label: '全部订单', value: stats.total, className: '' },
  { label: '待接单', value: stats.pending, className: 'warning' },
  { label: '配送中', value: stats.processing, className: 'primary' },
  { label: '已完成', value: stats.finished, className: 'success' }
])

const resetFilters = () => {
  query.keyword = ''
  query.status = undefined
  query.pageNum = 1
  loadOrders()
}

const loadOrders = async () => {
  loading.value = true
  try {
    const response = await getCampusOrderPage({
      ...query,
      keyword: query.keyword || undefined
    })
    orders.value = response.data.records
    total.value = response.data.total
  } finally {
    loading.value = false
  }
}

const loadStats = async () => {
  const response = await getCampusOrderStats()
  Object.assign(stats, response.data)
}

const openDetail = (order: CampusServiceOrder) => {
  selectedOrder.value = order
  detailDialogVisible.value = true
}

const handleOrderStatus = async (order: CampusServiceOrder, status: number) => {
  if (!order.id) return
  const statusText = status === 0 ? '取消' : status === 2 ? '接单' : '确认送达'
  await ElMessageBox.confirm(`确定${statusText}该订单吗？`, '提示', { type: 'warning' })
  await updateCampusOrderStatus(order.id, { status })
  ElMessage.success('订单状态已更新')
  await Promise.all([loadOrders(), loadStats()])
}

const canCancelOrder = (order: CampusServiceOrder) => {
  if (canManageOrders.value) return true
  return String(order.userId) === String(userStore.user?.userId)
}

const canReviewOrder = (order: CampusServiceOrder) => {
  return canCreateReviews.value
    && order.status === 3
    && !order.reviewed
    && String(order.userId) === String(userStore.user?.userId)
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
}

const statusTagType = (status?: number) => {
  if (status === 0) return 'info'
  if (status === 2) return 'warning'
  if (status === 3) return 'success'
  return 'primary'
}

const orderStatusText = (order: CampusServiceOrder) => {
  if (order.status === 0) return '已取消'
  if (order.status === 2) return '配送中'
  if (order.status === 3 && !order.reviewed) return '待评价'
  if (order.status === 3) return '已完成'
  return order.statusName || '待接单'
}

const orderPayload = (order: CampusServiceOrder) => {
  if (!order.servicePayload) return {} as Record<string, any>
  try {
    return JSON.parse(order.servicePayload) as Record<string, any>
  } catch {
    return {} as Record<string, any>
  }
}

const formatDate = (value?: string) => value ? value.replace('T', ' ').slice(0, 16) : '-'

onMounted(async () => {
  await Promise.all([loadOrders(), loadStats()])
})
</script>

<style scoped>
.order-page {
  color: var(--cs-color-text);
}

.page-hero {
  align-items: center;
  background: var(--cs-color-surface);
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-xl);
  box-shadow: var(--cs-shadow-sm);
  color: var(--cs-color-text);
  display: flex;
  justify-content: space-between;
  min-height: 150px;
  padding: 26px 30px;
}

.page-hero h2 {
  font-size: 30px;
  margin: 12px 0 0;
}

.page-hero p {
  color: var(--cs-color-text-soft);
  margin: 6px 0 0;
}

.stats-row,
.section {
  margin-top: 16px;
}

.stat-card,
.section {
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-lg);
  box-shadow: var(--cs-shadow-sm);
}

.stat-card {
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.stat-card:hover {
  box-shadow: var(--cs-shadow-md);
  transform: translateY(-2px);
}

.stat-label {
  color: var(--cs-color-muted);
  font-size: 14px;
}

.stat-number {
  font-size: 28px;
  font-weight: 800;
  margin-top: 8px;
}

.stat-number.success {
  color: var(--cs-color-success);
}

.stat-number.warning {
  color: var(--cs-color-warning);
}

.stat-number.primary {
  color: var(--cs-color-accent);
}

.section-header {
  align-items: center;
  display: flex;
  justify-content: space-between;
}

.toolbar {
  align-items: center;
  display: flex;
  gap: 10px;
}

.strong-text {
  color: var(--cs-color-text);
  font-weight: 700;
}

.muted {
  color: var(--cs-color-muted);
  font-size: 12px;
  margin-top: 4px;
}

.pagination {
  justify-content: flex-end;
  margin-top: 16px;
}

@media (max-width: 760px) {
  .page-hero,
  .section-header,
  .toolbar {
    align-items: stretch;
    flex-direction: column;
  }

  .page-hero {
    gap: 18px;
    padding: 22px 20px;
  }

  .page-hero h2 {
    font-size: 26px;
  }

  .toolbar {
    margin-top: 12px;
  }

  .toolbar :deep(.el-input),
  .toolbar :deep(.el-select) {
    width: 100% !important;
  }

  .pagination {
    justify-content: center;
    overflow-x: auto;
  }
}
</style>
