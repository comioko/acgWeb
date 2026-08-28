# 部署指南

## 服务器配置建议

### 最小配置（开发/测试环境）
- CPU: 2核
- 内存: 4GB
- 硬盘: 50GB
- 带宽: 5Mbps

### 推荐配置（生产环境 - 1000在线用户）
- CPU: 4核
- 内存: 8GB
- 硬盘: 100GB
- 带宽: 10Mbps

## Docker部署（推荐）

### 1. 编写Dockerfile

**后端Dockerfile** (`acg-backend/Dockerfile`):
```dockerfile
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY target/acg-backend-1.0.0.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

**前端Dockerfile** (`acg-frontend/Dockerfile`):
```dockerfile
FROM node:18-alpine as builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 80
```

### 2. Docker Compose配置

创建 `docker-compose.yml`:

```yaml
version: '3.8'

services:
  mysql:
    image: mysql:8.0
    container_name: acg-mysql
    environment:
      MYSQL_ROOT_PASSWORD: your_password
      MYSQL_DATABASE: acg_anime
    volumes:
      - mysql-data:/var/lib/mysql
      - ./acg-database/init.sql:/docker-entrypoint-initdb.d/init.sql
    ports:
      - "3306:3306"
    networks:
      - acg-network

  redis:
    image: redis:7-alpine
    container_name: acg-redis
    ports:
      - "6379:6379"
    volumes:
      - redis-data:/data
    networks:
      - acg-network

  backend:
    build: ./acg-backend
    container_name: acg-backend
    ports:
      - "8080:8080"
    environment:
      SPRING_DATASOURCE_URL: jdbc:mysql://mysql:3306/acg_anime
      SPRING_REDIS_HOST: redis
    depends_on:
      - mysql
      - redis
    networks:
      - acg-network

  frontend:
    build: ./acg-frontend
    container_name: acg-frontend
    ports:
      - "80:80"
    depends_on:
      - backend
    networks:
      - acg-network

volumes:
  mysql-data:
  redis-data:

networks:
  acg-network:
    driver: bridge
```

### 3. 启动服务

```bash
docker-compose up -d
```

## 传统部署

### 1. 安装依赖环境

```bash
# 安装JDK 17
sudo apt update
sudo apt install openjdk-17-jdk

# 安装Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install nodejs

# 安装MySQL
sudo apt install mysql-server

# 安装Redis
sudo apt install redis-server

# 安装Nginx
sudo apt install nginx
```

### 2. 部署后端

```bash
# 打包
cd acg-backend
mvn clean package

# 部署
sudo mkdir -p /opt/acg-backend
sudo cp target/acg-backend-1.0.0.jar /opt/acg-backend/
sudo cp src/main/resources/application-prod.yml /opt/acg-backend/

# 创建systemd服务
sudo nano /etc/systemd/system/acg-backend.service
```

内容：
```ini
[Unit]
Description=ACG Backend Service
After=syslog.target network.target

[Service]
Type=simple
User=www-data
WorkingDirectory=/opt/acg-backend
ExecStart=/usr/bin/java -jar -Dspring.profiles.active=prod /opt/acg-backend/acg-backend-1.0.0.jar
Restart=always

[Install]
WantedBy=multi-user.target
```

启动服务：
```bash
sudo systemctl daemon-reload
sudo systemctl start acg-backend
sudo systemctl enable acg-backend
```

### 3. 部署前端

```bash
# 构建
cd acg-frontend
npm install
npm run build

# 部署到Nginx
sudo mkdir -p /var/www/acg-frontend
sudo cp -r dist/* /var/www/acg-frontend/
```

### 4. 配置Nginx

创建 `/etc/nginx/sites-available/acg`:

```nginx
server {
    listen 80;
    server_name your-domain.com;

    # 前端静态文件
    location / {
        root /var/www/acg-frontend;
        try_files $uri $uri/ /index.html;
    }

    # 后端API代理
    location /api/ {
        proxy_pass http://localhost:8080/api/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    # 上传文件大小限制
    client_max_body_size 100M;
}
```

启用站点：
```bash
sudo ln -s /etc/nginx/sites-available/acg /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

## SSL证书配置（推荐使用Let's Encrypt）

```bash
# 安装Certbot
sudo apt install certbot python3-certbot-nginx

# 获取证书
sudo certbot --nginx -d your-domain.com

# 自动续期
sudo certbot renew --dry-run
```

## 性能优化

### 1. MySQL优化

编辑 `/etc/mysql/mysql.conf.d/mysqld.cnf`:

```ini
[mysqld]
max_connections = 500
innodb_buffer_pool_size = 2G
innodb_log_file_size = 256M
query_cache_size = 64M
```

### 2. Redis优化

编辑 `/etc/redis/redis.conf`:

```ini
maxmemory 1gb
maxmemory-policy allkeys-lru
```

### 3. Nginx缓存

```nginx
# 静态资源缓存
location ~* \.(jpg|jpeg|png|gif|ico|css|js)$ {
    expires 7d;
    add_header Cache-Control "public, immutable";
}
```

## 监控与日志

### 应用日志

```bash
# 查看后端日志
sudo journalctl -u acg-backend -f

# 查看Nginx日志
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

### 系统监控

推荐工具：
- Prometheus + Grafana（指标监控）
- ELK Stack（日志收集）
- Zabbix（系统监控）

## 备份策略

### 数据库备份

```bash
# 创建备份脚本
nano /opt/scripts/backup-mysql.sh
```

内容：
```bash
#!/bin/bash
BACKUP_DIR="/backup/mysql"
DATE=$(date +%Y%m%d_%H%M%S)
mkdir -p $BACKUP_DIR

mysqldump -u root -p'your_password' acg_anime | gzip > $BACKUP_DIR/acg_anime_$DATE.sql.gz

# 删除7天前的备份
find $BACKUP_DIR -name "*.sql.gz" -mtime +7 -delete
```

设置定时任务：
```bash
chmod +x /opt/scripts/backup-mysql.sh
crontab -e

# 每天凌晨2点备份
0 2 * * * /opt/scripts/backup-mysql.sh
```

## 故障排查

### 常见问题

1. **后端无法启动**
   - 检查端口占用: `sudo netstat -nltp | grep 8080`
   - 查看日志: `sudo journalctl -u acg-backend -n 100`

2. **数据库连接失败**
   - 检查MySQL服务: `sudo systemctl status mysql`
   - 验证连接: `mysql -u root -p`

3. **前端页面空白**
   - 检查Nginx配置: `sudo nginx -t`
   - 查看浏览器控制台错误

## 扩容方案

### 垂直扩容
- 升级服务器配置
- 增加内存、CPU

### 水平扩容
- 部署多个后端实例
- 使用Nginx负载均衡
- MySQL读写分离
- Redis集群

## 安全加固

1. **防火墙配置**
```bash
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
```

2. **定期更新**
```bash
sudo apt update
sudo apt upgrade
```

3. **限制root登录**
- 使用普通用户
- 禁用SSH密码登录，使用密钥认证
