import request from '@/utils/request'

// 获取服务分类列表
export function getCategories() {
  return request({ url: '/categories', method: 'get' })
}

// 获取服务列表
export function getServices(params) {
  return request({ url: '/services', method: 'get', params })
}

// 获取服务详情
export function getServiceDetail(id) {
  return request({ url: `/services/${id}`, method: 'get' })
}
