import request from '@/utils/request'

// 提交评价
export function submitReview(data) {
  return request({ url: '/reviews', method: 'post', data })
}

// 获取评价列表
export function getReviews(params) {
  return request({ url: '/reviews', method: 'get', params })
}
