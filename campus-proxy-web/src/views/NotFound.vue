<template>
  <div class="not-found">
    <el-empty description="404 - 页面不存在">
      <el-button type="primary" @click="$router.push('/')">
        返回首页
      </el-button>
    </el-empty>
  </div>
</template>

<script setup>
</script>

<style scoped>
.not-found {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 60vh;
}
</style>
