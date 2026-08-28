-- 测试数据脚本（可选）

USE acg_anime;

-- 插入测试用户
INSERT INTO `user` (`username`, `password`, `email`, `phone`, `avatar`, `vip_level`) VALUES
('admin', '$2a$10$xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx', 'admin@acg.com', '13800138000', 'https://avatar.example.com/admin.jpg', 2),
('test_user', '$2a$10$xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx', 'test@acg.com', '13800138001', 'https://avatar.example.com/user.jpg', 1);

-- 插入测试视频
INSERT INTO `video` (`title`, `cover_url`, `video_url`, `description`, `category_id`, `year`, `tags`, `view_count`, `like_count`, `favorite_count`, `duration`, `status`) VALUES
('测试动漫1', 'https://example.com/cover1.jpg', 'https://example.com/video1.mp4', '这是一部精彩的动漫作品', 4, 2024, '热血,冒险,友情', 10000, 500, 200, 1440, 1),
('测试动漫2', 'https://example.com/cover2.jpg', 'https://example.com/video2.mp4', '另一部精彩的动漫', 4, 2024, '恋爱,校园', 8000, 400, 150, 1380, 1),
('测试动漫3', 'https://example.com/cover3.jpg', 'https://example.com/video3.mp4', '科幻题材的动漫', 11, 2024, '科幻,机甲', 12000, 600, 300, 1500, 1);

-- 插入测试剧集
INSERT INTO `episode` (`video_id`, `episode_num`, `title`, `video_url`, `duration`) VALUES
(1, 1, '第1集', 'https://example.com/video1_ep1.mp4', 1440),
(1, 2, '第2集', 'https://example.com/video1_ep2.mp4', 1440),
(1, 3, '第3集', 'https://example.com/video1_ep3.mp4', 1440);

-- 插入测试评论
INSERT INTO `comment` (`user_id`, `video_id`, `content`, `parent_id`, `like_count`) VALUES
(1, 1, '这部动漫真的太好看了！', 0, 50),
(2, 1, '期待下一集更新', 0, 30),
(1, 1, '同意楼上', 1, 10);

-- 插入测试弹幕
INSERT INTO `danmaku` (`user_id`, `video_id`, `episode_id`, `content`, `time_point`, `color`, `type`) VALUES
(1, 1, 1, '前方高能！', 120, '#FFFFFF', 0),
(2, 1, 1, '太燃了！', 300, '#FF0000', 0),
(1, 1, 1, '名场面来了', 450, '#00FF00', 0);
