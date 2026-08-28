<template>
  <div class="home">
    <el-carousel height="400px" class="banner">
      <el-carousel-item v-for="item in banners" :key="item.id">
        <img :src="item.image" :alt="item.title" />
      </el-carousel-item>
    </el-carousel>

    <div class="section">
      <h2 class="section-title">热门推荐</h2>
      <el-row :gutter="20">
        <el-col :span="6" v-for="video in hotVideos" :key="video.id">
          <div class="video-card" @click="goToVideo(video.id)">
            <img :src="video.coverUrl" :alt="video.title" class="cover" />
            <div class="info">
              <h3>{{ video.title }}</h3>
              <p class="meta">
                <span><el-icon><VideoPlay /></el-icon> {{ video.viewCount }}</span>
                <span><el-icon><Star /></el-icon> {{ video.favoriteCount }}</span>
              </p>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>

    <div class="section">
      <h2 class="section-title">最新更新</h2>
      <el-row :gutter="20">
        <el-col :span="6" v-for="video in latestVideos" :key="video.id">
          <div class="video-card" @click="goToVideo(video.id)">
            <img :src="video.coverUrl" :alt="video.title" class="cover" />
            <div class="info">
              <h3>{{ video.title }}</h3>
              <p class="meta">
                <span><el-icon><VideoPlay /></el-icon> {{ video.viewCount }}</span>
                <span><el-icon><Star /></el-icon> {{ video.favoriteCount }}</span>
              </p>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>
  </div>
</template>

<script setup>
import { videoApi } from '@/api'

const router = useRouter()
const banners = ref([])
const hotVideos = ref([])
const latestVideos = ref([])

const loadData = async () => {
  try {
    const res = await videoApi.getVideoList({ page: 1, pageSize: 8 })
    hotVideos.value = res.data.records
    latestVideos.value = res.data.records
  } catch (error) {
    console.error(error)
  }
}

const goToVideo = (id) => {
  router.push(`/video/${id}`)
}

onMounted(() => {
  loadData()
})
</script>

<style scoped lang="scss">
.home {
  .banner {
    margin-bottom: 40px;
    border-radius: 8px;
    overflow: hidden;

    img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
  }

  .section {
    margin-bottom: 40px;

    .section-title {
      font-size: 24px;
      margin-bottom: 20px;
      padding-left: 10px;
      border-left: 4px solid #409eff;
    }

    .video-card {
      cursor: pointer;
      border-radius: 8px;
      overflow: hidden;
      transition: transform 0.3s;
      margin-bottom: 20px;

      &:hover {
        transform: translateY(-5px);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
      }

      .cover {
        width: 100%;
        height: 200px;
        object-fit: cover;
      }

      .info {
        padding: 10px;
        background: #fff;

        h3 {
          font-size: 16px;
          margin-bottom: 8px;
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
        }

        .meta {
          display: flex;
          justify-content: space-between;
          color: #999;
          font-size: 14px;

          span {
            display: flex;
            align-items: center;
            gap: 4px;
          }
        }
      }
    }
  }
}
</style>
