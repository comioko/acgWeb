# 开发指南

## 开发环境搭建

### IDE推荐
- **后端**: IntelliJ IDEA
- **前端**: VS Code

### VS Code插件推荐
- Vue Language Features (Volar)
- ESLint
- Prettier
- Auto Rename Tag
- Path Intellisense

### IDEA插件推荐
- Lombok
- MyBatisX
- Alibaba Java Coding Guidelines

## 代码规范

### 后端规范

#### 命名规范
- 类名: 大驼峰（PascalCase）
- 方法名/变量名: 小驼峰（camelCase）
- 常量: 全大写下划线分隔（UPPER_SNAKE_CASE）
- 包名: 全小写

#### 示例
```java
// Controller
@RestController
@RequestMapping("/video")
public class VideoController {
    
    @GetMapping("/{id}")
    public Result<VideoVO> getVideoById(@PathVariable Long id) {
        return Result.success(videoService.getById(id));
    }
}

// Service
@Service
public class VideoServiceImpl implements VideoService {
    
    @Override
    public VideoVO getById(Long id) {
        Video video = videoMapper.selectById(id);
        return BeanUtil.copyProperties(video, VideoVO.class);
    }
}
```

### 前端规范

#### 命名规范
- 组件名: 大驼峰（PascalCase）
- 文件名: 大驼峰或kebab-case
- 变量/函数: 小驼峰（camelCase）
- 常量: 全大写下划线分隔

#### 组件结构
```vue
<template>
  <div class="component-name">
    <!-- 模板内容 -->
  </div>
</template>

<script setup>
// 导入
import { ref, computed, onMounted } from 'vue'

// Props
const props = defineProps({
  id: Number
})

// Emits
const emit = defineEmits(['update'])

// 响应式数据
const data = ref([])

// 计算属性
const filteredData = computed(() => {
  return data.value.filter(item => item.visible)
})

// 方法
const loadData = async () => {
  // 实现
}

// 生命周期
onMounted(() => {
  loadData()
})
</script>

<style scoped lang="scss">
.component-name {
  // 样式
}
</style>
```

## Git工作流

### 分支策略
- `main`: 生产环境分支
- `develop`: 开发分支
- `feature/*`: 功能分支
- `hotfix/*`: 紧急修复分支

### 工作流程
```bash
# 1. 从develop创建功能分支
git checkout develop
git pull
git checkout -b feature/user-login

# 2. 开发并提交
git add .
git commit -m "feat: 实现用户登录功能"

# 3. 推送到远程
git push origin feature/user-login

# 4. 创建Pull Request到develop分支

# 5. 代码审查通过后合并
```

### 提交信息规范
```
<type>(<scope>): <subject>

<body>

<footer>
```

**Type类型**:
- feat: 新功能
- fix: 修复bug
- docs: 文档更新
- style: 代码格式（不影响功能）
- refactor: 重构
- perf: 性能优化
- test: 测试相关
- chore: 构建/工具相关

**示例**:
```
feat(user): 添加用户注册功能

- 实现用户注册接口
- 添加邮箱验证
- 完成前端注册表单

Closes #123
```

## 调试技巧

### 后端调试

#### IDEA断点调试
1. 在代码行左侧点击设置断点
2. 右键选择Debug方式启动应用
3. 触发对应接口，程序会在断点处暂停

#### 日志调试
```java
@Slf4j
@Service
public class VideoService {
    
    public void processVideo(Long id) {
        log.debug("开始处理视频, id={}", id);
        log.info("视频处理完成");
        log.error("处理失败", exception);
    }
}
```

### 前端调试

#### 浏览器DevTools
- Console: 查看日志和错误
- Network: 查看网络请求
- Vue DevTools: 查看组件状态

#### 代码调试
```javascript
// 在需要调试的地方添加
console.log('变量值:', value)
debugger // 会在此处暂停
```

## 测试

### 后端测试

#### 单元测试
```java
@SpringBootTest
class VideoServiceTest {
    
    @Autowired
    private VideoService videoService;
    
    @Test
    void testGetVideoById() {
        VideoVO video = videoService.getById(1L);
        assertNotNull(video);
        assertEquals("测试视频", video.getTitle());
    }
}
```

#### 接口测试
使用Knife4j或Postman进行接口测试

### 前端测试

#### 组件测试
```javascript
import { mount } from '@vue/test-utils'
import VideoCard from '@/components/VideoCard.vue'

describe('VideoCard', () => {
  it('renders video title', () => {
    const wrapper = mount(VideoCard, {
      props: {
        video: {
          id: 1,
          title: '测试视频'
        }
      }
    })
    expect(wrapper.text()).toContain('测试视频')
  })
})
```

## 常见问题

### 跨域问题
前端开发环境已在`vite.config.js`中配置代理，生产环境通过Nginx配置解决

### 数据库连接超时
检查`application.yml`中的数据库连接池配置

### 前端打包体积过大
- 使用路由懒加载
- 开启Gzip压缩
- CDN加载大型库

## 性能优化建议

### 后端优化
1. **数据库查询优化**
   - 使用索引
   - 避免N+1查询
   - 分页查询大数据量

2. **缓存使用**
   - 热点数据Redis缓存
   - 使用@Cacheable注解

3. **异步处理**
   - 使用@Async处理耗时操作
   - 消息队列处理异步任务

### 前端优化
1. **懒加载**
   - 路由懒加载
   - 图片懒加载
   - 组件按需加载

2. **资源优化**
   - 压缩图片
   - 代码分割
   - Tree Shaking

3. **请求优化**
   - 接口合并
   - 请求缓存
   - 防抖节流

## 最佳实践

### 安全实践
- 密码加密存储
- JWT令牌使用
- XSS防护
- SQL注入防护
- 敏感数据脱敏

### 代码质量
- 代码审查
- 单元测试覆盖
- 使用Sonar进行代码质量分析
- 遵循SOLID原则

### 文档规范
- 及时更新API文档
- 重要功能添加注释
- README保持更新

## 协作规范

### Code Review清单
- [ ] 代码符合规范
- [ ] 有必要的注释
- [ ] 有单元测试
- [ ] 无明显性能问题
- [ ] 无安全漏洞
- [ ] API文档已更新

### 沟通渠道
- 技术讨论: 团队群
- Bug报告: Issue系统
- 需求讨论: 定期会议
