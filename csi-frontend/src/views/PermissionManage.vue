<template>
  <div class="permission-page">
    <div class="page-title">
      <div>
        <h2>权限管理</h2>
        <p>通过角色和权限码控制不同用户可以使用的平台功能</p>
      </div>
      <el-button type="primary" @click="loadAll">刷新</el-button>
    </div>

    <el-row :gutter="16" class="section-row">
      <el-col :xs="24" :lg="10">
        <el-card>
          <template #header>校园用户角色分配</template>
          <div class="toolbar">
            <el-input
              v-model="employeeQuery.keyword"
              clearable
              placeholder="搜索用户名或邮箱"
              @keyup.enter="loadEmployees"
              @clear="loadEmployees"
            />
            <el-button type="primary" @click="loadEmployees">查询</el-button>
          </div>
          <el-table
            :data="employees"
            v-loading="employeeLoading"
            highlight-current-row
            style="width: 100%; margin-top: 12px"
            @current-change="handleEmployeeChange"
          >
            <el-table-column prop="username" label="账号" min-width="100" />
            <el-table-column prop="realName" label="姓名" min-width="100" />
            <el-table-column prop="position" label="身份/专业" min-width="120" show-overflow-tooltip />
            <el-table-column label="状态" width="80">
              <template #default="{ row }">
                <el-tag :type="row.status === 1 ? 'success' : 'danger'">{{ row.status === 1 ? '启用' : '禁用' }}</el-tag>
              </template>
            </el-table-column>
          </el-table>
          <el-pagination
            v-model:current-page="employeeQuery.pageNum"
            v-model:page-size="employeeQuery.pageSize"
            :total="employeeTotal"
            layout="total, prev, pager, next"
            class="pagination"
            @current-change="loadEmployees"
          />
        </el-card>
      </el-col>

      <el-col :xs="24" :lg="14">
        <el-card>
          <template #header>
            <div class="card-header">
              <span>{{ currentEmployee ? `${currentEmployee.realName || currentEmployee.username} 的角色` : '选择左侧用户后分配角色' }}</span>
              <el-button
                type="primary"
                :disabled="!currentEmployee"
                @click="submitRoles"
              >
                保存角色
              </el-button>
            </div>
          </template>
          <el-checkbox-group v-model="selectedRoleIds" class="role-grid">
            <el-checkbox
              v-for="role in roles"
              :key="role.id"
              :label="role.id"
              border
            >
              <div class="role-name">{{ role.roleName }}</div>
              <div class="role-code">{{ role.roleCode }}</div>
              <div class="role-desc">{{ role.description }}</div>
            </el-checkbox>
          </el-checkbox-group>
        </el-card>

        <el-card class="section">
          <template #header>权限码说明</template>
          <el-table :data="permissions" v-loading="permissionLoading" style="width: 100%">
            <el-table-column prop="module" label="模块" width="120" />
            <el-table-column prop="permissionName" label="权限名称" width="140" />
            <el-table-column prop="permissionCode" label="权限码" width="190" />
            <el-table-column prop="description" label="说明" min-width="220" show-overflow-tooltip />
          </el-table>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue'
import { ElMessage } from 'element-plus'
import { getEmployeePage, type Employee } from '@/api/employee'
import {
  getEmployeeRoles,
  getPermissionList,
  getRoleList,
  updateEmployeeRoles,
  type SysPermission,
  type SysRole
} from '@/api/permission'

const employeeLoading = ref(false)
const permissionLoading = ref(false)
const employees = ref<Employee[]>([])
const roles = ref<SysRole[]>([])
const permissions = ref<SysPermission[]>([])
const currentEmployee = ref<Employee | null>(null)
const selectedRoleIds = ref<Array<number | string>>([])
const employeeTotal = ref(0)

const employeeQuery = reactive({
  pageNum: 1,
  pageSize: 8,
  keyword: ''
})

const loadEmployees = async () => {
  employeeLoading.value = true
  try {
    const response = await getEmployeePage(employeeQuery)
    employees.value = response.data.records
    employeeTotal.value = response.data.total
  } finally {
    employeeLoading.value = false
  }
}

const loadRoles = async () => {
  const response = await getRoleList()
  roles.value = response.data
}

const loadPermissions = async () => {
  permissionLoading.value = true
  try {
    const response = await getPermissionList()
    permissions.value = response.data
  } finally {
    permissionLoading.value = false
  }
}

const handleEmployeeChange = async (employee?: Employee) => {
  if (!employee?.id) return
  currentEmployee.value = employee
  const response = await getEmployeeRoles(employee.id)
  selectedRoleIds.value = response.data.map(role => role.id)
}

const submitRoles = async () => {
  if (!currentEmployee.value?.id) return
  await updateEmployeeRoles(currentEmployee.value.id, selectedRoleIds.value)
  ElMessage.success('角色已保存')
}

const loadAll = async () => {
  await Promise.all([loadEmployees(), loadRoles(), loadPermissions()])
}

onMounted(loadAll)
</script>

<style scoped>
.permission-page {
  color: #303133;
}

.page-title,
.card-header,
.toolbar {
  align-items: center;
  display: flex;
}

.page-title,
.card-header {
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

.section-row,
.section {
  margin-top: 16px;
}

.toolbar {
  gap: 10px;
}

.role-grid {
  display: grid;
  gap: 12px;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
}

.role-grid :deep(.el-checkbox) {
  height: auto;
  margin-right: 0;
  padding: 12px;
  white-space: normal;
}

.role-name {
  font-weight: 600;
}

.role-code {
  color: #409eff;
  font-size: 12px;
  margin-top: 4px;
}

.role-desc {
  color: #909399;
  font-size: 12px;
  line-height: 18px;
  margin-top: 6px;
}

.pagination {
  justify-content: flex-end;
  margin-top: 14px;
}
</style>
