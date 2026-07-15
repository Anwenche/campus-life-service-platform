<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { employeeApi } from '@/api/employee'
import type { EmployeeCreateRequest, EmployeeUpdateRequest, Employee } from '@/types/employee'
import { ElMessage } from 'element-plus'
import { ArrowLeft, Save } from 'lucide-vue-next'

const router = useRouter()
const route = useRoute()

const isEdit = ref(false)
const employeeId = ref<number | null>(null)

const form = reactive({
  username: '',
  password: '',
  realName: '',
  email: '',
  phone: '',
  avatar: '',
  departmentId: null as number | null,
  position: '',
  status: 1
})

const passwordVisible = ref(false)

onMounted(async () => {
  const id = route.params.id
  if (id) {
    isEdit.value = true
    employeeId.value = Number(id)
    await loadEmployee()
  }
})

async function loadEmployee() {
  try {
    const employee: Employee = await employeeApi.getById(employeeId.value!)
    form.username = employee.username
    form.realName = employee.realName
    form.email = employee.email
    form.phone = employee.phone
    form.avatar = employee.avatar
    form.departmentId = employee.departmentId
    form.position = employee.position
    form.status = employee.status
  } catch (error) {
    ElMessage.error('加载失败')
    router.push('/employees')
  }
}

async function handleSubmit() {
  if (!form.username || !form.realName) {
    ElMessage.error('请填写必填项')
    return
  }

  try {
    if (isEdit.value) {
      const data: EmployeeUpdateRequest = {
        username: form.username,
        realName: form.realName,
        email: form.email,
        phone: form.phone,
        avatar: form.avatar,
        departmentId: form.departmentId ?? undefined,
        position: form.position,
        status: form.status
      }
      if (form.password) {
        data.password = form.password
      }
      await employeeApi.update(employeeId.value!, data)
      ElMessage.success('更新成功')
    } else {
      if (!form.password) {
        ElMessage.error('请设置密码')
        return
      }
      const data: EmployeeCreateRequest = {
        username: form.username,
        password: form.password,
        realName: form.realName,
        email: form.email,
        phone: form.phone,
        avatar: form.avatar,
        departmentId: form.departmentId ?? undefined,
        position: form.position,
        status: form.status
      }
      await employeeApi.create(data)
      ElMessage.success('创建成功')
    }
    router.push('/employees')
  } catch (error) {
    ElMessage.error('操作失败')
  }
}

function handleCancel() {
  router.push('/employees')
}
</script>

<template>
  <div class="bg-white rounded-card shadow-card p-6">
    <div class="flex items-center space-x-4 mb-6">
      <button
        @click="handleCancel"
        class="p-2 text-gray-500 hover:text-gray-700 hover:bg-gray-100 rounded-lg transition-colors"
      >
        <ArrowLeft class="w-5 h-5" />
      </button>
      <h2 class="text-lg font-semibold text-gray-800">{{ isEdit ? '编辑员工' : '新增员工' }}</h2>
    </div>

    <form @submit.prevent="handleSubmit" class="space-y-6">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">用户名 *</label>
          <input
            v-model="form.username"
            type="text"
            placeholder="请输入用户名"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">{{ isEdit ? '新密码' : '密码 *' }}</label>
          <div class="relative">
            <input
              v-model="form.password"
              :type="passwordVisible ? 'text' : 'password'"
              :placeholder="isEdit ? '不修改请留空' : '请输入密码'"
              class="w-full px-4 py-2 pr-10 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
            />
            <button
              type="button"
              @click="passwordVisible = !passwordVisible"
              class="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600"
            >
              {{ passwordVisible ? '隐藏' : '显示' }}
            </button>
          </div>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">姓名 *</label>
          <input
            v-model="form.realName"
            type="text"
            placeholder="请输入姓名"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">邮箱</label>
          <input
            v-model="form.email"
            type="email"
            placeholder="请输入邮箱"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">手机号</label>
          <input
            v-model="form.phone"
            type="tel"
            placeholder="请输入手机号"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">职位</label>
          <input
            v-model="form.position"
            type="text"
            placeholder="请输入职位"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">部门ID</label>
          <input
            v-model.number="form.departmentId"
            type="number"
            placeholder="请输入部门ID"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">状态</label>
          <select
            v-model="form.status"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          >
            <option :value="1">正常</option>
            <option :value="0">禁用</option>
          </select>
        </div>

        <div class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-2">头像URL</label>
          <input
            v-model="form.avatar"
            type="text"
            placeholder="请输入头像URL"
            class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          />
        </div>
      </div>

      <div class="flex items-center justify-end space-x-4 pt-4">
        <button
          type="button"
          @click="handleCancel"
          class="px-6 py-2 text-gray-600 bg-gray-100 rounded-lg hover:bg-gray-200 transition-colors"
        >
          取消
        </button>
        <button
          type="submit"
          class="flex items-center space-x-2 px-6 py-2 bg-gradient-to-r from-primary-500 to-cyan-500 text-white rounded-lg hover:from-primary-600 hover:to-cyan-600 transition-all"
        >
          <Save class="w-4 h-4" />
          <span>{{ isEdit ? '保存修改' : '创建' }}</span>
        </button>
      </div>
    </form>
  </div>
</template>
