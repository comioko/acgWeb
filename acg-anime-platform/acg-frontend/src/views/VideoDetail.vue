<template>
  <div class="video-detail">
    <div class="video-player">
      <video-player :src="videoUrl" :danmaku="danmakuList" @send-danmaku="handleSendDanmaku" />
    </div>

    <div class="video-info">
      <h1>{{ videoInfo.title }}</h1>
      <div class="meta">
        <span><el-icon><View /></el-icon> {{ videoInfo.viewCount }}</span>
        <span><el-icon><Star /></el-icon> {{ videoInfo.favoriteCount }}</span>
        <span><el-icon><ChatLineSquare /></el-icon> {{ videoInfo.likeCount }}</span>
      </div>
      <div class="actions">
        <el-button type="primary" @click="handleFavorite">收藏</el-button>
        <el-button @click="handleLike">点赞</el-button>
      </div>
      <div class="description">
        <p>{{ videoInfo.description }}</p>
      </div>
    </div>

    <div class="comment-section">
      <h2>评论区</h2>
      <div class="comment-input">
        <el-input
          v-model="commentContent"
          type="textarea"
          :rows="3"
          placeholder="发表你的评论..."
        />
        <el-button type="primary" @click="handleComment">发送</el-button>
      </div>
      <div class="comment-list">
        <div v-for="comment in comments" :key="comment.id" class="comment-item">
          <el-avatar :src="comment.userAvatar" />
          <div class="comment-content">
            <div class="username">{{ comment.username }}</div>
            <div class="content">{{ comment.content }}</div>
            <div class="time">{{ comment.createdAt }}</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { videoApi, commentApi, danmakuApi } from '@/api'
import VideoPlayer from '@/components/VideoPlayer.vue'

const route = useRoute()
const videoId = route.params.id

const videoInfo = ref({})
const videoUrl = ref('')
const danmakuList = ref([])
const comments = ref([])
const commentContent = ref('')

const loadVideoInfo = async () => {
  const res = await videoApi.getVideoDetail(videoId)
  videoInfo.value = res.data
  videoUrl.value = res.data.videoUrl
}

const loadDanmaku = async () => {
  const res = await danmakuApi.getDanmakuList(videoId)
  danmakuList.value = res.data
}

const loadComments = async () => {
  const res = await commentApi.getCommentList(videoId, { page: 1, pageSize: 20 })
  comments.value = res.data.records
}

const handleSendDanmaku = async (danmaku) => {
  await danmakuApi.sendDanmaku({ ...danmaku, videoId })
}

const handleComment = async () => {
  if (!commentContent.value) return
  await commentApi.addComment({ videoId, content: commentContent.value })
  commentContent.value = ''
  loadComments()
}

const handleFavorite = () => {
  // 收藏功能
}

const handleLike = () => {
  // 点赞功能
}

onMounted(() => {
  loadVideoInfo()
  loadDanmaku()
  loadComments()
})
</script>

<style scoped lang="scss">
.video-detail {
  .video-player {
    margin-bottom: 20px;
  }

  .video-info {
    background: #fff;
    padding: 20px;
    border-radius: 8px;
    margin-bottom: 20px;

    h1 {
      margin-bottom: 10px;
    }

    .meta {
      display: flex;
      gap: 20px;
      color: #999;
      margin-bottom: 15px;

      span {
        display: flex;
        align-items: center;
        gap: 5px;
      }
    }

    .actions {
      margin-bottom: 15px;
    }

    .description {
      color: #666;
      line-height: 1.6;
    }
  }

  .comment-section {
    background: #fff;
    padding: 20px;
    border-radius: 8px;

    h2 {
      margin-bottom: 20px;
    }

    .comment-input {
      margin-bottom: 20px;

      .el-button {
        margin-top: 10px;
      }
    }

    .comment-item {
      display: flex;
      gap: 15px;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;

      .comment-content {
        flex: 1;

        .username {
          font-weight: bold;
          margin-bottom: 5px;
        }

        .content {
          margin-bottom: 5px;
        }

        .time {
          color: #999;
          font-size: 12px;
        }
      }
    }
  }
}
</style>
