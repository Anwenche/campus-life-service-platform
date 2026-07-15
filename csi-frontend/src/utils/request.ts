//引入axios库
import axios from "axios";
//引入消息提示的对象
import { ElMessage } from 'element-plus'
import router from '@/router'
import { useUserStore } from '@/stores/user'

//对axios进行二次封装
const request = axios.create({    
    //配置前缀url地址
    baseURL: '/api',
    //5秒没有访问到后台,抛出异常
    timeout: 5000
});

// 添加请求拦截器--自动添加 Token
request.interceptors.request.use(function (config) {
    // 在发送请求之前做些什么,每次发送请求之前添加登录成功之后token,做JWT认证
    const userStore = useUserStore()
    if (userStore.token) {
      config.headers.Authorization = `Bearer ${userStore.token}`
    }
    return config;
  }, function (error) {
    // 对请求错误做些什么
    return Promise.reject(error);
  });

// 添加响应拦截器
request.interceptors.response.use(function (response) {
    // 2xx 范围内的状态码都会触发该函数。
    // 对响应数据做点什么
    return response;
  }, function (error) {    
    const responseData = error?.response?.data
    const defaultMessage = responseData?.message || responseData || '后端服务器返回异常'

    if (error.response) {
      const status = error?.response?.status
      if (status === 401) {
        const userStore = useUserStore()
        const requestUrl = error?.config?.url || ''
        const isLoginRequest = requestUrl.includes('/auth/login')
        if (isLoginRequest) {
          ElMessage.error('用户名或密码错误')
          return Promise.reject(error)
        }

        const hadToken = !!userStore.token
        userStore.logout()
        ElMessage.error(hadToken ? '登录已过期，请重新登录' : '注册后即可使用该功能')
        router.push(hadToken ? '/login' : '/register')
      } else {
        if (error.response?.data?.flag === 'true') {
          const backendErrors = error.response.data
          for (const [field, message] of Object.entries(backendErrors)) {
            if (field === 'flag') continue;
            ElMessage.error(String(message))
          }
        } else {
          ElMessage.error(defaultMessage)
        }
      }
    } else {
      ElMessage.error(defaultMessage)
    }
    return Promise.reject(error);
  });

//暴露request给外面使用
export default request;
