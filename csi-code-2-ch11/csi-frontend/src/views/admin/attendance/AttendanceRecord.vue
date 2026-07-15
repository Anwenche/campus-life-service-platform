<script setup lang="ts">import { ref, onMounted } from 'vue';
import { attendanceApi } from '@/api/attendance';
import type { PageResult } from '@/types/common';
import type { Attendance } from '@/types/attendance';
import { useUserStore } from '@/stores/user';
import { ElMessage } from 'element-plus';
import { Calendar, Search, Users } from 'lucide-vue-next';
const userStore = useUserStore();
const tableData = ref<Attendance[]>([]);
const total = ref(0);
const pageNum = ref(1);
const pageSize = ref(10);
const employeeId = ref<number | null>(null);
const startDate = ref('');
const endDate = ref('');
const loading = ref(false);
const isAdmin = ref(false);
const statusMap: Record<number, string> = {
  0: '缺勤',
  1: '正常',
  2: '迟到',
  3: '早退'
};
const statusClass: Record<number, string> = {
  0: 'bg-red-100 text-red-600',
  1: 'bg-green-100 text-green-600',
  2: 'bg-yellow-100 text-yellow-600',
  3: 'bg-orange-100 text-orange-600'
};
onMounted(() => {
  isAdmin.value = userStore.user?.isAdmin || false;
  loadData();
});
async function loadData() {
  loading.value = true;
  try {
    let queryEmployeeId: number | undefined;
    if (isAdmin.value) {
      queryEmployeeId = employeeId.value || undefined;
    } else {
      queryEmployeeId = userStore.user?.userId;
    }
    const result: PageResult<Attendance> = await attendanceApi.page(pageNum.value, pageSize.value, queryEmployeeId, startDate.value || undefined, endDate.value || undefined);
    tableData.value = result.records;
    total.value = result.total;
  }
  catch (error) {
    ElMessage.error('加载失败');
  }
  finally {
    loading.value = false;
  }
}
function handleSearch() {
  pageNum.value = 1;
  loadData();
}
function handlePageChange(page: number) {
  pageNum.value = page;
  loadData();
}
</script>

<template>
  <div class="bg-white rounded-card shadow-card p-6">
    <div class="flex items-center justify-between mb-6">
      <h2 class="text-lg font-semibold text-gray-800">考勤记录</h2>
    </div>

    <div class="flex flex-wrap items-center gap-4 mb-6">
      <div class="flex items-center space-x-2">
        <Calendar class="w-5 h-5 text-gray-400" />
        <input v-model="startDate" type="date"
          class="px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500" />
        <span class="text-gray-400">至</span>
        <input v-model="endDate" type="date"
          class="px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500" />
      </div>

      <div v-if="isAdmin" class="flex items-center space-x-2">
        <Users class="w-5 h-5 text-gray-400" />
        <input v-model.number="employeeId" type="number" placeholder="员工ID（可选）"
          class="px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500" />
      </div>

      <button @click="handleSearch"
        class="px-4 py-2 bg-gradient-to-r from-primary-500 to-cyan-500 text-white rounded-lg hover:from-primary-600 hover:to-cyan-600 transition-all">
        查询
      </button>
    </div>

    <div class="overflow-x-auto">
      <table class="w-full">
        <thead>
          <tr class="border-b border-gray-200">
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">员工</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">日期</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">上班时间</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">下班时间</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">状态</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">备注</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="item in tableData" :key="item.id"
            class="border-b border-gray-100 hover:bg-gray-50 transition-colors">
            <td class="py-4 px-4">
              <div class="flex items-center space-x-2">
                <img :src="'https://api.dicebear.com/7.x/avataaars/svg?seed=' + item.employeeId"
                  :alt="item.employeeName" class="w-8 h-8 rounded-full object-cover bg-gray-200" />
                <span class="font-medium text-gray-800">{{ item.employeeName }}</span>
              </div>
            </td>
            <td class="py-4 px-4 text-gray-600">{{ item.date }}</td>
            <td class="py-4 px-4 text-gray-600">{{ item.checkIn?.slice(11, 16) || '-' }}</td>
            <td class="py-4 px-4 text-gray-600">{{ item.checkOut?.slice(11, 16) || '-' }}</td>
            <td class="py-4 px-4">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', statusClass[item.status]]">
                {{ statusMap[item.status] }}
              </span>
            </td>
            <td class="py-4 px-4 text-gray-600">{{ item.remark || '-' }}</td>
          </tr>
        </tbody>
      </table>

      <div v-if="tableData.length === 0" class="text-center py-12">
        <Calendar class="w-12 h-12 text-gray-300 mx-auto mb-4" />
        <p class="text-gray-500">暂无数据</p>
      </div>
    </div>

    <div class="flex items-center justify-between mt-6">
      <p class="text-sm text-gray-500">共 {{ total }} 条记录</p>
      <div class="flex items-center space-x-2">
        <button @click="pageNum > 1 && handlePageChange(pageNum - 1)" :disabled="pageNum <= 1"
          class="px-3 py-1 border border-gray-200 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed">
          上一页
        </button>
        <span class="px-3 py-1 text-sm text-gray-600">{{ pageNum }}</span>
        <button @click="pageNum * pageSize < total && handlePageChange(pageNum + 1)"
          :disabled="pageNum * pageSize >= total"
          class="px-3 py-1 border border-gray-200 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed">
          下一页
        </button>
      </div>
    </div>
  </div>
</template>
