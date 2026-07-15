<script setup lang="ts">import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { articleApi } from '@/api/article';
import type { PageResult } from '@/types/common';
import type { Article } from '@/types/article';
import { ElMessage, ElMessageBox } from 'element-plus';
import { Plus, Search, Edit, Trash2, FileText, Send, Heart, Eye as EyeIcon } from 'lucide-vue-next';
const router = useRouter();
const tableData = ref<Article[]>([]);
const total = ref(0);
const pageNum = ref(1);
const pageSize = ref(10);
const keyword = ref('');
const categoryId = ref<number | null>(null);
const loading = ref(false);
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
    const result: PageResult<Article> = await articleApi.page(pageNum.value, pageSize.value, categoryId.value || undefined, keyword.value);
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
function handleCreate() {
  router.push('/articles/create');
}
function handleEdit(id: number) {
  router.push(`/articles/${id}/edit`);
}
function handleDetail(id: number) {
  router.push(`/articles/${id}/detail`);
}
async function handleDelete(id: number) {
  try {
    await ElMessageBox.confirm('确定要删除该文章吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消'
    });
    await articleApi.delete(id);
    ElMessage.success('删除成功');
    loadData();
  }
  catch (error) {
    // 用户取消
  }
}
async function handlePublish(id: number) {
  try {
    await articleApi.publish(id);
    ElMessage.success('发布成功');
    loadData();
  }
  catch (error) {
    ElMessage.error('发布失败');
  }
}
async function handleLike(id: number) {
  try {
    await articleApi.like(id);
    ElMessage.success('点赞成功');
    loadData();
  }
  catch (error) {
    ElMessage.error('点赞失败');
  }
}
function handlePageChange(page: number) {
  pageNum.value = page;
  loadData();
}
</script>

<template>
  <div class="bg-white rounded-card shadow-card p-6">
    <div class="flex items-center justify-between mb-6">
      <h2 class="text-lg font-semibold text-gray-800">社区文章</h2>
      <button @click="handleCreate"
        class="flex items-center space-x-2 px-4 py-2 bg-gradient-to-r from-primary-500 to-cyan-500 text-white rounded-lg hover:from-primary-600 hover:to-cyan-600 transition-all shadow-lg hover:shadow-xl">
        <Plus class="w-4 h-4" />
        <span>写文章</span>
      </button>
    </div>

    <div class="flex items-center space-x-4 mb-6">
      <div class="flex-1 relative">
        <Search class="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
        <input v-model="keyword" @keyup.enter="handleSearch" type="text" placeholder="搜索标题..."
          class="w-full pl-10 pr-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent" />
      </div>
      <button @click="handleSearch"
        class="px-4 py-2 bg-gray-100 text-gray-700 rounded-lg hover:bg-gray-200 transition-colors">
        搜索
      </button>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <div v-for="item in tableData" :key="item.id"
        class="bg-gray-50 rounded-card p-6 hover:shadow-card-hover transition-all duration-300 cursor-pointer"
        @click="handleDetail(item.id)">
        <div class="mb-4">
          <img :src="item.coverImage || 'https://via.placeholder.com/300x150'" :alt="item.title"
            class="w-full h-40 object-cover rounded-lg" />
        </div>

        <h3 class="font-semibold text-gray-800 mb-2 line-clamp-2">{{ item.title }}</h3>
        <p class="text-gray-500 text-sm mb-4 line-clamp-2">{{ item.summary }}</p>

        <div class="flex items-center justify-between">
          <div class="flex items-center space-x-4 text-sm text-gray-500">
            <span>{{ item.authorName }}</span>
            <span>{{ item.categoryName || '未分类' }}</span>
          </div>
          <div class="flex items-center space-x-3">
            <span class="flex items-center space-x-1 text-gray-500">
              <EyeIcon class="w-4 h-4" />
              <span>{{ item.viewCount }}</span>
            </span>
            <span class="flex items-center space-x-1 text-gray-500">
              <Heart class="w-4 h-4" />
              <span>{{ item.likeCount }}</span>
            </span>
          </div>
        </div>

        <div class="flex items-center justify-between mt-4 pt-4 border-t border-gray-200">
          <span :class="['px-2 py-1 rounded-full text-xs font-medium', statusClass[item.status]]">
            {{ statusMap[item.status] }}
          </span>
          <div class="flex items-center space-x-2">
            <button v-if="item.status === 0" @click.stop="handlePublish(item.id)"
              class="p-2 text-green-500 hover:text-green-600 hover:bg-green-50 rounded-lg transition-colors" title="发布">
              <Send class="w-4 h-4" />
            </button>
            <button @click.stop="handleEdit(item.id)"
              class="p-2 text-blue-500 hover:text-blue-600 hover:bg-blue-50 rounded-lg transition-colors" title="编辑">
              <Edit class="w-4 h-4" />
            </button>
            <button @click.stop="handleLike(item.id)"
              class="p-2 text-red-500 hover:text-red-600 hover:bg-red-50 rounded-lg transition-colors" title="点赞">
              <Heart class="w-4 h-4" />
            </button>
            <button @click.stop="handleDelete(item.id)"
              class="p-2 text-gray-500 hover:text-red-500 hover:bg-red-50 rounded-lg transition-colors" title="删除">
              <Trash2 class="w-4 h-4" />
            </button>
          </div>
        </div>
      </div>
    </div>

    <div v-if="tableData.length === 0" class="text-center py-12">
      <FileText class="w-12 h-12 text-gray-300 mx-auto mb-4" />
      <p class="text-gray-500">暂无文章</p>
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
