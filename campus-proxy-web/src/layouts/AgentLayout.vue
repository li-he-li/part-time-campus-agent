<template>
  <div class="agent-layout">
    <!-- 左侧菜单 -->
    <el-aside width="220px" class="agent-sidebar">
      <div class="sidebar-header">
        <router-link to="/" class="back-link">
          <span>🎓</span> 新青年校园代理
        </router-link>
        <p class="sidebar-subtitle">代理后台</p>
      </div>
      <el-menu
        :default-active="activeMenu"
        router
        class="sidebar-menu"
      >
        <el-menu-item index="/agent">
          <el-icon><DataAnalysis /></el-icon>
          <span>数据总览</span>
        </el-menu-item>
        <el-menu-item index="/agent/orders">
          <el-icon><List /></el-icon>
          <span>订单管理</span>
        </el-menu-item>
        <el-menu-item index="/agent/services">
          <el-icon><Goods /></el-icon>
          <span>我的服务</span>
        </el-menu-item>
        <el-menu-item index="/agent/stats">
          <el-icon><TrendCharts /></el-icon>
          <span>数据统计</span>
        </el-menu-item>
      </el-menu>
      <div class="sidebar-bottom">
        <el-button text @click="$router.push('/')">
          ← 返回用户端
        </el-button>
      </div>
    </el-aside>

    <!-- 右侧内容 -->
    <div class="agent-main">
      <el-header class="agent-header">
        <h2>{{ currentTitle }}</h2>
        <div class="agent-user">
          <el-avatar :size="32">{{ userStore.username.charAt(0) }}</el-avatar>
          <span>{{ userStore.username }}</span>
        </div>
      </el-header>
      <el-main class="agent-content">
        <router-view />
      </el-main>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { DataAnalysis, List, Goods, TrendCharts } from '@element-plus/icons-vue'

const route = useRoute()
const userStore = useUserStore()

const activeMenu = computed(() => route.path)
const currentTitle = computed(() => route.meta.title || '代理后台')
</script>

<style scoped>
.agent-layout {
  display: flex;
  min-height: 100vh;
}

.agent-sidebar {
  background: #1d1e2c;
  display: flex;
  flex-direction: column;
  overflow-y: auto;
}

.sidebar-header {
  padding: 20px 16px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.08);
}

.back-link {
  color: #fff;
  text-decoration: none;
  font-size: 16px;
  font-weight: 600;
}

.sidebar-subtitle {
  color: #909399;
  font-size: 12px;
  margin-top: 4px;
}

.sidebar-menu {
  border-right: none;
  background: transparent;
  flex: 1;
}

.sidebar-menu .el-menu-item {
  color: #c0c4cc;
}

.sidebar-menu .el-menu-item:hover,
.sidebar-menu .el-menu-item.is-active {
  background: rgba(64, 158, 255, 0.15);
  color: #409eff;
}

.sidebar-bottom {
  padding: 16px;
  border-top: 1px solid rgba(255, 255, 255, 0.08);
}

.sidebar-bottom .el-button {
  color: #909399;
}

.agent-main {
  flex: 1;
  display: flex;
  flex-direction: column;
  background: #f5f7fa;
}

.agent-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: #fff;
  box-shadow: 0 1px 4px rgba(0, 0, 0, 0.06);
  padding: 0 24px;
}

.agent-header h2 {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
}

.agent-user {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #606266;
  font-size: 14px;
}

.agent-content {
  flex: 1;
  padding: 20px;
}
</style>
