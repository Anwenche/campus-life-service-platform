<template>
  <el-card>
    <template #header>
      <div class="page-header">
        <span>{{ isEdit ? '编辑文章' : '写文章' }}</span>
        <el-button @click="router.back()">返回</el-button>
      </div>
    </template>

    <el-form ref="formRef" :model="form" :rules="rules" label-width="90px" style="max-width: 860px">
      <el-form-item label="标题" prop="title">
        <el-input v-model="form.title" placeholder="请输入文章标题" />
      </el-form-item>
      <el-form-item label="分类" prop="categoryId">
        <el-select v-model="form.categoryId" placeholder="请选择分类" style="width: 240px">
          <el-option v-for="item in categories" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="封面图">
        <el-input v-model="form.coverImage" placeholder="请输入图片地址，可不填" />
      </el-form-item>
      <el-form-item label="摘要">
        <el-input v-model="form.summary" type="textarea" :rows="3" placeholder="不填会自动截取正文前面一段" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-radio-group v-model="form.status">
          <el-radio-button :label="0">草稿</el-radio-button>
          <el-radio-button :label="1">发布</el-radio-button>
        </el-radio-group>
      </el-form-item>
      <el-form-item label="正文" prop="content">
        <el-input v-model="form.content" type="textarea" :rows="14" placeholder="请输入文章正文" />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="handleSubmit">保存</el-button>
        <el-button @click="router.push('/articles')">取消</el-button>
      </el-form-item>
    </el-form>
  </el-card>
</template>

<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import type { FormInstance, FormRules } from 'element-plus'
import { ElMessage } from 'element-plus'
import {
  addArticle,
  getArticle,
  getArticleCategories,
  updateArticle,
  type Article,
  type ArticleCategory
} from '@/api/article'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const formRef = ref<FormInstance>()
const categories = ref<ArticleCategory[]>([])
const isEdit = computed(() => !!route.params.id)

const form = reactive<Partial<Article>>({
  title: '',
  content: '',
  summary: '',
  coverImage: '',
  categoryId: undefined,
  status: 0
})

const rules: FormRules = {
  title: [{ required: true, message: '请输入标题', trigger: 'blur' }],
  content: [{ required: true, message: '请输入正文', trigger: 'blur' }],
  categoryId: [{ required: true, message: '请选择分类', trigger: 'change' }]
}

const loadCategories = async () => {
  const response = await getArticleCategories()
  categories.value = response.data
}

const loadDetail = async () => {
  if (!isEdit.value) return
  const response = await getArticle(route.params.id as string)
  Object.assign(form, response.data)
}

const handleSubmit = async () => {
  await formRef.value?.validate()
  const payload: Partial<Article> = {
    ...form,
    authorId: form.authorId || userStore.user?.userId || 1
  }
  if (isEdit.value) {
    await updateArticle(route.params.id as string, payload)
  } else {
    await addArticle(payload)
  }
  ElMessage.success('保存成功')
  await router.push('/articles')
}

onMounted(async () => {
  await loadCategories()
  await loadDetail()
})
</script>

<style scoped>
.page-header {
  align-items: center;
  display: flex;
  font-size: 18px;
  font-weight: 600;
  justify-content: space-between;
}
</style>
