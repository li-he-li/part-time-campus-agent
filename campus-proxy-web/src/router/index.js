import { createRouter, createWebHistory } from 'vue-router'
import { getToken } from '@/utils/auth'

const routes = [
  {
    path: '/',
    component: () => import('@/layouts/DefaultLayout.vue'),
    children: [
      {
        path: '',
        name: 'Home',
        component: () => import('@/views/home/HomePage.vue'),
        meta: { title: '首页' }
      },
      {
        path: 'services',
        name: 'ServiceList',
        component: () => import('@/views/service/ServiceList.vue'),
        meta: { title: '服务列表' }
      },
      {
        path: 'services/:id',
        name: 'ServiceDetail',
        component: () => import('@/views/service/ServiceDetail.vue'),
        meta: { title: '服务详情' }
      },
      {
        path: 'order/create',
        name: 'CreateOrder',
        component: () => import('@/views/order/CreateOrder.vue'),
        meta: { title: '下单', requiresAuth: true }
      },
      {
        path: 'orders',
        name: 'OrderList',
        component: () => import('@/views/order/OrderList.vue'),
        meta: { title: '我的订单', requiresAuth: true }
      },
      {
        path: 'orders/:id',
        name: 'OrderDetail',
        component: () => import('@/views/order/OrderDetail.vue'),
        meta: { title: '订单详情', requiresAuth: true }
      },
      {
        path: 'review/:orderId',
        name: 'Review',
        component: () => import('@/views/review/ReviewPage.vue'),
        meta: { title: '评价', requiresAuth: true }
      },
      {
        path: 'user',
        name: 'UserCenter',
        component: () => import('@/views/user/UserCenter.vue'),
        meta: { title: '个人中心', requiresAuth: true }
      },
      {
        path: 'secondhand',
        name: 'SecondHandList',
        component: () => import('@/views/secondhand/SecondHandList.vue'),
        meta: { title: '二手寄卖' }
      },
      {
        path: 'secondhand/:id',
        name: 'SecondHandDetail',
        component: () => import('@/views/secondhand/SecondHandDetail.vue'),
        meta: { title: '二手详情' }
      },
      {
        path: 'notifications',
        name: 'Notifications',
        component: () => import('@/views/notification/NotificationList.vue'),
        meta: { title: '消息通知', requiresAuth: true }
      }
    ]
  },
  // 代理后台（独立布局）
  {
    path: '/agent',
    component: () => import('@/layouts/AgentLayout.vue'),
    meta: { requiresAuth: true, requiresAgent: true },
    children: [
      {
        path: '',
        name: 'AgentDashboard',
        component: () => import('@/views/agent/AgentDashboard.vue'),
        meta: { title: '代理后台' }
      },
      {
        path: 'orders',
        name: 'AgentOrders',
        component: () => import('@/views/agent/PendingOrders.vue'),
        meta: { title: '订单管理' }
      },
      {
        path: 'services',
        name: 'AgentServices',
        component: () => import('@/views/agent/MyServices.vue'),
        meta: { title: '我的服务' }
      },
      {
        path: 'stats',
        name: 'AgentStats',
        component: () => import('@/views/agent/AgentStats.vue'),
        meta: { title: '数据统计' }
      }
    ]
  },
  // 登录注册（无布局）
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/auth/LoginPage.vue'),
    meta: { title: '登录' }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('@/views/auth/RegisterPage.vue'),
    meta: { title: '注册' }
  },
  // 404
  {
    path: '/:pathMatch(.*)*',
    name: 'NotFound',
    component: () => import('@/views/NotFound.vue'),
    meta: { title: '页面不存在' }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// 路由守卫
router.beforeEach((to, from, next) => {
  // 设置页面标题
  document.title = to.meta.title ? `${to.meta.title} - 新青年校园代理平台` : '新青年校园代理平台'

  // 需要登录的页面
  if (to.meta.requiresAuth && !getToken()) {
    next({ path: '/login', query: { redirect: to.fullPath } })
    return
  }

  // TODO: 需要代理权限的页面，检查用户角色
  // if (to.meta.requiresAgent) { ... }

  next()
})

export default router
