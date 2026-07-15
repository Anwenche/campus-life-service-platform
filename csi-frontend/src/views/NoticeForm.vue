<template>
  <el-card>
    <template #header>
      <div class="page-header">
        <span>{{ isEdit ? '编辑通知' : '新增通知' }}</span>
        <el-button @click="router.back()">返回</el-button>
      </div>
    </template>

    <el-form ref="formRef" :model="form" :rules="rules" label-width="90px" style="max-width: 760px">
      <el-form-item label="标题" prop="title">
        <el-input v-model="form.title" placeholder="请输入通知标题" />
      </el-form-item>
      <el-form-item label="类型" prop="type">
        <el-select v-model="form.type" style="width: 220px">
          <el-option label="通知" :value="1" />
          <el-option label="公告" :value="2" />
          <el-option label="新闻" :value="3" />
        </el-select>
      </el-form-item>
      <el-form-item label="优先级" prop="priority">
        <el-radio-group v-model="form.priority">
          <el-radio-button :label="1">普通</el-radio-button>
          <el-radio-button :label="2">重要</el-radio-button>
          <el-radio-button :label="3">紧急</el-radio-button>
        </el-radio-group>
      </el-form-item>
      <el-form-item label="发布时间">
        <el-date-picker
          v-model="form.publishTime"
          type="datetime"
          value-format="YYYY-MM-DDTHH:mm:ss"
          placeholder="不填则使用当前时间"
        />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-radio-group v-model="form.status">
          <el-radio-button :label="0">草稿</el-radio-button>
          <el-radio-button :label="1">发布</el-radio-button>
        </el-radio-group>
      </el-form-item>
      <el-form-item label="内容" prop="content">
        <el-input v-model="form.content" type="textarea" :rows="10" placeholder="请输入通知内容" />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="handleSubmit">保存</el-button>
        <el-button @click="router.push('/notices')">取消</el-button>
      </el-form-item>
    </el-form>
  </el-card>
</template>

<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import type { FormInstance, FormRules } from 'element-plus'
import { ElMessage } from 'element-plus'
import { addNotice, getNotice, updateNotice, type Notice } from '@/api/notice'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const formRef = ref<FormInstance>()
const isEdit = computed(() => !!route.params.id)

const form = reactive<Partial<Notice>>({
  title: '',
  content: '',
  type: 1,
  priority: 1,
  status: 0,
  publishTime: ''
})

const rules: FormRules = {
  title: [{ required: true, message: '请输入标题', trigger: 'blur' }],
  content: [{ required: true, message: '请输入内容', trigger: 'blur' }],
  type: [{ required: true, message: '请选择类型', trigger: 'change' }],
  priority: [{ required: true, message: '请选择优先级', trigger: 'change' }]
}

const loadDetail = async () => {
  if (!isEdit.value) return
  const response = await getNotice(route.params.id as string)
  Object.assign(form, response.data)
}

const handleSubmit = async () => {
  await formRef.value?.validate()
  const payload: Partial<Notice> = {
    ...form,
    authorId: form.authorId || userStore.user?.userId || 1
  }
  if (!payload.publishTime) {
    delete payload.publishTime
  }
  if (isEdit.value) {
    await updateNotice(route.params.id as string, payload)
  } else {
    await addNotice(payload)
  }
  ElMessage.success('保存成功')
  await router.push('/notices')
}

onMounted(loadDetail)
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
