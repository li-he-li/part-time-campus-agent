import request from '@/utils/request'

// 创建订单
export function createOrder(data) {
  return request({ url: '/orders', method: 'post', data })
}

// 获取我的订单列表
export function getMyOrders(params) {
  return request({ url: '/orders/my', method: 'get', params })
}

// 获取订单详情
export function getOrderDetail(id) {
  return request({ url: `/orders/${id}`, method: 'get' })
}
