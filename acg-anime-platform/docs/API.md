# API接口文档

## 基础信息

- 基础路径: `/api`
- 认证方式: JWT Token (Header: `Authorization: Bearer <token>`)
- 响应格式: JSON

## 通用响应格式

```json
{
  "code": 200,
  "message": "操作成功",
  "data": {}
}
```

## 用户模块

### 用户注册
- **接口**: `POST /user/register`
- **参数**:
```json
{
  "username": "string",
  "password": "string",
  "email": "string",
  "phone": "string"
}
```

### 用户登录
- **接口**: `POST /user/login`
- **参数**:
```json
{
  "username": "string",
  "password": "string"
}
```
- **返回**:
```json
{
  "token": "jwt_token",
  "userInfo": {
    "id": 1,
    "username": "string",
    "avatar": "string",
    "vipLevel": 0
  }
}
```

### 获取用户信息
- **接口**: `GET /user/info`
- **需要认证**: 是

### 更新用户信息
- **接口**: `PUT /user/info`
- **需要认证**: 是

## 视频模块

### 获取视频列表
- **接口**: `GET /video/list`
- **参数**:
  - page: 页码
  - pageSize: 每页数量
  - categoryId: 分类ID（可选）
  - orderBy: 排序方式（viewCount, createdAt）

### 获取视频详情
- **接口**: `GET /video/{id}`

### 搜索视频
- **接口**: `GET /video/search`
- **参数**:
  - keyword: 关键词
  - page: 页码
  - pageSize: 每页数量

### 增加播放量
- **接口**: `POST /video/{id}/view`

## 分类模块

### 获取分类列表
- **接口**: `GET /category/list`

### 根据分类获取视频
- **接口**: `GET /category/{categoryId}/videos`
- **参数**:
  - page: 页码
  - pageSize: 每页数量

## 评论模块

### 获取评论列表
- **接口**: `GET /comment/{videoId}/list`
- **参数**:
  - page: 页码
  - pageSize: 每页数量

### 发表评论
- **接口**: `POST /comment`
- **需要认证**: 是
- **参数**:
```json
{
  "videoId": 1,
  "content": "string",
  "parentId": 0
}
```

### 删除评论
- **接口**: `DELETE /comment/{id}`
- **需要认证**: 是

## 弹幕模块

### 获取弹幕列表
- **接口**: `GET /danmaku/list`
- **参数**:
  - videoId: 视频ID
  - episodeId: 剧集ID（可选）

### 发送弹幕
- **接口**: `POST /danmaku`
- **需要认证**: 是
- **参数**:
```json
{
  "videoId": 1,
  "episodeId": 0,
  "content": "string",
  "timePoint": 120,
  "color": "#FFFFFF",
  "type": 0
}
```

## 收藏模块

### 添加收藏
- **接口**: `POST /favorite`
- **需要认证**: 是
- **参数**:
```json
{
  "videoId": 1
}
```

### 取消收藏
- **接口**: `DELETE /favorite/{videoId}`
- **需要认证**: 是

### 获取收藏列表
- **接口**: `GET /favorite/list`
- **需要认证**: 是

## 观看历史模块

### 保存观看进度
- **接口**: `POST /history`
- **需要认证**: 是
- **参数**:
```json
{
  "videoId": 1,
  "episodeId": 0,
  "watchProgress": 120
}
```

### 获取观看历史
- **接口**: `GET /history/list`
- **需要认证**: 是

## 错误码说明

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 400 | 参数错误 |
| 401 | 未授权 |
| 403 | 无权限 |
| 404 | 资源不存在 |
| 500 | 服务器错误 |
