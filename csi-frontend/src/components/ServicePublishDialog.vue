<template>
  <el-dialog
    v-model="visible"
    class="service-publish-dialog"
    :close-on-click-modal="false"
    :title="dialogTitle"
    width="920px"
    @close="handleClose"
  >
    <div v-loading="loading" class="publish-shell">
      <el-steps :active="step" finish-status="success" simple>
        <el-step title="填写需求" />
        <el-step title="确认信息" />
        <el-step title="发布成功" />
      </el-steps>

      <template v-if="service">
        <section v-if="step === 0" class="publish-step">
          <div class="service-summary">
            <div>
              <span class="summary-kicker">{{ schema.scene }}</span>
              <h3>{{ service.name }}</h3>
              <p>{{ service.description || '选择地址、时间和关键需求后即可发布。' }}</p>
            </div>
            <strong>￥{{ Number(service.basePrice || 0).toFixed(2) }}</strong>
          </div>

          <div v-if="recentOrders.length > 0" class="publish-block">
            <div class="block-title">
              <span>最近使用</span>
              <small>同类需求可一键复用，敏感信息不会带入</small>
            </div>
            <div class="recent-grid">
              <button
                v-for="order in recentOrders"
                :key="order.id"
                class="recent-card"
                type="button"
                @click="reuseOrder(order)"
              >
                <strong>{{ order.title }}</strong>
                <span>{{ order.pickupAddress || '未填写取件地点' }} → {{ order.deliveryAddress || '未填写送达地点' }}</span>
                <small>{{ relativeTime(order.createdAt) }}使用</small>
              </button>
            </div>
          </div>

          <div class="publish-grid">
            <div class="publish-main">
              <div class="publish-block">
                <div class="block-title">
                  <span>需求信息</span>
                  <small>按服务类型只保留必要字段</small>
                </div>
                <el-form label-position="top">
                  <el-form-item label="需求标题">
                    <el-input v-model="form.title" :placeholder="schema.titlePlaceholder" />
                  </el-form-item>

                  <div class="field-grid">
                    <el-form-item
                      v-for="field in schema.fields"
                      :key="field.key"
                      :label="field.label"
                      :class="{ wide: field.type === 'textarea' }"
                    >
                      <el-input
                        v-if="field.type === 'text'"
                        v-model="payload[field.key]"
                        :placeholder="field.placeholder"
                        :show-password="field.sensitive"
                      />
                      <el-input
                        v-else-if="field.type === 'textarea'"
                        v-model="payload[field.key]"
                        type="textarea"
                        :rows="3"
                        :placeholder="field.placeholder"
                      />
                      <el-input-number
                        v-else-if="field.type === 'number'"
                        v-model="payload[field.key]"
                        :min="field.min ?? 0"
                        :precision="0"
                        style="width: 100%"
                      />
                      <el-select
                        v-else-if="field.type === 'select'"
                        v-model="payload[field.key]"
                        placeholder="请选择"
                        style="width: 100%"
                      >
                        <el-option
                          v-for="option in field.options || []"
                          :key="option.value"
                          :label="option.label"
                          :value="option.value"
                        />
                      </el-select>
                      <el-switch
                        v-else-if="field.type === 'switch'"
                        v-model="payload[field.key]"
                        active-text="接受"
                        inactive-text="不接受"
                      />
                    </el-form-item>
                  </div>

                  <el-form-item label="补充说明">
                    <el-input
                      v-model="form.description"
                      type="textarea"
                      :rows="3"
                      :placeholder="schema.descriptionPlaceholder"
                    />
                  </el-form-item>
                </el-form>
              </div>

              <div class="publish-block">
                <div class="block-title">
                  <span>预约时间</span>
                  <small>{{ schema.timeLabel }}</small>
                </div>
                <div class="shortcut-row">
                  <button
                    v-for="shortcut in schema.timeShortcuts"
                    :key="shortcut.value"
                    class="shortcut-btn"
                    :class="{ active: form.timePreference === shortcut.value }"
                    type="button"
                    @click="selectTimeShortcut(shortcut.value)"
                  >
                    {{ shortcut.label }}
                  </button>
                </div>
                <el-date-picker
                  v-if="needsCustomTime"
                  v-model="form.appointmentTime"
                  type="datetime"
                  value-format="YYYY-MM-DDTHH:mm:ss"
                  placeholder="选择具体时间"
                  style="width: 100%; margin-top: 12px"
                />
              </div>
            </div>

            <aside class="publish-side">
              <div class="publish-block">
                <div class="block-title">
                  <span>{{ schema.pickupLabel }}</span>
                  <small>{{ schema.pickupHint }}</small>
                </div>
                <div class="address-list">
                  <button
                    v-for="choice in pickupChoices"
                    :key="choice.key"
                    class="address-card"
                    :class="{ selected: form.pickupKey === choice.key }"
                    type="button"
                    @click="selectLocation('pickup', choice)"
                  >
                    <span>{{ choice.title }}</span>
                    <small>{{ choice.subtitle }}</small>
                    <em>{{ choice.tag }}</em>
                  </button>
                </div>
              </div>

              <div class="publish-block">
                <div class="block-title">
                  <span>{{ schema.deliveryLabel }}</span>
                  <small>{{ schema.deliveryHint }}</small>
                </div>
                <div class="address-list">
                  <button
                    v-for="choice in deliveryChoices"
                    :key="choice.key"
                    class="address-card"
                    :class="{ selected: form.deliveryKey === choice.key }"
                    type="button"
                    @click="selectLocation('delivery', choice)"
                  >
                    <span>{{ choice.title }}</span>
                    <small>{{ choice.subtitle }}</small>
                    <em>{{ choice.tag }}</em>
                  </button>
                </div>
                <div class="address-actions">
                  <el-button size="small" @click="openAddressEditor()">新增地址</el-button>
                  <el-button v-if="selectedOwnAddress" size="small" @click="openAddressEditor(selectedOwnAddress)">编辑选中地址</el-button>
                  <el-button v-if="selectedOwnAddress && selectedOwnAddress.isDefault !== 1" size="small" @click="makeDefault(selectedOwnAddress)">设为默认</el-button>
                </div>
              </div>

              <div class="publish-block">
                <div class="block-title">
                  <span>联系电话</span>
                  <small>默认使用资料或地址号码</small>
                </div>
                <div class="phone-list">
                  <button
                    v-for="option in phoneOptions"
                    :key="option.phone"
                    class="phone-chip"
                    :class="{ active: form.contactPhone === option.phone }"
                    type="button"
                    @click="form.contactPhone = option.phone"
                  >
                    {{ option.maskedPhone }}
                    <span>{{ option.source }}</span>
                  </button>
                </div>
                <el-input
                  v-if="changePhone"
                  v-model="form.contactPhone"
                  maxlength="11"
                  placeholder="输入其他手机号"
                  style="margin-top: 10px"
                />
                <el-button link type="primary" @click="changePhone = !changePhone">
                  {{ changePhone ? '收起' : '更换号码' }}
                </el-button>
              </div>
            </aside>
          </div>
        </section>

        <section v-else-if="step === 1" class="publish-step confirm-step">
          <div class="confirm-card">
            <h3>确认发布信息</h3>
            <dl>
              <dt>服务名称</dt>
              <dd>{{ service.name }}</dd>
              <dt>需求标题</dt>
              <dd>{{ form.title }}</dd>
              <dt>{{ schema.pickupLabel }}</dt>
              <dd>{{ form.pickupAddress || '-' }}</dd>
              <dt>{{ schema.deliveryLabel }}</dt>
              <dd>{{ form.deliveryAddress || '-' }}</dd>
              <dt>联系电话</dt>
              <dd>{{ maskPhone(form.contactPhone) }}</dd>
              <dt>{{ schema.timeLabel }}</dt>
              <dd>{{ formatTime(form.appointmentTime) }}</dd>
              <dt>服务费</dt>
              <dd>￥{{ Number(service.basePrice || 0).toFixed(2) }}</dd>
              <dt>补充说明</dt>
              <dd>{{ form.description || '无' }}</dd>
            </dl>
            <div class="payload-preview">
              <span v-for="field in schema.fields" :key="field.key">
                {{ field.label }}：{{ field.sensitive && payload[field.key] ? '已填写' : formatPayloadValue(payload[field.key]) }}
              </span>
            </div>
          </div>
        </section>

        <section v-else class="publish-step success-step">
          <div class="success-card">
            <div class="success-icon">✓</div>
            <h3>发布成功</h3>
            <p>订单已进入待接单状态，服务人员接单后会更新进度。</p>
            <dl>
              <dt>订单号</dt>
              <dd>{{ successOrder?.orderNo }}</dd>
              <dt>当前状态</dt>
              <dd>{{ successOrder?.statusName || '待接单' }}</dd>
              <dt>预计响应</dt>
              <dd>{{ estimateResponseText }}</dd>
            </dl>
            <div class="success-actions">
              <el-button type="primary" @click="goOrders">查看订单</el-button>
              <el-button @click="closeAfterSuccess">继续浏览服务</el-button>
            </div>
          </div>
        </section>
      </template>
    </div>

    <template #footer>
      <template v-if="step === 0">
        <el-button @click="visible = false">取消</el-button>
        <el-button type="primary" @click="goConfirm">下一步</el-button>
      </template>
      <template v-else-if="step === 1">
        <el-button @click="step = 0">返回修改</el-button>
        <el-button type="primary" :loading="submitting" @click="submitOrder">确认发布</el-button>
      </template>
    </template>
  </el-dialog>

  <el-dialog v-model="addressDialogVisible" :title="addressForm.id ? '编辑地址' : '新增地址'" width="520px">
    <el-form :model="addressForm" label-width="92px">
      <el-form-item label="联系人">
        <el-input v-model="addressForm.contactName" />
      </el-form-item>
      <el-form-item label="手机号">
        <el-input v-model="addressForm.contactPhone" maxlength="11" />
      </el-form-item>
      <el-form-item label="校区">
        <el-input v-model="addressForm.campusName" placeholder="例如：主校区" />
      </el-form-item>
      <el-form-item label="楼栋地点">
        <el-input v-model="addressForm.building" placeholder="例如：3号宿舍楼" />
      </el-form-item>
      <el-form-item label="房间补充">
        <el-input v-model="addressForm.roomNo" placeholder="例如：501 / 一楼大厅" />
      </el-form-item>
      <el-form-item label="详细地址">
        <el-input v-model="addressForm.detailAddress" />
      </el-form-item>
      <el-form-item label="标签">
        <el-input v-model="addressForm.addressTag" placeholder="宿舍 / 教学楼 / 常用" />
      </el-form-item>
      <el-form-item label="默认地址">
        <el-switch v-model="isEditingDefault" />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="addressDialogVisible = false">取消</el-button>
      <el-button type="primary" @click="saveAddress">保存</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { computed, reactive, ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  addCampusAddress,
  addCampusOrder,
  getCampusPublishContext,
  setDefaultCampusAddress,
  updateCampusAddress,
  type CampusAddress,
  type CampusPublishPhoneOption,
  type CampusPublicLocation,
  type CampusService,
  type CampusServiceOrder
} from '@/api/campusService'
import { getServicePublishSchema, type TimeShortcut } from '@/utils/servicePublishSchema'

interface LocationChoice {
  key: string
  type: 'address' | 'public'
  id?: number | string
  title: string
  subtitle: string
  detailAddress: string
  phone?: string
  tag?: string
  raw?: CampusAddress | CampusPublicLocation
}

const props = defineProps<{
  modelValue: boolean
  service: CampusService | null
}>()

const emit = defineEmits<{
  'update:modelValue': [value: boolean]
  submitted: [order: CampusServiceOrder]
}>()

const router = useRouter()
const visible = computed({
  get: () => props.modelValue,
  set: (value: boolean) => emit('update:modelValue', value)
})
const schema = computed(() => getServicePublishSchema(props.service))
const dialogTitle = computed(() => props.service ? `发布${props.service.name}` : '发布服务需求')
const draftKey = computed(() => props.service?.id ? `campus-publish-draft:${props.service.id}` : '')
const step = ref(0)
const loading = ref(false)
const submitting = ref(false)
const changePhone = ref(false)
const addressDialogVisible = ref(false)
const isEditingDefault = ref(false)
const successOrder = ref<CampusServiceOrder | null>(null)
const addresses = ref<CampusAddress[]>([])
const publicLocations = ref<CampusPublicLocation[]>([])
const phoneOptions = ref<CampusPublishPhoneOption[]>([])
const recentOrders = ref<CampusServiceOrder[]>([])

const form = reactive({
  title: '',
  description: '',
  pickupKey: '',
  deliveryKey: '',
  pickupAddressId: undefined as number | string | undefined,
  deliveryAddressId: undefined as number | string | undefined,
  pickupAddress: '',
  deliveryAddress: '',
  contactPhone: '',
  appointmentTime: '',
  timePreference: ''
})
const payload = reactive<Record<string, any>>({})
const addressForm = reactive<Partial<CampusAddress>>({})

const needsCustomTime = computed(() => form.timePreference === 'custom')
const estimateResponseText = computed(() => {
  if (!props.service) return '15分钟内'
  const text = `${props.service.name}${props.service.category}`
  if (text.includes('报修')) return '后勤人员会尽快确认'
  if (text.includes('学习')) return '同学接单后确认时间'
  return '约15分钟内'
})

const ownAddressChoices = computed<LocationChoice[]>(() => addresses.value.map((address) => ({
  key: `address:${address.id}`,
  type: 'address',
  id: address.id,
  title: address.building || address.detailAddress,
  subtitle: [address.campusName, address.roomNo, address.detailAddress].filter(Boolean).join(' · '),
  detailAddress: addressText(address),
  phone: address.contactPhone,
  tag: address.isDefault === 1 ? '默认' : (address.addressTag || '常用'),
  raw: address
})))

const publicChoices = computed<LocationChoice[]>(() => publicLocations.value.map((location) => ({
  key: `public:${location.addressName}`,
  type: 'public',
  title: location.addressName,
  subtitle: [location.campusName, location.detailAddress].filter(Boolean).join(' · '),
  detailAddress: location.detailAddress,
  phone: location.contactPhone,
  tag: location.addressTag || '公共地点',
  raw: location
})))

const pickupChoices = computed(() => [...publicChoices.value, ...ownAddressChoices.value].slice(0, 8))
const deliveryChoices = computed(() => [...ownAddressChoices.value, ...publicChoices.value].slice(0, 8))
const selectedOwnAddress = computed(() => {
  const key = form.deliveryKey || form.pickupKey
  const choice = ownAddressChoices.value.find((item) => item.key === key)
  return choice?.raw as CampusAddress | undefined
})

watch(() => props.modelValue, async (opened) => {
  if (opened) {
    await openFlow()
  }
})

const openFlow = async () => {
  if (!props.service?.id) return
  step.value = 0
  successOrder.value = null
  resetForm()
  loading.value = true
  try {
    const response = await getCampusPublishContext(props.service.id)
    addresses.value = response.data.addresses || []
    publicLocations.value = response.data.publicLocations || []
    phoneOptions.value = response.data.phoneOptions || []
    recentOrders.value = response.data.recentOrders || []
    bootstrapDefaults()
    await maybeRestoreDraft()
  } finally {
    loading.value = false
  }
}

const resetForm = () => {
  form.title = ''
  form.description = ''
  form.pickupKey = ''
  form.deliveryKey = ''
  form.pickupAddressId = undefined
  form.deliveryAddressId = undefined
  form.pickupAddress = ''
  form.deliveryAddress = ''
  form.contactPhone = ''
  form.appointmentTime = ''
  form.timePreference = ''
  Object.keys(payload).forEach((key) => delete payload[key])
  schema.value.fields.forEach((field) => {
    payload[field.key] = field.type === 'switch' ? false : field.type === 'number' && field.min != null ? field.min : ''
  })
}

const bootstrapDefaults = () => {
  const firstPickup = pickupChoices.value[0]
  const defaultAddress = ownAddressChoices.value.find((item) => (item.raw as CampusAddress)?.isDefault === 1) || ownAddressChoices.value[0]
  if (firstPickup) selectLocation('pickup', firstPickup)
  if (defaultAddress) selectLocation('delivery', defaultAddress)
  if (!form.contactPhone && phoneOptions.value[0]) {
    form.contactPhone = phoneOptions.value[0].phone
  }
  selectTimeShortcut(schema.value.timeShortcuts[0]?.value || 'asap')
}

const maybeRestoreDraft = async () => {
  if (!draftKey.value) return
  const raw = localStorage.getItem(draftKey.value)
  if (!raw) return
  try {
    await ElMessageBox.confirm('发现上次未提交的需求，是否恢复？', '恢复草稿', {
      confirmButtonText: '恢复',
      cancelButtonText: '不用'
    })
    const draft = JSON.parse(raw)
    Object.assign(form, draft.form || {})
    Object.assign(payload, draft.payload || {})
  } catch {
    localStorage.removeItem(draftKey.value)
  }
}

const handleClose = () => {
  if (step.value === 2 || submitting.value) {
    return
  }
  if (hasDraftContent()) {
    localStorage.setItem(draftKey.value, JSON.stringify({
      form: { ...form },
      payload: safePayload()
    }))
  }
}

const hasDraftContent = () => form.title || form.description || Object.values(safePayload()).some(Boolean)
const safePayload = () => {
  const copy: Record<string, any> = {}
  schema.value.fields.forEach((field) => {
    if (!field.sensitive) {
      copy[field.key] = payload[field.key]
    }
  })
  return copy
}

const selectLocation = (role: 'pickup' | 'delivery', choice: LocationChoice) => {
  if (role === 'pickup') {
    form.pickupKey = choice.key
    form.pickupAddress = choice.detailAddress
    form.pickupAddressId = choice.type === 'address' ? choice.id : undefined
  } else {
    form.deliveryKey = choice.key
    form.deliveryAddress = choice.detailAddress
    form.deliveryAddressId = choice.type === 'address' ? choice.id : undefined
  }
  if (!form.contactPhone && choice.phone) {
    form.contactPhone = choice.phone
  }
}

const selectTimeShortcut = (value: string) => {
  form.timePreference = value
  const shortcut = schema.value.timeShortcuts.find((item) => item.value === value)
  if (!shortcut?.needsCustom) {
    form.appointmentTime = makeShortcutTime(shortcut)
  }
}

const makeShortcutTime = (shortcut?: TimeShortcut) => {
  const date = new Date()
  if (shortcut?.days) {
    date.setDate(date.getDate() + shortcut.days)
    date.setHours(10, 0, 0, 0)
  } else {
    date.setMinutes(date.getMinutes() + (shortcut?.minutes || 30))
  }
  return toLocalDateTime(date)
}

const goConfirm = () => {
  const missing = schema.value.fields.find((field) => field.required && !payload[field.key])
  if (!form.title) {
    ElMessage.warning('请填写需求标题')
    return
  }
  if (missing) {
    ElMessage.warning(`请填写${missing.label}`)
    return
  }
  if (!form.appointmentTime) {
    ElMessage.warning('请选择预约时间')
    return
  }
  if (!form.contactPhone) {
    ElMessage.warning('请选择或填写联系电话')
    return
  }
  step.value = 1
}

const submitOrder = async () => {
  if (!props.service?.id) return
  submitting.value = true
  try {
    const response = await addCampusOrder({
      serviceId: props.service.id,
      title: form.title,
      description: composeDescription(),
      pickupAddressId: form.pickupAddressId,
      deliveryAddressId: form.deliveryAddressId,
      pickupAddress: form.pickupAddress,
      deliveryAddress: form.deliveryAddress,
      contactPhone: form.contactPhone,
      appointmentTime: form.appointmentTime,
      timePreference: form.timePreference,
      servicePayload: JSON.stringify(payload),
      fee: props.service.basePrice || 0
    })
    localStorage.removeItem(draftKey.value)
    successOrder.value = response.data
    step.value = 2
    emit('submitted', response.data)
  } finally {
    submitting.value = false
  }
}

const composeDescription = () => {
  const fieldText = schema.value.fields
    .map((field) => {
      const value = payload[field.key]
      if (!value && value !== false) return ''
      return `${field.label}：${field.sensitive ? '已填写' : formatPayloadValue(value)}`
    })
    .filter(Boolean)
    .join('；')
  return [fieldText, form.description].filter(Boolean).join('\n')
}

const reuseOrder = (order: CampusServiceOrder) => {
  form.title = order.title || form.title
  form.description = order.description || ''
  form.pickupAddress = order.pickupAddress || ''
  form.deliveryAddress = order.deliveryAddress || ''
  form.contactPhone = order.contactPhone || form.contactPhone
  if (order.pickupAddressId) form.pickupAddressId = order.pickupAddressId
  if (order.deliveryAddressId) form.deliveryAddressId = order.deliveryAddressId
  selectTimeShortcut(schema.value.timeShortcuts[0]?.value || 'asap')
  if (order.servicePayload) {
    try {
      const orderPayload = JSON.parse(order.servicePayload)
      schema.value.fields.forEach((field) => {
        if (!field.sensitive && orderPayload[field.key] != null) {
          payload[field.key] = orderPayload[field.key]
        }
      })
    } catch {
      // Ignore older orders without structured payload.
    }
  }
  ElMessage.success('已带入最近需求，可继续修改')
}

const openAddressEditor = (address?: CampusAddress) => {
  Object.assign(addressForm, address || {
    id: undefined,
    contactName: '',
    contactPhone: form.contactPhone || '',
    campusName: '主校区',
    building: '',
    roomNo: '',
    detailAddress: '',
    addressTag: '常用',
    isDefault: 0
  })
  isEditingDefault.value = addressForm.isDefault === 1
  addressDialogVisible.value = true
}

const saveAddress = async () => {
  addressForm.isDefault = isEditingDefault.value ? 1 : 0
  if (addressForm.id) {
    await updateCampusAddress(addressForm.id, addressForm)
  } else {
    await addCampusAddress(addressForm)
  }
  ElMessage.success('地址已保存')
  addressDialogVisible.value = false
  await openFlow()
}

const makeDefault = async (address: CampusAddress) => {
  if (!address.id) return
  await setDefaultCampusAddress(address.id)
  ElMessage.success('默认地址已更新')
  await openFlow()
}

const goOrders = async () => {
  visible.value = false
  await router.push('/campus-orders')
}

const closeAfterSuccess = () => {
  visible.value = false
}

const addressText = (address: CampusAddress) => {
  return [address.campusName, address.building, address.roomNo, address.detailAddress]
    .filter(Boolean)
    .filter((item, index, arr) => arr.indexOf(item) === index)
    .join(' ')
}

const formatPayloadValue = (value: any) => {
  if (value === true) return '是'
  if (value === false) return '否'
  if (value === 0) return '0'
  return value || '-'
}

const maskPhone = (phone?: string) => {
  if (!phone || phone.length < 7) return phone || '-'
  return `${phone.slice(0, 3)}****${phone.slice(-4)}`
}

const formatTime = (value?: string) => value ? value.replace('T', ' ').slice(0, 16) : '-'
const toLocalDateTime = (date: Date) => {
  const pad = (value: number) => String(value).padStart(2, '0')
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())}T${pad(date.getHours())}:${pad(date.getMinutes())}:00`
}

const relativeTime = (value?: string) => {
  if (!value) return '最近'
  const diff = Date.now() - new Date(value).getTime()
  const days = Math.max(0, Math.floor(diff / 86400000))
  if (days <= 0) return '今天'
  if (days === 1) return '昨天'
  return `${days}天前`
}
</script>

<style scoped>
.publish-shell {
  min-height: 360px;
}

.publish-step {
  padding-top: 18px;
}

.service-summary,
.publish-block,
.confirm-card,
.success-card {
  background: var(--cs-color-surface);
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-lg);
}

.service-summary {
  align-items: center;
  display: flex;
  justify-content: space-between;
  margin-bottom: 14px;
  padding: 18px;
}

.service-summary h3,
.confirm-card h3,
.success-card h3 {
  margin: 4px 0 6px;
}

.service-summary p,
.block-title small,
.address-card small,
.recent-card span,
.recent-card small,
.success-card p {
  color: var(--cs-color-text-soft);
}

.summary-kicker {
  color: var(--cs-color-primary);
  font-size: 13px;
  font-weight: 700;
}

.service-summary strong {
  color: #d9651f;
  font-size: 24px;
}

.publish-grid {
  display: grid;
  gap: 16px;
  grid-template-columns: minmax(0, 1fr) 320px;
}

.publish-main,
.publish-side {
  display: grid;
  gap: 16px;
}

.publish-block {
  padding: 16px;
}

.block-title {
  display: flex;
  flex-direction: column;
  gap: 4px;
  margin-bottom: 12px;
}

.block-title span {
  color: var(--cs-color-text);
  font-weight: 800;
}

.field-grid {
  display: grid;
  gap: 0 12px;
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.field-grid .wide {
  grid-column: 1 / -1;
}

.address-list,
.phone-list,
.shortcut-row,
.recent-grid {
  display: grid;
  gap: 10px;
}

.recent-grid {
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

.address-card,
.recent-card,
.phone-chip,
.shortcut-btn {
  background: #fff;
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-md);
  color: var(--cs-color-text);
  cursor: pointer;
  text-align: left;
  transition: border-color .18s ease, box-shadow .18s ease, transform .18s ease;
}

.address-card,
.recent-card {
  display: flex;
  flex-direction: column;
  gap: 5px;
  padding: 12px;
}

.address-card.selected,
.phone-chip.active,
.shortcut-btn.active {
  border-color: var(--cs-color-primary);
  box-shadow: 0 0 0 3px rgba(36, 168, 128, .12);
}

.address-card:hover,
.recent-card:hover,
.shortcut-btn:hover {
  transform: translateY(-1px);
}

.address-card em {
  color: var(--cs-color-primary);
  font-size: 12px;
  font-style: normal;
  font-weight: 700;
}

.address-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin-top: 10px;
}

.phone-list {
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.phone-chip,
.shortcut-btn {
  padding: 9px 11px;
}

.phone-chip span {
  color: var(--cs-color-text-soft);
  display: block;
  font-size: 12px;
  margin-top: 2px;
}

.shortcut-row {
  grid-template-columns: repeat(5, minmax(0, 1fr));
}

.confirm-card {
  margin: 0 auto;
  max-width: 720px;
  padding: 24px;
}

.confirm-card dl,
.success-card dl {
  display: grid;
  gap: 12px 18px;
  grid-template-columns: 120px 1fr;
}

.confirm-card dt,
.success-card dt {
  color: var(--cs-color-text-soft);
}

.confirm-card dd,
.success-card dd {
  margin: 0;
}

.payload-preview {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-top: 18px;
}

.payload-preview span {
  background: var(--cs-color-surface-muted);
  border-radius: 999px;
  color: var(--cs-color-text-soft);
  font-size: 13px;
  padding: 6px 10px;
}

.success-card {
  margin: 0 auto;
  max-width: 520px;
  padding: 30px;
  text-align: center;
}

.success-icon {
  align-items: center;
  background: rgba(36, 168, 128, .12);
  border-radius: 999px;
  color: var(--cs-color-primary);
  display: inline-flex;
  font-size: 28px;
  font-weight: 900;
  height: 58px;
  justify-content: center;
  width: 58px;
}

.success-card dl {
  margin: 20px 0;
  text-align: left;
}

.success-actions {
  display: flex;
  gap: 10px;
  justify-content: center;
}

@media (max-width: 820px) {
  :deep(.service-publish-dialog) {
    margin: 0;
    width: 100% !important;
  }

  .publish-grid,
  .field-grid,
  .recent-grid,
  .shortcut-row {
    grid-template-columns: 1fr;
  }
}
</style>
