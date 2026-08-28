-- ACG动漫平台数据库初始化脚本

-- 创建数据库
CREATE DATABASE IF NOT EXISTS acg_anime DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE acg_anime;

-- 用户表
CREATE TABLE `user` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL COMMENT '用户名',
  `password` VARCHAR(255) NOT NULL COMMENT '密码（加密）',
  `email` VARCHAR(100) COMMENT '邮箱',
  `phone` VARCHAR(20) COMMENT '手机号',
  `avatar` VARCHAR(255) COMMENT '头像URL',
  `vip_level` INT DEFAULT 0 COMMENT 'VIP等级 0:普通 1:VIP 2:SVIP',
  `vip_expire_time` DATETIME COMMENT 'VIP过期时间',
  `status` INT DEFAULT 1 COMMENT '状态 0:禁用 1:正常',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` INT DEFAULT 0 COMMENT '逻辑删除 0:未删除 1:已删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_email` (`email`),
  KEY `idx_phone` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 分类表
CREATE TABLE `category` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` VARCHAR(50) NOT NULL COMMENT '分类名称',
  `parent_id` BIGINT DEFAULT 0 COMMENT '父分类ID 0表示顶级分类',
  `sort` INT DEFAULT 0 COMMENT '排序',
  `icon` VARCHAR(255) COMMENT '图标',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` INT DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='分类表';

-- 视频表
CREATE TABLE `video` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '视频ID',
  `title` VARCHAR(200) NOT NULL COMMENT '视频标题',
  `cover_url` VARCHAR(255) COMMENT '封面图URL',
  `video_url` VARCHAR(500) COMMENT '视频URL',
  `description` TEXT COMMENT '视频描述',
  `category_id` BIGINT COMMENT '分类ID',
  `year` INT COMMENT '年份',
  `tags` VARCHAR(500) COMMENT '标签（逗号分隔）',
  `view_count` BIGINT DEFAULT 0 COMMENT '播放量',
  `like_count` BIGINT DEFAULT 0 COMMENT '点赞数',
  `favorite_count` BIGINT DEFAULT 0 COMMENT '收藏数',
  `duration` INT COMMENT '时长（秒）',
  `status` INT DEFAULT 1 COMMENT '状态 0:下架 1:上架 2:审核中',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` INT DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_category_id` (`category_id`),
  KEY `idx_view_count` (`view_count`),
  KEY `idx_created_at` (`created_at`),
  FULLTEXT KEY `ft_title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='视频表';

-- 剧集表
CREATE TABLE `episode` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '剧集ID',
  `video_id` BIGINT NOT NULL COMMENT '视频ID',
  `episode_num` INT NOT NULL COMMENT '集数',
  `title` VARCHAR(200) COMMENT '标题',
  `video_url` VARCHAR(500) COMMENT '视频URL',
  `duration` INT COMMENT '时长（秒）',
  `status` INT DEFAULT 1 COMMENT '状态',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` INT DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_video_id` (`video_id`),
  KEY `idx_episode_num` (`episode_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='剧集表';

-- 评论表
CREATE TABLE `comment` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `video_id` BIGINT NOT NULL COMMENT '视频ID',
  `content` TEXT NOT NULL COMMENT '评论内容',
  `parent_id` BIGINT DEFAULT 0 COMMENT '父评论ID 0表示顶级评论',
  `like_count` BIGINT DEFAULT 0 COMMENT '点赞数',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` INT DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_video_id` (`video_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评论表';

-- 弹幕表
CREATE TABLE `danmaku` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '弹幕ID',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `video_id` BIGINT NOT NULL COMMENT '视频ID',
  `episode_id` BIGINT DEFAULT 0 COMMENT '剧集ID 0表示单视频',
  `content` VARCHAR(500) NOT NULL COMMENT '弹幕内容',
  `time_point` INT NOT NULL COMMENT '时间点（秒）',
  `color` VARCHAR(20) DEFAULT '#FFFFFF' COMMENT '颜色',
  `type` INT DEFAULT 0 COMMENT '类型 0:滚动 1:顶部 2:底部',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `deleted` INT DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_video_id` (`video_id`),
  KEY `idx_episode_id` (`episode_id`),
  KEY `idx_time_point` (`time_point`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='弹幕表';

-- 用户收藏表
CREATE TABLE `user_favorite` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `video_id` BIGINT NOT NULL COMMENT '视频ID',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_video` (`user_id`, `video_id`),
  KEY `idx_video_id` (`video_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户收藏表';

-- 观看历史表
CREATE TABLE `watch_history` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `video_id` BIGINT NOT NULL COMMENT '视频ID',
  `episode_id` BIGINT DEFAULT 0 COMMENT '剧集ID',
  `watch_progress` INT DEFAULT 0 COMMENT '观看进度（秒）',
  `last_watch_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后观看时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_video` (`user_id`, `video_id`, `episode_id`),
  KEY `idx_last_watch_time` (`last_watch_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='观看历史表';

-- 点赞记录表
CREATE TABLE `user_like` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `target_id` BIGINT NOT NULL COMMENT '目标ID（视频ID或评论ID）',
  `target_type` INT NOT NULL COMMENT '目标类型 1:视频 2:评论',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_target` (`user_id`, `target_id`, `target_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='点赞记录表';

-- 插入初始分类数据
INSERT INTO `category` (`name`, `parent_id`, `sort`) VALUES
('动漫', 0, 1),
('电影', 0, 2),
('电视剧', 0, 3),
('番剧', 1, 1),
('国产动漫', 1, 2),
('日本动漫', 1, 3),
('欧美动漫', 1, 4),
('热血', 4, 1),
('恋爱', 4, 2),
('校园', 4, 3),
('科幻', 4, 4),
('奇幻', 4, 5);
