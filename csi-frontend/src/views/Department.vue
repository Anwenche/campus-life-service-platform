<template>
  <div>
    <div class="toolbar">
      <el-input
        v-model="params.keyword"
        clearable
        placeholder="请输入学院或组织名称搜索"
        :style="{ width: '280px' }"
        @input="handleKeywordChange"
      />
      <el-button type="primary" @click="showAddDialog">新增组织</el-button>
      <el-button
        v-if="multipleSelection.length > 0"
        type="danger"
        @click="handleDeleteAll"
      >
        批量删除
      </el-button>
    </div>

    <el-table
      v-loading="loading"
      :data="tableData"
      style="width: 100%"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" />
      <el-table-column prop="id" label="编号" width="90" />
      <el-table-column prop="name" label="学院/组织名称" />
      <el-table-column label="成员人数" width="120">
        <template #default="scope">
          <router-link
            v-if="scope.row.id"
            class="employee-count-link"
            :to="{
              path: '/employee',
              query: {
                departmentId: scope.row.id,
                departmentName: scope.row.name
              }
            }"
          >
            {{ scope.row.employeeCount ?? 0 }} 人
          </router-link>
          <span v-else>{{ scope.row.employeeCount ?? 0 }} 人</span>
        </template>
      </el-table-column>
      <el-table-column label="上级组织">
        <template #default="scope">
          {{ getParentName(scope.row.parentId) }}
        </template>
      </el-table-column>
      <el-table-column prop="sort" label="排序" width="90" />
      <el-table-column label="创建时间" width="180">
        <template #default="scope">
          {{ formatDateTime(scope.row.createdAt) }}
        </template>
      </el-table-column>
      <el-table-column fixed="right" label="操作" width="180">
        <template #default="scope">
          <el-button type="primary" @click="showEditDialog(scope.row)">编辑</el-button>
          <el-button type="danger" @click="deleteDepartmentById(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-pagination
      v-model:current-page="params.pageNum"
      v-model:page-size="params.pageSize"
      :total="total"
      :page-sizes="[10, 20, 30, 50]"
      background
      layout="total, sizes, prev, pager, next, jumper"
      @size-change="handleSizeChange"
      @current-change="loadDepartments"
    />

    <el-dialog v-model="dialogVisible" :title="dialogType === 'add' ? '新增组织' : '编辑组织'" width="500">
      <el-form :model="departmentForm" label-width="100px">
        <el-form-item label="组织名称">
          <el-input v-model="departmentForm.name" placeholder="请输入学院或组织名称" />
        </el-form-item>
        <el-form-item label="上级组织">
          <el-select
            v-model="departmentForm.parentId"
            clearable
            placeholder="请选择上级组织"
            style="width: 100%"
          >
            <el-option
              v-for="item in parentOptions"
              :key="item.id"
              :label="item.name"
              :value="item.id"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="排序">
          <el-input-number v-model="departmentForm.sort" :min="0" :max="999" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="saveDepartment">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script lang="ts" setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  addDepartment,
  deleteDepartment,
  deleteDepartmentsByIds,
  getDepartmentList,
  getDepartmentPage,
  updateDepartment,
  type Department,
  type PageParams
} from '@/api/department'

const createEmptyDepartment = (): Department => ({
  name: '',
  parentId: undefined,
  sort: 0
})

const loading = ref(false)
const tableData = ref<Department[]>([])
const allDepartments = ref<Department[]>([])
const total = ref(0)
const dialogVisible = ref(false)
const dialogType = ref<'add' | 'edit'>('add')
const departmentForm = ref<Department>(createEmptyDepartment())
const multipleSelection = ref<Array<number | string>>([])
const params = reactive<PageParams>({
  pageNum: 1,
  pageSize: 10,
  keyword: ''
})

const parentOptions = computed(() => {
  return allDepartments.value.filter((item) => item.id !== departmentForm.value.id)
})

const loadDepartments = async () => {
  loading.value = true
  try {
    const response = await getDepartmentPage({
      pageNum: params.pageNum,
      pageSize: params.pageSize,
      keyword: params.keyword
    })
    tableData.value = response.data.records
    total.value = response.data.total
  } finally {
    loading.value = false
  }
}

const loadDepartmentOptions = async () => {
  const response = await getDepartmentList()
  allDepartments.value = response.data
}

onMounted(() => {
  loadDepartments()
  loadDepartmentOptions()
})

const handleKeywordChange = () => {
  params.pageNum = 1
  loadDepartments()
}

const handleSizeChange = (val: number) => {
  params.pageSize = val
  params.pageNum = 1
  loadDepartments()
}

const handleSelectionChange = (val: Department[]) => {
  multipleSelection.value = val
    .map((item) => item.id)
    .filter((id): id is number | string => id !== undefined)
}

const showAddDialog = () => {
  departmentForm.value = createEmptyDepartment()
  dialogType.value = 'add'
  dialogVisible.value = true
}

const showEditDialog = (department: Department) => {
  departmentForm.value = { ...department }
  dialogType.value = 'edit'
  dialogVisible.value = true
}

const saveDepartment = async () => {
  if (!departmentForm.value.name.trim()) {
    ElMessage.warning('组织名称不能为空')
    return
  }

  if (dialogType.value === 'add') {
    const response = await addDepartment(departmentForm.value)
    ElMessage.success(response.data)
  } else if (departmentForm.value.id) {
    const response = await updateDepartment(departmentForm.value.id, departmentForm.value)
    ElMessage.success(response.data)
  }

  dialogVisible.value = false
  await loadDepartments()
  await loadDepartmentOptions()
}

const deleteDepartmentById = async (id: number | string | undefined) => {
  if (!id) return
  await ElMessageBox.confirm('确定删除这个学院或组织吗？', '提示', {
    type: 'warning'
  })
  const response = await deleteDepartment(id)
  ElMessage.success(response.data)
  await loadDepartments()
  await loadDepartmentOptions()
}

const handleDeleteAll = async () => {
  await ElMessageBox.confirm('确定批量删除选中的学院或组织吗？', '提示', {
    type: 'warning'
  })
  const response = await deleteDepartmentsByIds(multipleSelection.value)
  ElMessage.success(response.data)
  multipleSelection.value = []
  await loadDepartments()
  await loadDepartmentOptions()
}

const getParentName = (parentId?: number | string) => {
  if (!parentId) return '-'
  return allDepartments.value.find((item) => String(item.id) === String(parentId))?.name || '-'
}

const formatDateTime = (value?: string) => {
  return value ? value.replace('T', ' ').slice(0, 16) : '-'
}
</script>

<style scoped>
.toolbar {
  align-items: center;
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-bottom: 16px;
}

.employee-count-link {
  color: var(--el-color-primary);
  text-decoration: none;
}

.employee-count-link:hover {
  text-decoration: underline;
}
</style>
