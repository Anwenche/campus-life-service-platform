<script setup lang="ts">import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { noticeApi } from '@/api/notice';
import type { PageResult } from '@/types/common';
import type { Notice } from '@/types/notice';
import { ElMessage, ElMessageBox } from 'element-plus';
import { Plus, Search, Edit, Trash2, Bell, Send } from 'lucide-vue-next';
const router = useRouter();
const tableData = ref<Notice[]>([]);
const total = ref(0);
const pageNum = ref(1);
const pageSize = ref(10);
const type = ref<number | null>(null);
const loading = ref(false);
const typeMap: Record<number, string> = {
 1: '通知',
 2: '公告',
 3: '新闻'
};
const typeClass: Record<number, string> = {
 1: 'bg-blue-100 text-blue-600',
 2: 'bg-purple-100 text-purple-600',
 3: 'bg-green-100 text-green-600'
};
const priorityMap: Record<number, string> = {
 1: '普通',
 2: '重要',
 3: '紧急'
};
const priorityClass: Record<number, string> = {
 1: 'bg-gray-100 text-gray-600',
 2: 'bg-yellow-100 text-yellow-600',
 3: 'bg-red-100 text-red-600'
};
const statusMap: Record<number, string> = {
 0: '草稿',
 1: '已发布'
};
const statusClass: Record<number, string> = {
 0: 'bg-gray-100 text-gray-600',
 1: 'bg-green-100 text-green-600'
};
onMounted(() => {
 loadData();
});
async function loadData() {
 loading.value = true;
 try {
 const result: PageResult<Notice> = await noticeApi.page(pageNum.value, pageSize.value, type.value || undefined);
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
function handleCreate() {
 router.push('/notices/create');
}
function handleEdit(id: number) {
 router.push(`/notices/${id}/edit`);
}
async function handleDelete(id: number) {
 try {
 await ElMessageBox.confirm('确定要删除该通知吗？', '提示', {
 confirmButtonText: '确定',
 cancelButtonText: '取消'
 });
 await noticeApi.delete(id);
 ElMessage.success('删除成功');
 loadData();
 }
 catch (error) {
 // 用户取消
 }
}
async function handlePublish(id: number) {
 try {
 await noticeApi.publish(id);
 ElMessage.success('发布成功');
 loadData();
 }
 catch (error) {
 ElMessage.error('发布失败');
 }
}
function handlePageChange(page: number) {
 pageNum.value = page;
 loadData();
}
function handleSearch() {
 pageNum.value = 1;
 loadData();
}
</script>

<template>
  <div class="bg-white rounded-card shadow-card p-6">
    <div class="flex items-center justify-between mb-6">
      <h2 class="text-lg font-semibold text-gray-800">通知公告</h2>
      <button
        @click="handleCreate"
        class="flex items-center space-x-2 px-4 py-2 bg-gradient-to-r from-primary-500 to-cyan-500 text-white rounded-lg hover:from-primary-600 hover:to-cyan-600 transition-all shadow-lg hover:shadow-xl"
      >
        <Plus class="w-4 h-4" />
        <span>新增通知</span>
      </button>
    </div>

    <div class="flex items-center space-x-4 mb-6">
      <div class="flex items-center space-x-2">
        <Search class="w-5 h-5 text-gray-400" />
        <select
          v-model="type"
          class="px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500"
        >
          <option :value="null">全部类型</option>
          <option :value="1">通知</option>
          <option :value="2">公告</option>
          <option :value="3">新闻</option>
        </select>
      </div>
      <button
        @click="handleSearch"
        class="px-4 py-2 bg-gray-100 text-gray-700 rounded-lg hover:bg-gray-200 transition-colors"
      >
        筛选
      </button>
    </div>

    <div class="overflow-x-auto">
      <table class="w-full">
        <thead>
          <tr class="border-b border-gray-200">
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">标题</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">类型</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">优先级</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">作者</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">发布时间</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">状态</th>
            <th class="text-left py-3 px-4 text-sm font-medium text-gray-600">浏览量</th>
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
              <span class="font-medium text-gray-800 max-w-xs block truncate">{{ item.title }}</span>
            </td>
            <td class="py-4 px-4">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', typeClass[item.type]]">
                {{ typeMap[item.type] }}
              </span>
            </td>
            <td class="py-4 px-4">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', priorityClass[item.priority]]">
                {{ priorityMap[item.priority] }}
              </span>
            </td>
            <td class="py-4 px-4 text-gray-600">{{ item.authorName || '-' }}</td>
            <td class="py-4 px-4 text-gray-600">{{ item.publishTime?.slice(0, 16) || '-' }}</td>
            <td class="py-4 px-4">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', statusClass[item.status]]">
                {{ statusMap[item.status] }}
              </span>
            </td>
            <td class="py-4 px-4 text-gray-600">{{ item.viewCount }}</td>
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
                  v-if="item.status === 0"
                  @click="handlePublish(item.id)"
                  class="p-2 text-green-500 hover:text-green-600 hover:bg-green-50 rounded-lg transition-colors"
                  title="发布"
                >
                  <Send class="w-4 h-4" />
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
        <Bell class="w-12 h-12 text-gray-300 mx-auto mb-4" />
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
