import { defineStore } from 'pinia'
import { getToken, setToken, removeToken, getUserInfo, setUserInfo, removeUserInfo } from '@/utils/auth'

export const useUserStore = defineStore('user', {
  state: () => ({
    token: getToken() || '',
    userInfo: getUserInfo() || {}
  }),

  getters: {
    isLoggedIn: (state) => !!state.token,
    isAgent: (state) => state.userInfo.role === 'AGENT' || state.userInfo.role === 'ADMIN',
    username: (state) => state.userInfo.username || ''
  },

  actions: {
    // 登录成功后调用
    login(token, userInfo) {
      this.token = token
      this.userInfo = userInfo
      setToken(token)
      setUserInfo(userInfo)
    },

    // 退出登录
    logout() {
      this.token = ''
      this.userInfo = {}
      removeToken()
      removeUserInfo()
    },

    // 更新用户信息
    updateUserInfo(info) {
      this.userInfo = { ...this.userInfo, ...info }
      setUserInfo(this.userInfo)
    }
  }
})
