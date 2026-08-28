import request from '@/utils/request'

export const userApi = {
  login(data) {
    return request.post('/user/login', data)
  },
  register(data) {
    return request.post('/user/register', data)
  },
  getUserInfo() {
    return request.get('/user/info')
  },
  updateUserInfo(data) {
    return request.put('/user/info', data)
  }
}

export const videoApi = {
  getVideoList(params) {
    return request.get('/video/list', { params })
  },
  getVideoDetail(id) {
    return request.get(`/video/${id}`)
  },
  searchVideo(keyword) {
    return request.get('/video/search', { params: { keyword } })
  },
  addViewCount(id) {
    return request.post(`/video/${id}/view`)
  }
}

export const categoryApi = {
  getCategoryList() {
    return request.get('/category/list')
  },
  getVideosByCategory(categoryId, params) {
    return request.get(`/category/${categoryId}/videos`, { params })
  }
}

export const commentApi = {
  getCommentList(videoId, params) {
    return request.get(`/comment/${videoId}/list`, { params })
  },
  addComment(data) {
    return request.post('/comment', data)
  },
  deleteComment(id) {
    return request.delete(`/comment/${id}`)
  }
}

export const danmakuApi = {
  getDanmakuList(videoId, episodeId) {
    return request.get('/danmaku/list', { params: { videoId, episodeId } })
  },
  sendDanmaku(data) {
    return request.post('/danmaku', data)
  }
}
