# ACG动漫平台

一个基于Vue3 + Spring Boot的商业化动漫视频平台

## 项目简介

本项目是一个功能完整的动漫视频平台，支持视频播放、弹幕、评论、收藏、推荐等核心功能，适合中小型商业化运营。

## 技术栈

### 前端
- **框架**: Vue 3 + Vite
- **UI库**: Element Plus
- **状态管理**: Pinia
- **路由**: Vue Router
- **HTTP客户端**: Axios
- **视频播放器**: DPlayer（支持弹幕）

### 后端
- **框架**: Spring Boot 3.1.5
- **数据库**: MySQL 8.0
- **ORM**: MyBatis-Plus
- **缓存**: Redis
- **搜索引擎**: Elasticsearch
- **认证**: Spring Security + JWT
- **对象存储**: 阿里云OSS
- **API文档**: Knife4j

## 项目结构

```
acg-anime-platform/
├── acg-backend/          # 后端服务
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/acg/
│   │   │   │   ├── config/      # 配置类
│   │   │   │   ├── controller/  # 控制器
│   │   │   │   ├── service/     # 业务逻辑
│   │   │   │   ├── mapper/      # 数据访问
│   │   │   │   ├── entity/      # 实体类
│   │   │   │   ├── dto/         # 数据传输对象
│   │   │   │   ├── vo/          # 视图对象
│   │   │   │   ├── utils/       # 工具类
│   │   │   │   ├── common/      # 通用类
│   │   │   │   └── security/    # 安全配置
│   │   │   └── resources/
│   │   │       ├── application.yml
│   │   │       └── mapper/      # MyBatis XML
│   │   └── test/
│   └── pom.xml
├── acg-frontend/         # 前端应用
│   ├── src/
│   │   ├── api/         # API接口
│   │   ├── assets/      # 静态资源
│   │   ├── components/  # 组件
│   │   ├── views/       # 页面
│   │   ├── router/      # 路由
│   │   ├── store/       # 状态管理
│   │   ├── utils/       # 工具函数
│   │   ├── App.vue
│   │   └── main.js
│   ├── package.json
│   └── vite.config.js
├── acg-database/         # 数据库脚本
│   ├── init.sql         # 初始化SQL
│   └── test_data.sql    # 测试数据
└── docs/                # 项目文档
```

## 快速开始

### 环境要求

- JDK 17+
- Node.js 18+
- MySQL 8.0+
- Redis 7.x
- Elasticsearch 8.x（可选）

### 数据库初始化

1. 创建数据库并导入初始化脚本：

```bash
mysql -u root -p < acg-database/init.sql
```

2. （可选）导入测试数据：

```bash
mysql -u root -p acg_anime < acg-database/test_data.sql
```

### 后端启动

1. 配置数据库连接，复制配置模板：

```bash
cd acg-backend/src/main/resources
cp application-template.yml application-dev.yml
```

2. 修改 `application-dev.yml` 中的数据库、Redis、OSS等配置

3. 启动后端服务：

```bash
cd acg-backend
mvn spring-boot:run
```

后端服务将在 `http://localhost:8080` 启动

API文档地址：`http://localhost:8080/api/doc.html`

### 前端启动

1. 安装依赖：

```bash
cd acg-frontend
npm install
```

2. 启动开发服务器：

```bash
npm run dev
```

前端应用将在 `http://localhost:3000` 启动

### 生产构建

```bash
# 后端打包
cd acg-backend
mvn clean package

# 前端打包
cd acg-frontend
npm run build
```

## 核心功能

### 用户端
- ✅ 用户注册/登录
- ✅ 视频播放（支持弹幕）
- ✅ 视频分类浏览
- ✅ 搜索功能
- ✅ 评论系统
- ✅ 收藏功能
- ✅ 观看历史
- ✅ 个人中心
- ⏳ VIP会员系统
- ⏳ 推荐算法

### 管理后台
- ⏳ 视频管理
- ⏳ 用户管理
- ⏳ 内容审核
- ⏳ 数据统计

## 开发规范

### 代码风格
- 后端：遵循阿里巴巴Java开发规范
- 前端：使用ESLint + Prettier

### Git提交规范
```
feat: 新功能
fix: 修复bug
docs: 文档更新
style: 代码格式调整
refactor: 重构
test: 测试相关
chore: 构建/工具相关
```

## 部署建议

### 小规模部署（<1000在线用户）
```
Nginx -> Spring Boot (2实例) -> MySQL主从 + Redis
         ↓
      阿里云OSS + CDN
```

### 中规模部署（1000-10000在线用户）
```
负载均衡 -> Spring Boot集群 (4-8实例)
           ↓
        MySQL读写分离 + Redis集群 + Elasticsearch
           ↓
        对象存储 + CDN
```

## 性能优化

1. **视频加载优化**
   - 使用CDN加速
   - 多清晰度切换
   - 视频预加载

2. **数据库优化**
   - 合理使用索引
   - 热点数据Redis缓存
   - 读写分离

3. **接口优化**
   - 分页查询
   - 接口限流
   - 数据缓存

## 安全措施

- JWT令牌认证
- 密码BCrypt加密
- SQL注入防护
- XSS攻击防护
- CSRF防护
- 接口限流防刷
- OSS防盗链

## 许可证

MIT License

## 联系方式

- 项目负责人: ACG Team
- 邮箱: support@acg.com
- 技术支持: 请提交Issue

## 更新日志

### v1.0.0 (2026-08-28)
- 初始项目脚手架搭建
- 完成基础功能设计
- 数据库表结构设计完成
