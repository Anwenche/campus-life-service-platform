import { fileURLToPath, URL } from 'node:url'

import { defineConfig, type PluginOption } from 'vite'
import vue from '@vitejs/plugin-vue'
import vueDevTools from 'vite-plugin-vue-devtools'

// https://vite.dev/config/
export default defineConfig(({ command }) => {
  const plugins: PluginOption[] = [vue()]

  if (command === 'serve') {
    plugins.push(vueDevTools())
  }

  return {
    server: {
      port: 3000,//自定义端口
      proxy: {
        '/api': {
          target: 'http://localhost:8080',
          changeOrigin: true,//修改请求头中的 Host 字段
          ws: true //启用 WebSocket 代理支持
        },
      }
    },
    plugins,
    resolve: {
      alias: {
        '@': fileURLToPath(new URL('./src', import.meta.url))
      },
    },
    build: {
      chunkSizeWarningLimit: 1500,
      rolldownOptions: {
        onLog(level, log, handler) {
          if (log.code === 'INVALID_ANNOTATION' && log.id?.includes('node_modules/@vueuse/core/')) {
            return
          }
          handler(level, log)
        },
        output: {
          manualChunks(id) {
            if (id.includes('node_modules/element-plus')) {
              return 'vendor-element-plus'
            }
            if (id.includes('node_modules/vue') || id.includes('node_modules/pinia') || id.includes('node_modules/vue-router')) {
              return 'vendor-vue'
            }
            if (id.includes('node_modules')) {
              return 'vendor'
            }
          },
        },
      },
    },
  }
})
