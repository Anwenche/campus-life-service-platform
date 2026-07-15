<template>
  <div class="address-page">
    <div class="page-title">
      <div>
        <h2>常用地址</h2>
        <p>维护宿舍、教学楼、快递站等下单常用地址</p>
      </div>
      <el-button type="primary" @click="openDialog()">新增地址</el-button>
    </div>

    <el-table :data="addresses" v-loading="loading" class="address-table">
      <el-table-column label="联系人" min-width="120">
        <template #default="{ row }">
          <div class="strong-text">{{ row.contactName }}</div>
          <div class="muted">{{ row.contactPhone }}</div>
        </template>
      </el-table-column>
      <el-table-column label="地址" min-width="280">
        <template #default="{ row }">
          <div>{{ row.detailAddress }}</div>
          <div class="muted">{{ [row.building, row.roomNo].filter(Boolean).join(' ') || '-' }}</div>
        </template>
      </el-table-column>
      <el-table-column label="默认" width="90">
        <template #default="{ row }">
          <el-tag v-if="row.isDefault === 1" type="success">默认</el-tag>
          <span v-else class="muted">-</span>
        </template>
      </el-table-column>
      <el-table-column label="更新时间" width="170">
        <template #default="{ row }">{{ formatDate(row.updatedAt) }}</template>
      </el-table-column>
      <el-table-column label="操作" width="230" fixed="right">
        <template #default="{ row }">
          <el-button link type="primary" @click="openDialog(row)">编辑</el-button>
          <el-button v-if="row.isDefault !== 1" link type="success" @click="handleSetDefault(row)">设为默认</el-button>
          <el-button link type="danger" @click="handleDelete(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-empty v-if="!loading && addresses.length === 0" description="还没有常用地址" />

    <el-dialog v-model="dialogVisible" :title="form.id ? '编辑地址' : '新增地址'" width="520px">
      <el-form :model="form" label-width="92px">
        <el-form-item label="联系人">
          <el-input v-model="form.contactName" placeholder="请输入联系人姓名" />
        </el-form-item>
        <el-form-item label="联系电话">
          <el-input v-model="form.contactPhone" placeholder="请输入联系电话" />
        </el-form-item>
        <el-form-item label="楼栋">
          <el-input v-model="form.building" placeholder="例如：3号宿舍楼" />
        </el-form-item>
        <el-form-item label="房间号">
          <el-input v-model="form.roomNo" placeholder="例如：305" />
        </el-form-item>
        <el-form-item label="详细地址">
          <el-input v-model="form.detailAddress" type="textarea" :rows="3" placeholder="写清楚校区、楼栋、房间或取送位置" />
        </el-form-item>
        <el-form-item label="默认地址">
          <el-switch v-model="isDefault" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submit">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  addCampusAddress,
  deleteCampusAddress,
  getCampusAddresses,
  setDefaultCampusAddress,
  updateCampusAddress,
  type CampusAddress
} from '@/api/campusService'

const loading = ref(false)
const addresses = ref<CampusAddress[]>([])
const dialogVisible = ref(false)
const form = reactive<Partial<CampusAddress>>({})

const isDefault = computed({
  get: () => form.isDefault === 1,
  set: (value: boolean) => {
    form.isDefault = value ? 1 : 0
  }
})

const loadAddresses = async () => {
  loading.value = true
  try {
    const response = await getCampusAddresses()
    addresses.value = response.data
  } finally {
    loading.value = false
  }
}

const openDialog = (address?: CampusAddress) => {
  Object.assign(form, address || {
    id: undefined,
    contactName: '',
    contactPhone: '',
    building: '',
    roomNo: '',
    detailAddress: '',
    isDefault: addresses.value.length === 0 ? 1 : 0
  })
  dialogVisible.value = true
}

const submit = async () => {
  if (!form.contactName || !form.contactPhone || !form.detailAddress) {
    ElMessage.warning('请填写联系人、联系电话和详细地址')
    return
  }
  if (form.id) {
    await updateCampusAddress(form.id, form)
  } else {
    await addCampusAddress(form)
  }
  ElMessage.success('保存成功')
  dialogVisible.value = false
  await loadAddresses()
}

const handleSetDefault = async (address: CampusAddress) => {
  if (!address.id) return
  await setDefaultCampusAddress(address.id)
  ElMessage.success('默认地址已更新')
  await loadAddresses()
}

const handleDelete = async (address: CampusAddress) => {
  if (!address.id) return
  await ElMessageBox.confirm('确定删除该地址吗？', '提示', { type: 'warning' })
  await deleteCampusAddress(address.id)
  ElMessage.success('删除成功')
  await loadAddresses()
}

const formatDate = (value?: string) => value ? value.replace('T', ' ').slice(0, 16) : '-'

onMounted(loadAddresses)
</script>

<style scoped>
.address-page {
  color: #303133;
}

.page-title {
  align-items: center;
  display: flex;
  justify-content: space-between;
}

.page-title h2 {
  font-size: 22px;
  margin: 0;
}

.page-title p {
  color: #909399;
  margin: 6px 0 0;
}

.address-table {
  margin-top: 16px;
}

.strong-text {
  font-weight: 600;
}

.muted {
  color: #909399;
  font-size: 12px;
  margin-top: 4px;
}
</style>
