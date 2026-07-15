<template>
  <div class="login-page">
    <section class="login-hero">
      <div class="hero-left">
        <div class="brand-line">
          <div class="brand-mark">校</div>
          <span>校园服务台</span>
        </div>
        <h1>让校园里的每一件小事，都有一个清楚的入口</h1>
        <p>支持校园服务、常用地址、服务订单、通告文章和课堂签到，登录后按角色展示不同功能。</p>
        <div class="feature-grid">
          <div v-for="feature in features" :key="feature.title" class="feature-card">
            <el-icon><component :is="feature.icon" /></el-icon>
            <div>
              <strong>{{ feature.title }}</strong>
              <span>{{ feature.desc }}</span>
            </div>
          </div>
        </div>
      </div>

      <div class="login-card">
        <div class="login-title">
          <h2>账号登录</h2>
          <span>进入校园服务后台与服务大厅</span>
        </div>
        <el-form ref="loginFormRef" :model="loginForm" :rules="rules" label-position="top">
          <el-form-item label="用户名" prop="username">
            <el-input
              v-model="loginForm.username"
              :prefix-icon="User"
              size="large"
              placeholder="请输入用户名"
            />
          </el-form-item>
          <el-form-item label="密码" prop="password">
            <el-input
              v-model="loginForm.password"
              :prefix-icon="Lock"
              size="large"
              type="password"
              show-password
              placeholder="请输入密码"
            />
          </el-form-item>
          <el-button class="login-button" type="primary" size="large" @click="submitForm(loginFormRef)">
            登录平台
          </el-button>
          <div class="form-actions">
            <el-button text @click="resetForm(loginFormRef)">重置账号</el-button>
            <el-button text type="primary" @click="router.push('/register')">新用户注册</el-button>
          </div>
        </el-form>
      </div>
    </section>
  </div>
</template>

<script lang="ts" setup>
import { reactive, ref } from 'vue'
import { ElMessage, type FormInstance, type FormRules } from 'element-plus'
import { User, Lock } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'
import { useRouter } from 'vue-router'

interface LoginForm {
  username: string
  password: string
}

const features = [
  { title: '服务下单', desc: '快递代取、报修、二手交易', icon: 'ShoppingBag' },
  { title: '角色权限', desc: '管理员和普通用户功能不同', icon: 'Lock' },
  { title: '社区内容', desc: '通告、文章、服务评价', icon: 'Document' },
  { title: '课堂签到', desc: '保留老师要求的签到功能', icon: 'Calendar' }
]

const loginFormRef = ref<FormInstance>()
const userStore = useUserStore()
const router = useRouter()
const loginForm = reactive<LoginForm>({
  username: '',
  password: '',
})

const rules = reactive<FormRules<LoginForm>>({
  username: [
    { required: true, message: '用户名必填', trigger: 'blur' },
  ],
  password: [
    { required: true, message: '密码必填', trigger: 'blur' },
  ],
})

const submitForm = async (formEl: FormInstance | undefined) => {
  if (!formEl) return
  formEl.validate(async (valid) => {
    if (valid) {
      try {
        await userStore.login(loginForm.username.trim(), loginForm.password)
      } catch (error) {
        // 登录接口的具体错误提示由请求拦截器统一处理，避免重复弹窗。
      }
    } else {
      ElMessage.warning('请填写用户名和密码')
    }
  })
}

const resetForm = (formEl: FormInstance | undefined) => {
  if (!formEl) return
  formEl.resetFields()
}
</script>

<style scoped>
.login-page {
  background:
    radial-gradient(circle at 18% 18%, rgba(36, 196, 141, 0.2), transparent 28%),
    radial-gradient(circle at 82% 12%, rgba(63, 156, 255, 0.18), transparent 30%),
    linear-gradient(135deg, #f2fbf8 0%, #edf6ff 100%);
  min-height: 100vh;
  padding: 42px;
}

.login-hero {
  align-items: center;
  display: grid;
  gap: 42px;
  grid-template-columns: minmax(0, 1fr) 420px;
  margin: 0 auto;
  max-width: 1180px;
  min-height: calc(100vh - 84px);
}

.brand-line {
  align-items: center;
  color: #173840;
  display: flex;
  gap: 12px;
  font-size: 18px;
  font-weight: 800;
}

.brand-mark {
  align-items: center;
  background: linear-gradient(135deg, #20c789, #3f9cff);
  border-radius: 18px;
  color: #fff;
  display: flex;
  font-size: 22px;
  height: 50px;
  justify-content: center;
  width: 50px;
}

.hero-left h1 {
  color: #173840;
  font-size: 46px;
  line-height: 1.22;
  margin: 30px 0 16px;
  max-width: 760px;
}

.hero-left p {
  color: #5f7279;
  font-size: 16px;
  line-height: 1.8;
  margin: 0;
  max-width: 680px;
}

.feature-grid {
  display: grid;
  gap: 14px;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  margin-top: 34px;
  max-width: 720px;
}

.feature-card {
  align-items: center;
  background: rgba(255, 255, 255, 0.78);
  border: 1px solid rgba(215, 231, 234, 0.9);
  border-radius: 18px;
  display: flex;
  gap: 12px;
  padding: 18px;
}

.feature-card .el-icon {
  align-items: center;
  background: #e8faf3;
  border-radius: 14px;
  color: #19a979;
  display: flex;
  flex: 0 0 42px;
  font-size: 20px;
  height: 42px;
  justify-content: center;
  width: 42px;
}

.feature-card strong,
.feature-card span {
  display: block;
}

.feature-card strong {
  color: #173840;
  font-size: 15px;
}

.feature-card span {
  color: #7b8b92;
  font-size: 12px;
  margin-top: 4px;
}

.login-card {
  background: rgba(255, 255, 255, 0.92);
  border: 1px solid rgba(219, 232, 235, 0.95);
  border-radius: 28px;
  box-shadow: 0 24px 60px rgba(17, 61, 68, 0.14);
  padding: 34px;
}

.login-title h2 {
  color: #173840;
  font-size: 26px;
  margin: 0;
}

.login-title span {
  color: #7b8b92;
  display: block;
  font-size: 13px;
  margin: 8px 0 28px;
}

.login-button {
  border-radius: 14px;
  width: 100%;
}

.form-actions {
  align-items: center;
  display: flex;
  justify-content: space-between;
  margin-top: 8px;
}

@media (max-width: 960px) {
  .login-page {
    padding: 20px;
  }

  .login-hero {
    grid-template-columns: 1fr;
  }

  .hero-left h1 {
    font-size: 32px;
  }

  .feature-grid {
    grid-template-columns: 1fr;
  }
}
</style>
