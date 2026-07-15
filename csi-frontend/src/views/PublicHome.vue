<template>
  <div class="public-page">
    <header class="public-nav cs-container">
      <div class="brand">
        <div class="brand-mark">校</div>
        <div>
          <strong>校园便利服务</strong>
          <span>Campus Service Hub</span>
        </div>
      </div>
      <div class="nav-actions">
        <el-button text @click="router.push('/login')">登录</el-button>
        <el-button type="primary" @click="router.push('/register')">注册</el-button>
      </div>
    </header>

    <main>
      <section class="hero cs-container">
        <div class="hero-copy">
          <span class="cs-kicker">学生认证后可下单</span>
          <h1 class="cs-heading">校园生活服务</h1>
          <p class="cs-subtitle">
            快递代取、食堂帮买、宿舍报修和闲置交易，都能在一个入口提交需求、查看进度、完成评价。
          </p>
          <div class="hero-actions">
            <el-button type="primary" size="large" @click="router.push('/register')">注册</el-button>
            <el-button size="large" plain @click="router.push('/login')">登录</el-button>
          </div>
          <div class="trust-grid">
            <div v-for="item in trustStats" :key="item.label" class="trust-item cs-card-static">
              <strong>{{ item.value }}</strong>
              <span>{{ item.label }}</span>
            </div>
          </div>
        </div>

        <aside class="hero-preview cs-hero-panel">
          <div class="preview-head">
            <div>
              <span>今日服务</span>
              <strong>订单正在处理</strong>
            </div>
            <span class="cs-pill">平均 8 分钟响应</span>
          </div>
          <div class="preview-stats">
            <div>
              <strong>56</strong>
              <span>今日需求</span>
            </div>
            <div>
              <strong>28</strong>
              <span>在线服务员</span>
            </div>
          </div>
          <div class="preview-list">
            <div v-for="order in orderPreview" :key="order.title" class="preview-order">
              <div :class="['status-dot', order.className]"></div>
              <div>
                <div class="order-title">
                  <strong>{{ order.title }}</strong>
                  <el-tag size="small" :type="order.type">{{ order.status }}</el-tag>
                </div>
                <span>{{ order.desc }}</span>
              </div>
            </div>
          </div>
          <div class="rating-card">
            <span>近 7 日满意度</span>
            <strong>98%</strong>
          </div>
        </aside>
      </section>

      <section class="service-strip cs-container">
        <div v-for="feature in features" :key="feature.title" class="service-tile cs-card">
          <el-icon><component :is="feature.icon" /></el-icon>
          <strong>{{ feature.title }}</strong>
          <span>{{ feature.desc }}</span>
        </div>
      </section>

      <section class="flow-section cs-container">
        <div class="flow-copy">
          <span class="cs-kicker">使用路径</span>
          <h2 class="cs-heading">从发布到评价</h2>
          <p class="cs-subtitle">注册后即可提交需求，服务进度会同步到我的订单。</p>
        </div>
        <div class="flow-grid">
          <div v-for="step in flowSteps" :key="step.title" class="flow-item cs-card-static">
            <em>{{ step.index }}</em>
            <strong>{{ step.title }}</strong>
            <span>{{ step.desc }}</span>
          </div>
        </div>
      </section>
    </main>
  </div>
</template>

<script setup lang="ts">
import { useRouter } from 'vue-router'

const router = useRouter()

const trustStats = [
  { value: '12,000+', label: '认证学生' },
  { value: '3,500+', label: '完成订单' },
  { value: '98%', label: '满意评价' }
]

const orderPreview = [
  { title: '快递代取', desc: '快递服务点送到宿舍楼', status: '已完成', type: 'success' as const, className: 'done' },
  { title: '宿舍报修', desc: '网络不稳定，等待接单', status: '处理中', type: 'warning' as const, className: 'working' },
  { title: '食堂帮买', desc: '18:20 前送到宿舍楼下', status: '待接单', type: 'info' as const, className: 'pending' }
]

const features = [
  { title: '跑腿代办', desc: '快递、打印、食堂', icon: 'ShoppingBag' },
  { title: '宿舍报修', desc: '水电、网络、门锁', icon: 'Tools' },
  { title: '闲置交易', desc: '二手物品校内转让', icon: 'Goods' },
  { title: '学习互助', desc: '资料、答疑、组队', icon: 'Reading' },
  { title: '校园通告', desc: '活动通知及时看', icon: 'Bell' },
  { title: '课堂签到', desc: '保留教学签到入口', icon: 'Calendar' }
]

const flowSteps = [
  { index: '01', title: '发布需求', desc: '选服务，填地点和时间' },
  { index: '02', title: '在线接单', desc: '服务员确认并开始处理' },
  { index: '03', title: '查看进度', desc: '订单状态实时更新' },
  { index: '04', title: '完成评价', desc: '服务留痕，体验可追踪' }
]
</script>

<style scoped>
.public-page {
  background:
    linear-gradient(180deg, #f6f9f7 0%, #fbfcfb 54%, #f2f7f5 100%);
  color: var(--cs-color-text);
  min-height: 100vh;
}

.public-nav,
.brand,
.nav-actions,
.hero-actions,
.preview-head,
.order-title {
  align-items: center;
  display: flex;
}

.public-nav {
  justify-content: space-between;
  padding-block: 22px;
}

.brand {
  gap: var(--cs-space-3);
}

.brand-mark {
  align-items: center;
  background: var(--cs-color-brand);
  border-radius: var(--cs-radius-lg);
  color: #fff;
  display: flex;
  font-size: 22px;
  font-weight: 850;
  height: 48px;
  justify-content: center;
  width: 48px;
}

.brand strong,
.brand span {
  display: block;
}

.brand span {
  color: var(--cs-color-muted);
  font-size: 12px;
  margin-top: 3px;
}

.nav-actions,
.hero-actions {
  gap: var(--cs-space-3);
}

.hero {
  display: grid;
  gap: var(--cs-space-8);
  grid-template-columns: minmax(0, 1fr) 430px;
  padding-block: 76px 52px;
}

.hero-copy {
  align-self: center;
}

.hero .cs-heading {
  font-size: clamp(42px, 6vw, 72px);
  max-width: 720px;
}

.hero .cs-subtitle {
  max-width: 640px;
}

.hero-actions {
  margin-top: var(--cs-space-6);
}

.trust-grid {
  display: grid;
  gap: var(--cs-space-3);
  grid-template-columns: repeat(3, minmax(0, 1fr));
  margin-top: var(--cs-space-8);
  max-width: 620px;
}

.trust-item {
  padding: var(--cs-space-4);
}

.trust-item strong,
.trust-item span {
  display: block;
}

.trust-item strong {
  color: var(--cs-color-brand-dark);
  font-size: 28px;
  line-height: 1;
}

.trust-item span {
  color: var(--cs-color-muted);
  font-size: 13px;
  margin-top: var(--cs-space-2);
}

.hero-preview {
  align-self: center;
  padding: var(--cs-space-6);
}

.preview-head {
  justify-content: space-between;
  margin-bottom: var(--cs-space-5);
}

.preview-head span,
.preview-head strong {
  display: block;
}

.preview-head > div > span {
  color: var(--cs-color-muted);
  font-size: 13px;
}

.preview-head strong {
  font-size: 22px;
  margin-top: var(--cs-space-1);
}

.preview-stats {
  background: #183841;
  border-radius: var(--cs-radius-lg);
  color: #fff;
  display: grid;
  gap: var(--cs-space-3);
  grid-template-columns: repeat(2, minmax(0, 1fr));
  margin-bottom: var(--cs-space-4);
  padding: var(--cs-space-5);
}

.preview-stats strong,
.preview-stats span {
  display: block;
}

.preview-stats strong {
  font-size: 25px;
}

.preview-stats span {
  color: #bdd1ce;
  font-size: 12px;
  margin-top: var(--cs-space-1);
}

.preview-list {
  display: grid;
  gap: var(--cs-space-3);
}

.preview-order {
  background: #fff;
  border: 1px solid var(--cs-color-border);
  border-radius: var(--cs-radius-md);
  display: grid;
  gap: var(--cs-space-3);
  grid-template-columns: 10px 1fr;
  padding: var(--cs-space-4);
}

.status-dot {
  border-radius: 999px;
  height: 10px;
  margin-top: 7px;
  width: 10px;
}

.status-dot.done {
  background: var(--cs-color-success);
}

.status-dot.working {
  background: var(--cs-color-warning);
}

.status-dot.pending {
  background: var(--cs-color-accent);
}

.order-title {
  justify-content: space-between;
}

.preview-order span {
  color: var(--cs-color-muted);
  display: block;
  font-size: 13px;
  margin-top: var(--cs-space-2);
}

.rating-card {
  align-items: center;
  background: var(--cs-color-brand-soft);
  border: 1px solid #d7eee7;
  border-radius: var(--cs-radius-md);
  display: flex;
  justify-content: space-between;
  margin-top: var(--cs-space-4);
  padding: var(--cs-space-4);
}

.rating-card span {
  color: var(--cs-color-text-soft);
  font-size: 13px;
}

.rating-card strong {
  color: var(--cs-color-brand-dark);
  font-size: 24px;
}

.service-strip {
  display: grid;
  gap: var(--cs-space-4);
  grid-template-columns: repeat(6, minmax(0, 1fr));
  padding-block: var(--cs-space-4) var(--cs-space-10);
}

.service-tile {
  min-height: 142px;
  padding: var(--cs-space-5);
}

.service-tile .el-icon {
  align-items: center;
  background: var(--cs-color-brand-soft);
  border-radius: var(--cs-radius-md);
  color: var(--cs-color-brand);
  display: inline-flex;
  font-size: 22px;
  height: 42px;
  justify-content: center;
  margin-bottom: var(--cs-space-4);
  width: 42px;
}

.service-tile strong,
.service-tile span {
  display: block;
}

.service-tile span {
  color: var(--cs-color-muted);
  font-size: 13px;
  margin-top: var(--cs-space-2);
}

.flow-section {
  display: grid;
  gap: var(--cs-space-8);
  grid-template-columns: 320px 1fr;
  padding-block: var(--cs-space-6) 86px;
}

.flow-grid {
  display: grid;
  gap: var(--cs-space-4);
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.flow-item {
  padding: var(--cs-space-5);
}

.flow-item em,
.flow-item strong,
.flow-item span {
  display: block;
}

.flow-item em {
  color: var(--cs-color-brand);
  font-style: normal;
  font-weight: 850;
}

.flow-item strong {
  font-size: 18px;
  margin-top: var(--cs-space-3);
}

.flow-item span {
  color: var(--cs-color-text-soft);
  line-height: 1.6;
  margin-top: var(--cs-space-2);
}

@media (max-width: 1100px) {
  .hero {
    grid-template-columns: 1fr;
  }

  .service-strip {
    grid-template-columns: repeat(3, minmax(0, 1fr));
  }
}

@media (max-width: 760px) {
  .public-nav,
  .flow-section {
    grid-template-columns: 1fr;
  }

  .public-nav {
    align-items: flex-start;
    gap: var(--cs-space-4);
  }

  .trust-grid,
  .service-strip,
  .flow-grid {
    grid-template-columns: 1fr;
  }
}
</style>
