<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { employeeApi } from '@/api/employee';
import type { PageResult } from '@/types/common';
import type { Employee } from '@/types/employee'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus, Search, Edit, Trash2, User } from 'lucide-vue-next'

const router = useRouter()

const tableData = ref<Employee[]>([])
const total = ref(0)
const pageNum = ref(1)
const pageSize = ref(10)
const keyword = ref('')
const loading = ref(false)

const statusMap: Record<number, string> = {
  0: '禁用',
  1: '正常'
}

const statusClass: Record<number, string> = {
  0: 'bg-red-100 text-red-600',
  1: 'bg-green-100 text-green-600'
}

onMounted(() => {
  loadData()
})

async function loadData() {
  loading.value = true
  try {
    const result: PageResult<Employee> = await employeeApi.page(pageNum.value, pageSize.value, keyword.value)
    tableData.value = result.records
    total.value = result.total
  } catch (error) {
    ElMessage.error('加载失败')
  } finally {
    loading.value = false
  }
}

function handleSearch() {
  pageNum.value = 1
  loadData()
}

function handleCreate() {
  router.push('/employees/create')
}

function handleEdit(id: number) {
  router.push(`/employees/${id}/edit`)
}

async function handleDelete(id: number) {
  try {
    await ElMessageBox.confirm('确定要删除该员工吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消'
    })
    await employeeApi.delete(id)
    ElMessage.success('删除成功')
    loadData()
  } catch (error) {
    // 用户取消
  }
}

function handlePageChange(page: number) {
  pageNum.value = page
  loadData()
}

</script>

<template>
  <div class="bg-white rounded-card shadow-card p-6">
    <div class="flex items-center justify-between mb-6">
      <h2 class="text-lg font-semibold text-gray-800">员工列表</h2>
      <button
        @click="handleCreate"
        class="flex items-center space-x-2 px-4 py-2 bg-gradient-to-r from-primary-500 to-cyan-500 text-white rounded-lg hover:from-primary-600 hover:to-cyan-600 transition-all shadow-lg hover:shadow-xl"
      >
        <Plus class="w-4 h-4" />
        <span>新增员工</span>
      </button>
    </div>

    <div class="flex items-center space-x-4 mb-6">
      <div class="flex-1 relative">
        <Search class="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
        <input
          v-model="keyword"
          @keyup.enter="handleSearch"
          type="text"
          placeholder="搜索用户名、姓名、邮箱..."
          class="w-full pl-10 pr-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
        />
      </div>
      <button
        @click="handleSearch"
        class="px-4 py-2 bg-gray-100 text-gray-700 rounded-lg hover:bg-gray-200 transition-colors"
      >
        搜索
      </button>
    </div>

    <div class="overflow-x-auto">
      <table class="w-full">
        <thead>
          <tr class="border-b border-gray-200">
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">姓名</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">用户名</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">邮箱</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">部门</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">职位</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">状态</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">操作</th>
          </tr>
        </thead>
        <tbody>
          <tr 
            v-for="item in tableData" 
            :key="item.id"
            class="border-b border-gray-100 hover:bg-gray-50 transition-colors"
          >
            <td class="py-4 px-4">
              <div class="flex items-center space-x-3">
                <img 
                  :src="item.avatar || 'https://api.dicebear.com/7.x/avataaars/svg?seed=' + item.id" 
                  :alt="item.realName"
                  class="w-8 h-8 rounded-full object-cover bg-gray-200"
                />
                <span class="font-medium text-gray-800">{{ item.realName }}</span>
              </div>
            </td>
            <td class="py-4 px-4 text-gray-600">{{ item.username }}</td>
            <td class="py-4 px-4 text-gray-600">{{ item.email }}</td>
            <td class="py-4 px-4 text-gray-600">{{ item.departmentName || '-' }}</td>
            <td class="py-4 px-4 text-gray-600">{{ item.position || '-' }}</td>
            <td class="py-4 px-4">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', statusClass[item.status]]">
                {{ statusMap[item.status] }}
              </span>
            </td>
            <td class="py-4 px-4">
              <div class="flex items-center space-x-2">
                <button
                  @click="handleEdit(item.id)"
                  class="p-2 text-blue-500 hover:text-blue-600 hover:bg-blue-50 rounded-lg transition-colors"
                  title="编辑"
                >
                  <Edit class="w-4 h-4" />
                </button>
                <button
                  @click="handleDelete(item.id)"
                  class="p-2 text-red-500 hover:text-red-600 hover:bg-red-50 rounded-lg transition-colors"
                  title="删除"
                >
                  <Trash2 class="w-4 h-4" />
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>

      <div v-if="tableData.length === 0" class="text-center py-12">
        <User class="w-12 h-12 text-gray-300 mx-auto mb-4" />
        <p class="text-gray-500">暂无数据</p>
      </div>
    </div>

    <div class="flex items-center justify-between mt-6">
      <p class="text-sm text-gray-500">共 {{ total }} 条记录</p>
      <div class="flex items-center space-x-2">
        <button
          @click="pageNum > 1 && handlePageChange(pageNum - 1)"
          :disabled="pageNum <= 1"
          class="px-3 py-1 border border-gray-200 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          上一页
        </button>
        <span class="px-3 py-1 text-sm text-gray-600">{{ pageNum }}</span>
        <button
          @click="pageNum * pageSize < total && handlePageChange(pageNum + 1)"
          :disabled="pageNum * pageSize >= total"
          class="px-3 py-1 border border-gray-200 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          下一页
        </button>
      </div>
    </div>
  </div>
</template>
