import { createApp } from 'vue'
import { createPinia } from 'pinia'
import ElementPlus from 'element-plus'
//引入Element Plus图标集合
import * as ElementPlusIconsVue from '@element-plus/icons-vue'
import zhCn from 'element-plus/es/locale/lang/zh-cn'

import App from '@/App.vue'
import router from '@/router'
import 'element-plus/dist/index.css'
import '@/styles/design-tokens.css'
import '@/styles/design-system.css'

const app = createApp(App)

app.use(createPinia())
app.use(router)
app.use(ElementPlus, {
  locale: zhCn,
})

//注册到vue组件
for (const [key, component] of Object.entries(ElementPlusIconsVue)) {
  app.component(key, component)
}

//必须放在最后,渲染id选择器app
app.mount('#app')
