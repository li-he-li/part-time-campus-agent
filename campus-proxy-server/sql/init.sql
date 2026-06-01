-- 新青年校园代理平台 数据库初始化脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS campus_proxy DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE campus_proxy;

-- ==================== 用户表 ====================
CREATE TABLE IF NOT EXISTS `user` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    `username` VARCHAR(50) NOT NULL COMMENT '用户名',
    `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
    `password_hash` VARCHAR(255) NOT NULL COMMENT '密码哈希',
    `avatar` VARCHAR(500) DEFAULT NULL COMMENT '头像URL',
    `role` VARCHAR(20) NOT NULL DEFAULT 'USER' COMMENT '角色: USER/AGENT/ADMIN',
    `student_id` VARCHAR(30) DEFAULT NULL COMMENT '学号',
    `dormitory` VARCHAR(100) DEFAULT NULL COMMENT '宿舍楼',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态: 0-禁用 1-正常',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`),
    UNIQUE KEY `uk_phone` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ==================== 代理资料表 ====================
CREATE TABLE IF NOT EXISTS `agent_profile` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `user_id` BIGINT NOT NULL COMMENT '用户ID',
    `service_types` VARCHAR(255) DEFAULT NULL COMMENT '擅长服务类型(逗号分隔)',
    `rating` DECIMAL(2,1) NOT NULL DEFAULT 5.0 COMMENT '综合评分',
    `total_orders` INT NOT NULL DEFAULT 0 COMMENT '总接单数',
    `description` VARCHAR(500) DEFAULT NULL COMMENT '个人简介',
    `status` TINYINT NOT NULL DEFAULT 0 COMMENT '状态: 0-待审核 1-正常 2-已禁用',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='代理资料表';

-- ==================== 服务分类表 ====================
CREATE TABLE IF NOT EXISTS `service_category` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '分类ID',
    `name` VARCHAR(50) NOT NULL COMMENT '分类名称',
    `icon` VARCHAR(100) DEFAULT NULL COMMENT '图标',
    `description` VARCHAR(200) DEFAULT NULL COMMENT '分类描述',
    `sort_order` INT NOT NULL DEFAULT 0 COMMENT '排序',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='服务分类表';

-- ==================== 服务项表 ====================
CREATE TABLE IF NOT EXISTS `service` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '服务ID',
    `category_id` BIGINT NOT NULL COMMENT '分类ID',
    `agent_id` BIGINT NOT NULL COMMENT '代理用户ID',
    `title` VARCHAR(100) NOT NULL COMMENT '服务标题',
    `description` TEXT DEFAULT NULL COMMENT '服务描述',
    `price` DECIMAL(10,2) NOT NULL COMMENT '价格',
    `estimated_time` VARCHAR(50) DEFAULT NULL COMMENT '预计时间',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态: 0-已下架 1-正常',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_category` (`category_id`),
    KEY `idx_agent` (`agent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='服务项表';

-- ==================== 订单表 ====================
CREATE TABLE IF NOT EXISTS `order` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '订单ID',
    `order_no` VARCHAR(32) NOT NULL COMMENT '订单编号',
    `user_id` BIGINT NOT NULL COMMENT '下单用户ID',
    `agent_id` BIGINT DEFAULT NULL COMMENT '接单代理ID',
    `service_id` BIGINT NOT NULL COMMENT '服务ID',
    `status` VARCHAR(20) NOT NULL DEFAULT 'PENDING' COMMENT '状态: PENDING/ACCEPTED/IN_PROGRESS/TO_CONFIRM/COMPLETED/CANCELLED',
    `amount` DECIMAL(10,2) NOT NULL COMMENT '订单金额',
    `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
    `address` VARCHAR(200) DEFAULT NULL COMMENT '地址(宿舍楼)',
    `pickup_point` VARCHAR(200) DEFAULT NULL COMMENT '取件点',
    `scheduled_time` DATETIME DEFAULT NULL COMMENT '预约时间',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `complete_time` DATETIME DEFAULT NULL COMMENT '完成时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_order_no` (`order_no`),
    KEY `idx_user` (`user_id`),
    KEY `idx_agent` (`agent_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- ==================== 订单状态流水表 ====================
CREATE TABLE IF NOT EXISTS `order_status_log` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `order_id` BIGINT NOT NULL COMMENT '订单ID',
    `from_status` VARCHAR(20) DEFAULT NULL COMMENT '原状态',
    `to_status` VARCHAR(20) NOT NULL COMMENT '新状态',
    `operator_id` BIGINT DEFAULT NULL COMMENT '操作人ID',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
    PRIMARY KEY (`id`),
    KEY `idx_order` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单状态流水表';

-- ==================== 评价表 ====================
CREATE TABLE IF NOT EXISTS `review` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '评价ID',
    `order_id` BIGINT NOT NULL COMMENT '订单ID',
    `user_id` BIGINT NOT NULL COMMENT '评价用户ID',
    `agent_id` BIGINT NOT NULL COMMENT '被评代理ID',
    `rating` TINYINT NOT NULL COMMENT '评分 1-5',
    `content` VARCHAR(500) DEFAULT NULL COMMENT '评价内容',
    `images` VARCHAR(2000) DEFAULT NULL COMMENT '评价图片(JSON数组)',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_order` (`order_id`),
    KEY `idx_agent` (`agent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评价表';

-- ==================== 通知表 ====================
CREATE TABLE IF NOT EXISTS `notification` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '通知ID',
    `user_id` BIGINT NOT NULL COMMENT '接收用户ID',
    `type` VARCHAR(30) NOT NULL COMMENT '通知类型: ORDER_STATUS/SYSTEM/REVIEW',
    `title` VARCHAR(100) NOT NULL COMMENT '标题',
    `content` VARCHAR(500) DEFAULT NULL COMMENT '内容',
    `is_read` TINYINT NOT NULL DEFAULT 0 COMMENT '是否已读: 0-未读 1-已读',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_user` (`user_id`),
    KEY `idx_read` (`is_read`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='通知表';

-- ==================== 二手物品表 ====================
CREATE TABLE IF NOT EXISTS `second_hand_item` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '物品ID',
    `seller_id` BIGINT NOT NULL COMMENT '卖家用户ID',
    `title` VARCHAR(100) NOT NULL COMMENT '标题',
    `description` TEXT DEFAULT NULL COMMENT '描述',
    `price` DECIMAL(10,2) NOT NULL COMMENT '价格',
    `images` VARCHAR(2000) DEFAULT NULL COMMENT '图片(JSON数组)',
    `category` VARCHAR(50) DEFAULT NULL COMMENT '分类',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态: 0-已下架 1-在售 2-已售出',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_seller` (`seller_id`),
    KEY `idx_category` (`category`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='二手物品表';

-- ==================== 初始数据 ====================

-- 服务分类初始数据
INSERT INTO `service_category` (`name`, `icon`, `description`, `sort_order`) VALUES
('快递代取', 'box', '取件更便捷', 1),
('打印代办', 'printer', '提供打印、装订、复印等服务', 2),
('代买代办', 'shopping-cart', '跑腿代买更省心', 3),
('二手寄卖', 'refresh', '闲置交易更放心', 4),
('校园电商代理', 'shop', '货源对接，轻松创业', 5);

-- 管理员账号 (密码: admin123，BCrypt 加密)
INSERT INTO `user` (`username`, `phone`, `password_hash`, `role`, `student_id`) VALUES
('admin', '13800000000', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKfCA3.6V2JFV7GhpyMQ7SA5vsKW', 'ADMIN', '000000');
