<template>
  <div class="layout">
    <header class="header">
      <div class="header-content">
        <div class="logo" @click="$router.push('/')">
          <h1>ACG动漫平台</h1>
        </div>
        <div class="nav">
          <el-menu mode="horizontal" :default-active="activeMenu" router>
            <el-menu-item index="/home">首页</el-menu-item>
            <el-menu-item index="/category/1">分类</el-menu-item>
            <el-menu-item index="/search">搜索</el-menu-item>
          </el-menu>
        </div>
        <div class="user-actions">
          <template v-if="userStore.isLogin">
            <el-dropdown>
              <span class="el-dropdown-link">
                <el-avatar :src="userStore.userInfo?.avatar" />
                <el-icon class="el-icon--right"><arrow-down /></el-icon>
              </span>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item @click="$router.push('/user/center')">个人中心</el-dropdown-item>
                  <el-dropdown-item divided @click="handleLogout">退出登录</el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </template>
          <template v-else>
            <el-button @click="$router.push('/login')">登录</el-button>
            <el-button type="primary" @click="$router.push('/register')">注册</el-button>
          </template>
        </div>
      </div>
    </header>
    <main class="main">
      <router-view />
    </main>
    <footer class="footer">
      <p>© 2026 ACG动漫平台 版权所有</p>
    </footer>
  </div>
</template>

<script setup>
import { useUserStore } from '@/store/user'
import { useRoute } from 'vue-router'

const userStore = useUserStore()
const route = useRoute()

const activeMenu = computed(() => route.path)

const handleLogout = () => {
  userStore.logout()
  window.location.href = '/'
}

onMounted(() => {
  userStore.loadUserInfo()
})
</script>

<style scoped lang="scss">
.layout {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.header {
  background: #fff;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 999;

  .header-content {
    max-width: 1400px;
    margin: 0 auto;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 20px;
  }

  .logo {
    cursor: pointer;
    h1 {
      font-size: 24px;
      color: #409eff;
    }
  }

  .nav {
    flex: 1;
    margin: 0 40px;
  }

  .user-actions {
    display: flex;
    align-items: center;
    gap: 10px;

    .el-dropdown-link {
      display: flex;
      align-items: center;
      cursor: pointer;
    }
  }
}

.main {
  flex: 1;
  max-width: 1400px;
  width: 100%;
  margin: 20px auto;
  padding: 0 20px;
}

.footer {
  background: #f5f5f5;
  padding: 20px;
  text-align: center;
  color: #999;
}
</style>
