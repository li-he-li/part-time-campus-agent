import request from '@/utils/request'

// 登录
export function login(data) {
  return request({ url: '/auth/login', method: 'post', data })
}

// 注册
export function register(data) {
  return request({ url: '/auth/register', method: 'post', data })
}

// 获取当前用户信息
export function getUserInfo() {
  return request({ url: '/user/info', method: 'get' })
}

// 更新用户信息
export function updateUserInfo(data) {
  return request({ url: '/user/info', method: 'put', data })
}
