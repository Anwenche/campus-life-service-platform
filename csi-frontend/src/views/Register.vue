<template>
  <div class="register-page">
    <section class="register-shell">
      <div class="register-copy">
        <el-button text @click="router.push('/')">
          <el-icon><ArrowLeft /></el-icon>
          返回首页
        </el-button>
        <h1>注册后即可使用校园服务</h1>
        <p>注册账号会自动分配“普通学生”角色，可以浏览服务、提交订单、维护常用地址、查看自己的订单并评价服务。</p>
        <div class="permission-list">
          <div v-for="item in permissions" :key="item.title">
            <el-icon><component :is="item.icon" /></el-icon>
            <span>{{ item.title }}</span>
          </div>
        </div>
      </div>

      <div class="register-card">
        <h2>创建学生账号</h2>
        <el-form ref="formRef" :model="form" :rules="rules" label-position="top">
          <el-form-item label="用户名" prop="username">
            <el-input v-model="form.username" size="large" placeholder="5-20位，例如 anwenche" />
          </el-form-item>
          <el-form-item label="真实姓名" prop="realName">
            <el-input v-model="form.realName" size="large" placeholder="请输入姓名" />
          </el-form-item>
          <el-form-item label="手机号" prop="phone">
            <el-input v-model="form.phone" size="large" placeholder="选填，用于订单联系" />
          </el-form-item>
          <el-form-item label="邮箱" prop="email">
            <el-input v-model="form.email" size="large" placeholder="选填，用于接收通知" />
          </el-form-item>
          <el-form-item label="密码" prop="password">
            <el-input v-model="form.password" size="large" type="password" show-password placeholder="5-20位密码" />
          </el-form-item>
          <el-form-item label="确认密码" prop="confirmPassword">
            <el-input v-model="form.confirmPassword" size="large" type="password" show-password placeholder="再次输入密码" />
          </el-form-item>
          <el-button class="register-button" type="primary" size="large" :loading="loading" @click="submitForm(formRef)">
            注册并进入平台
          </el-button>
        </el-form>
        <div class="login-link">
          已有账号？
          <el-button text type="primary" @click="router.push('/login')">去登录</el-button>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, type FormInstance, type FormRules } from 'element-plus'
import { ArrowLeft } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'

interface RegisterForm {
  username: string
  realName: string
  phone: string
  email: string
  password: string
  confirmPassword: string
}

const router = useRouter()
const userStore = useUserStore()
const formRef = ref<FormInstance>()
const loading = ref(false)

const form = reactive<RegisterForm>({
  username: '',
  realName: '',
  phone: '',
  email: '',
  password: '',
  confirmPassword: ''
})

const validateConfirmPassword = (_rule: unknown, value: string, callback: (error?: Error) => void) => {
  if (value !== form.password) {
    callback(new Error('两次输入的密码不一致'))
    return
  }
  callback()
}

const rules = reactive<FormRules<RegisterForm>>({
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' },
    { min: 5, max: 20, message: '用户名长度必须在5-20位', trigger: 'blur' }
  ],
  realName: [
    { required: true, message: '请输入真实姓名', trigger: 'blur' }
  ],
  phone: [
    { pattern: /^$|^1[3-9]\d{9}$/, message: '手机号格式不正确', trigger: 'blur' }
  ],
  email: [
    { type: 'email', message: '邮箱格式不正确', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 5, max: 20, message: '密码长度必须在5-20位', trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, message: '请再次输入密码', trigger: 'blur' },
    { validator: validateConfirmPassword, trigger: 'blur' }
  ]
})

const permissions = [
  { title: '浏览校园服务', icon: 'Grid' },
  { title: '提交服务订单', icon: 'Tickets' },
  { title: '维护常用地址', icon: 'Location' },
  { title: '完成后评价服务', icon: 'Star' }
]

const submitForm = async (formEl: FormInstance | undefined) => {
  if (!formEl) return
  const valid = await formEl.validate().catch(() => false)
  if (!valid) {
    ElMessage.warning('请先检查注册信息')
    return
  }
  loading.value = true
  try {
    await userStore.register({
      username: form.username.trim(),
      realName: form.realName.trim(),
      phone: form.phone.trim() || undefined,
      email: form.email.trim() || undefined,
      password: form.password
    })
  } catch (error) {
    // 注册接口的具体错误提示由请求拦截器统一处理，避免控制台出现未处理异常。
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.register-page {
  background:
    radial-gradient(circle at 12% 20%, rgba(32, 199, 137, 0.16), transparent 30%),
    linear-gradient(135deg, #f4fbf8, #eef7ff);
  min-height: 100vh;
  padding: 42px 24px;
}

.register-shell {
  display: grid;
  gap: 40px;
  grid-template-columns: minmax(0, 1fr) 460px;
  margin: 0 auto;
  max-width: 1120px;
  min-height: calc(100vh - 84px);
}

.register-copy {
  align-self: center;
}

.register-copy h1 {
  color: #173840;
  font-size: 52px;
  line-height: 1.14;
  margin: 28px 0 18px;
}

.register-copy p {
  color: #667b80;
  font-size: 17px;
  line-height: 1.9;
  max-width: 660px;
}

.permission-list {
  display: grid;
  gap: 14px;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  margin-top: 34px;
  max-width: 620px;
}

.permission-list div {
  align-items: center;
  background: #fff;
  border: 1px solid #e1edef;
  border-radius: 18px;
  display: flex;
  gap: 12px;
  padding: 18px;
}

.permission-list .el-icon {
  background: #e9fbf4;
  border-radius: 14px;
  color: #19a979;
  font-size: 21px;
  height: 42px;
  width: 42px;
}

.register-card {
  align-self: center;
  background: #fff;
  border: 1px solid #dcebee;
  border-radius: 28px;
  box-shadow: 0 24px 64px rgba(17, 61, 68, 0.14);
  padding: 32px;
}

.register-card h2 {
  color: #173840;
  font-size: 26px;
  margin: 0 0 24px;
}

.register-button {
  border-radius: 14px;
  width: 100%;
}

.login-link {
  align-items: center;
  color: #7a8f94;
  display: flex;
  justify-content: center;
  margin-top: 14px;
}

@media (max-width: 960px) {
  .register-shell {
    grid-template-columns: 1fr;
  }

  .register-copy h1 {
    font-size: 38px;
  }

  .permission-list {
    grid-template-columns: 1fr;
  }
}
</style>
