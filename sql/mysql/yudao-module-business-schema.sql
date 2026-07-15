/*
 RuoYi-Vue-Pro optional business module table structures
 Generated from module DO entity classes.
 Modules: yudao-module-mp, yudao-module-pay, yudao-module-mall, yudao-module-crm, yudao-module-erp, yudao-module-iot, yudao-module-mes, yudao-module-wms, yudao-module-im
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 微信公众号 yudao-module-mp
-- ----------------------------

-- Table structure for mp_account
DROP TABLE IF EXISTS `mp_account`;
CREATE TABLE `mp_account` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '公众号名称',
  `account` varchar(255) NULL DEFAULT NULL COMMENT '公众号账号',
  `app_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号 appid',
  `app_secret` varchar(128) NULL DEFAULT NULL COMMENT '公众号密钥',
  `token` varchar(128) NULL DEFAULT NULL COMMENT '公众号token',
  `aes_key` varchar(128) NULL DEFAULT NULL COMMENT '消息加解密密钥',
  `qr_code_url` varchar(512) NULL DEFAULT NULL COMMENT '二维码图片 URL',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公众号账号 DO';

-- Table structure for mp_auto_reply
DROP TABLE IF EXISTS `mp_auto_reply`;
CREATE TABLE `mp_auto_reply` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `account_id` bigint NULL DEFAULT NULL COMMENT '公众号账号的编号；关联 MpAccountDO#getId()',
  `app_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号 appId；冗余 MpAccountDO#getAppId()',
  `type` int NULL DEFAULT NULL COMMENT '回复类型；枚举 MpAutoReplyTypeEnum',
  `request_keyword` varchar(128) NULL DEFAULT NULL COMMENT '请求的关键字；当 #type 为 MpAutoReplyTypeEnum#KEYWORD',
  `request_match` int NULL DEFAULT NULL COMMENT '请求的关键字的匹配；当 #type 为 MpAutoReplyTypeEnum#KEYWORD；枚举 MpAutoReplyMatchEnum',
  `request_message_type` varchar(255) NULL DEFAULT NULL COMMENT '请求的消息类型；当 #type 为 MpAutoReplyTypeEnum#MESSAGE；枚举 XmlMsgType 中的 #REQUEST_MESSAGE_TYPE',
  `response_message_type` text NULL COMMENT '回复的消息类型；枚举 XmlMsgType 中的 TEXT、IMAGE、VOICE、VIDEO、NEWS',
  `response_content` text NULL COMMENT '回复的消息内容；消息类型为 WxConsts.XmlMsgType 的 TEXT',
  `response_media_id` text NULL COMMENT '回复的媒体 id；消息类型为 WxConsts.XmlMsgType 的 IMAGE、VOICE、VIDEO',
  `response_media_url` text NULL COMMENT '回复的媒体 URL',
  `response_title` text NULL COMMENT '回复的标题；消息类型为 WxConsts.XmlMsgType 的 VIDEO',
  `response_description` text NULL COMMENT '回复的描述；消息类型为 WxConsts.XmlMsgType 的 VIDEO',
  `response_thumb_media_id` text NULL COMMENT '回复的缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id；消息类型为 WxConsts.XmlMsgType 的 MUSIC、VIDEO',
  `response_thumb_media_url` text NULL COMMENT '回复的缩略图的媒体 URL；消息类型为 WxConsts.XmlMsgType 的 MUSIC、VIDEO',
  `response_articles` json NULL COMMENT '回复的图文消息；消息类型为 WxConsts.XmlMsgType 的 NEWS',
  `response_music_url` text NULL COMMENT '回复的音乐链接；消息类型为 WxConsts.XmlMsgType 的 MUSIC',
  `response_hq_music_url` text NULL COMMENT '回复的高质量音乐链接；WIFI 环境优先使用该链接播放音乐；消息类型为 WxConsts.XmlMsgType 的 MUSIC',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公众号消息自动回复 DO';

-- Table structure for mp_material
DROP TABLE IF EXISTS `mp_material`;
CREATE TABLE `mp_material` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `account_id` bigint NULL DEFAULT NULL COMMENT '公众号账号的编号；关联 MpAccountDO#getId()',
  `app_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号 appId；冗余 MpAccountDO#getAppId()',
  `media_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号素材 id',
  `type` varchar(255) NULL DEFAULT NULL COMMENT '文件类型；枚举 WxConsts.MediaFileType',
  `permanent` bit(1) NULL DEFAULT NULL COMMENT '是否永久；true - 永久素材；false - 临时素材',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '文件服务器的 URL',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '名字；永久素材：非空；临时素材：可能为空。；1. 为空的情况：粉丝主动发送的图片、语音等；2. 非空的情况：主动发送给粉丝的图片、语音等',
  `mp_url` varchar(512) NULL DEFAULT NULL COMMENT '公众号文件 URL；只有【永久素材】使用',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '视频素材的标题；只有【永久素材】使用',
  `introduction` varchar(255) NULL DEFAULT NULL COMMENT '视频素材的描述；只有【永久素材】使用',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公众号素材 DO；1. 临时素材；2. 永久素材';

-- Table structure for mp_menu
DROP TABLE IF EXISTS `mp_menu`;
CREATE TABLE `mp_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `account_id` bigint NULL DEFAULT NULL COMMENT '公众号账号的编号；关联 MpAccountDO#getId()',
  `app_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号 appId；冗余 MpAccountDO#getAppId()',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '菜单名称',
  `menu_key` varchar(128) NULL DEFAULT NULL COMMENT '菜单标识；支持多 DB 类型时，无法直接使用 key + @TableField("menuKey") 来实现转换，原因是 "menuKey" AS key 而存在报错',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父菜单编号',
  `type` varchar(255) NULL DEFAULT NULL COMMENT '按钮类型；枚举 MenuButtonType',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '网页链接；粉丝点击菜单可打开链接，不超过 1024 字节；类型为 WxConsts.XmlMsgType 的 VIEW、MINIPROGRAM',
  `mini_program_app_id` varchar(255) NULL DEFAULT NULL COMMENT '小程序的 appId；类型为 MenuButtonType 的 MINIPROGRAM',
  `mini_program_page_path` varchar(255) NULL DEFAULT NULL COMMENT '小程序的页面路径；类型为 MenuButtonType 的 MINIPROGRAM',
  `article_id` varchar(255) NULL DEFAULT NULL COMMENT '跳转图文的媒体编号',
  `reply_message_type` varchar(255) NULL DEFAULT NULL COMMENT '消息类型；当 #type 为 CLICK、SCANCODE_WAITMSG；枚举 WxConsts.XmlMsgType 中的 TEXT、IMAGE、VOICE、VIDEO、NEWS、MUSIC',
  `reply_content` text NULL COMMENT '回复的消息内容；消息类型为 WxConsts.XmlMsgType 的 TEXT',
  `reply_media_id` varchar(255) NULL DEFAULT NULL COMMENT '回复的媒体 id；消息类型为 WxConsts.XmlMsgType 的 IMAGE、VOICE、VIDEO',
  `reply_media_url` varchar(512) NULL DEFAULT NULL COMMENT '回复的媒体 URL；消息类型为 WxConsts.XmlMsgType 的 IMAGE、VOICE、VIDEO',
  `reply_title` varchar(255) NULL DEFAULT NULL COMMENT '回复的标题；消息类型为 WxConsts.XmlMsgType 的 VIDEO',
  `reply_description` text NULL COMMENT '回复的描述；消息类型为 WxConsts.XmlMsgType 的 VIDEO',
  `reply_thumb_media_id` varchar(255) NULL DEFAULT NULL COMMENT '回复的缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id；消息类型为 WxConsts.XmlMsgType 的 MUSIC、VIDEO',
  `reply_thumb_media_url` varchar(512) NULL DEFAULT NULL COMMENT '回复的缩略图的媒体 URL；消息类型为 WxConsts.XmlMsgType 的 MUSIC、VIDEO',
  `reply_articles` json NULL COMMENT '回复的图文消息数组；消息类型为 WxConsts.XmlMsgType 的 NEWS',
  `reply_music_url` varchar(512) NULL DEFAULT NULL COMMENT '回复的音乐链接；消息类型为 WxConsts.XmlMsgType 的 MUSIC',
  `reply_hq_music_url` varchar(512) NULL DEFAULT NULL COMMENT '回复的高质量音乐链接；WIFI 环境优先使用该链接播放音乐；消息类型为 WxConsts.XmlMsgType 的 MUSIC',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公众号菜单 DO';

-- Table structure for mp_message
DROP TABLE IF EXISTS `mp_message`;
CREATE TABLE `mp_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `msg_id` bigint NULL DEFAULT NULL COMMENT '微信公众号消息 id',
  `account_id` bigint NULL DEFAULT NULL COMMENT '公众号账号的 ID；关联 MpAccountDO#getId()',
  `app_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号 appid；冗余 MpAccountDO#getAppId()',
  `user_id` bigint NULL DEFAULT NULL COMMENT '公众号粉丝的编号；关联 MpUserDO#getId()',
  `openid` varchar(255) NULL DEFAULT NULL COMMENT '公众号粉丝标志；冗余 MpUserDO#getOpenid()',
  `type` varchar(255) NULL DEFAULT NULL COMMENT '消息类型；枚举 WxConsts.XmlMsgType',
  `send_from` int NULL DEFAULT NULL COMMENT '消息来源；枚举 MpMessageSendFromEnum',
  `content` text NULL COMMENT '消息内容；消息类型为 WxConsts.XmlMsgType 的 TEXT',
  `media_id` varchar(255) NULL DEFAULT NULL COMMENT '媒体文件的编号；消息类型为 WxConsts.XmlMsgType 的 IMAGE、VOICE、VIDEO',
  `media_url` varchar(512) NULL DEFAULT NULL COMMENT '媒体文件的 URL',
  `recognition` varchar(255) NULL DEFAULT NULL COMMENT '语音识别后文本；消息类型为 WxConsts.XmlMsgType 的 VOICE',
  `format` varchar(255) NULL DEFAULT NULL COMMENT '语音格式，如 amr，speex 等；消息类型为 WxConsts.XmlMsgType 的 VOICE',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '标题；消息类型为 WxConsts.XmlMsgType 的 VIDEO、MUSIC、LINK',
  `description` text NULL COMMENT '描述；消息类型为 WxConsts.XmlMsgType 的 VIDEO、MUSIC',
  `thumb_media_id` varchar(255) NULL DEFAULT NULL COMMENT '缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id；消息类型为 WxConsts.XmlMsgType 的 MUSIC、VIDEO',
  `thumb_media_url` varchar(512) NULL DEFAULT NULL COMMENT '缩略图的媒体 URL；消息类型为 WxConsts.XmlMsgType 的 MUSIC、VIDEO',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '点击图文消息跳转链接；消息类型为 WxConsts.XmlMsgType 的 LINK',
  `location_x` double NULL DEFAULT NULL COMMENT '地理位置维度；消息类型为 WxConsts.XmlMsgType 的 LOCATION',
  `location_y` double NULL DEFAULT NULL COMMENT '地理位置经度；消息类型为 WxConsts.XmlMsgType 的 LOCATION',
  `scale` double NULL DEFAULT NULL COMMENT '地图缩放大小；消息类型为 WxConsts.XmlMsgType 的 LOCATION',
  `label` varchar(255) NULL DEFAULT NULL COMMENT '详细地址；消息类型为 WxConsts.XmlMsgType 的 LOCATION；例如说杨浦区黄兴路 221-4 号临',
  `articles` json NULL COMMENT '图文消息数组；消息类型为 WxConsts.XmlMsgType 的 NEWS',
  `music_url` varchar(512) NULL DEFAULT NULL COMMENT '音乐链接；消息类型为 WxConsts.XmlMsgType 的 MUSIC',
  `hq_music_url` varchar(512) NULL DEFAULT NULL COMMENT '高质量音乐链接；WIFI 环境优先使用该链接播放音乐；消息类型为 WxConsts.XmlMsgType 的 MUSIC',
  `event` varchar(255) NULL DEFAULT NULL COMMENT '事件类型；枚举 WxConsts.EventType',
  `event_key` varchar(128) NULL DEFAULT NULL COMMENT '事件 Key；1. WxConsts.EventType 的 SCAN：qrscene_ 为前缀，后面为二维码的参数值；2. WxConsts.EventType 的 CLICK：与自定义菜单接口中 KEY 值对应',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公众号消息 DO';

-- Table structure for mp_message_template
DROP TABLE IF EXISTS `mp_message_template`;
CREATE TABLE `mp_message_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `account_id` bigint NULL DEFAULT NULL COMMENT '公众号账号的编号；关联 MpAccountDO#getId()',
  `app_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号 appId；冗余 MpAccountDO#getAppId()',
  `template_id` text NULL COMMENT '公众号模板 ID',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '标题',
  `content` text NULL COMMENT '模板内容',
  `example` varchar(255) NULL DEFAULT NULL COMMENT '模板示例',
  `primary_industry` varchar(255) NULL DEFAULT NULL COMMENT '模板所属行业的一级行业',
  `deputy_industry` varchar(255) NULL DEFAULT NULL COMMENT '模板所属行业的二级行业',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公众号模版消息 DO';

-- Table structure for mp_tag
DROP TABLE IF EXISTS `mp_tag`;
CREATE TABLE `mp_tag` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `tag_id` bigint NULL DEFAULT NULL COMMENT '公众号标签 id',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '标签名',
  `count` int NULL DEFAULT NULL COMMENT '此标签下粉丝数；冗余：WxUserTag#getCount() 字段，需要管理员点击【同步】后，更新该字段',
  `account_id` bigint NULL DEFAULT NULL COMMENT '公众号账号的编号；关联 MpAccountDO#getId()',
  `app_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号 appId；冗余 MpAccountDO#getAppId()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公众号标签 DO';

-- Table structure for mp_user
DROP TABLE IF EXISTS `mp_user`;
CREATE TABLE `mp_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `openid` varchar(255) NULL DEFAULT NULL COMMENT '粉丝标识',
  `union_id` varchar(255) NULL DEFAULT NULL COMMENT '微信生态唯一标识',
  `subscribe_status` int NULL DEFAULT NULL COMMENT '关注状态；枚举 CommonStatusEnum；1. 开启 - 已关注；2. 禁用 - 取消关注',
  `subscribe_time` datetime NULL DEFAULT NULL COMMENT '关注时间',
  `unsubscribe_time` datetime NULL DEFAULT NULL COMMENT '取消关注时间',
  `nickname` varchar(255) NULL DEFAULT NULL COMMENT '昵称；注意，2021-12-27 公众号接口不再返回头像和昵称，只能通过微信公众号的网页登录获取',
  `head_image_url` varchar(512) NULL DEFAULT NULL COMMENT '头像地址；注意，2021-12-27 公众号接口不再返回头像和昵称，只能通过微信公众号的网页登录获取',
  `language` varchar(255) NULL DEFAULT NULL COMMENT '语言',
  `country` varchar(255) NULL DEFAULT NULL COMMENT '国家',
  `province` varchar(255) NULL DEFAULT NULL COMMENT '省份',
  `city` varchar(255) NULL DEFAULT NULL COMMENT '城市',
  `remark` text NULL COMMENT '备注',
  `tag_ids` json NULL COMMENT '标签编号数组；注意，对应的是 MpTagDO#getTagId() 字段',
  `account_id` bigint NULL DEFAULT NULL COMMENT '公众号账号的编号；关联 MpAccountDO#getId()',
  `app_id` varchar(255) NULL DEFAULT NULL COMMENT '公众号 appId；冗余 MpAccountDO#getAppId()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='微信公众号粉丝 DO';

-- ----------------------------
-- 支付 yudao-module-pay
-- ----------------------------

-- Table structure for pay_app
DROP TABLE IF EXISTS `pay_app`;
CREATE TABLE `pay_app` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '应用编号，数据库自增',
  `app_key` varchar(128) NULL DEFAULT NULL COMMENT '应用标识',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '应用名',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `order_notify_url` varchar(512) NULL DEFAULT NULL COMMENT '支付结果的回调地址',
  `refund_notify_url` varchar(512) NULL DEFAULT NULL COMMENT '退款结果的回调地址',
  `transfer_notify_url` varchar(512) NULL DEFAULT NULL COMMENT '转账结果的回调地址',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付应用 DO；一个商户下，可能会有多个支付应用。例如说，京东有京东商城、京东到家等等；不过一般来说，一个商户，只有一个应用哈~；即 PayMerchantDO : PayAppDO = 1 : n';

-- Table structure for pay_channel
DROP TABLE IF EXISTS `pay_channel`;
CREATE TABLE `pay_channel` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '渠道编号，数据库自增',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '渠道编码；枚举 PayChannelEnum',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `fee_rate` double NULL DEFAULT NULL COMMENT '渠道费率，单位：百分比',
  `remark` text NULL COMMENT '备注',
  `app_id` bigint NULL DEFAULT NULL COMMENT '应用编号；关联 PayAppDO#getId()',
  `config` json NULL COMMENT '支付渠道配置',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付渠道 DO；一个应用下，会有多种支付渠道，例如说微信支付、支付宝支付等等；即 PayAppDO : PayChannelDO = 1 : n';

-- Table structure for pay_demo_order
DROP TABLE IF EXISTS `pay_demo_order`;
CREATE TABLE `pay_demo_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单编号，自增',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品编号',
  `spu_name` varchar(255) NULL DEFAULT NULL COMMENT '商品名称',
  `price` int NULL DEFAULT NULL COMMENT '价格，单位：分',
  `pay_status` bit(1) NULL DEFAULT NULL COMMENT '是否支付',
  `pay_order_id` bigint NULL DEFAULT NULL COMMENT '支付订单编号；对接 pay-module-biz 支付服务的支付订单编号，即 PayOrderDO 的 id 编号',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '付款时间',
  `pay_channel_code` varchar(64) NULL DEFAULT NULL COMMENT '支付渠道；对应 PayChannelEnum 枚举',
  `pay_refund_id` bigint NULL DEFAULT NULL COMMENT '支付退款单号',
  `refund_price` int NULL DEFAULT NULL COMMENT '退款金额，单位：分',
  `refund_time` datetime NULL DEFAULT NULL COMMENT '退款完成时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='示例订单；演示业务系统的订单，如何接入 pay 系统的支付与退款';

-- Table structure for pay_demo_withdraw
DROP TABLE IF EXISTS `pay_demo_withdraw`;
CREATE TABLE `pay_demo_withdraw` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '提现单编号，自增',
  `subject` varchar(255) NULL DEFAULT NULL COMMENT '提现标题',
  `price` int NULL DEFAULT NULL COMMENT '提现金额，单位：分',
  `user_account` varchar(255) NULL DEFAULT NULL COMMENT '收款人账号',
  `user_name` varchar(255) NULL DEFAULT NULL COMMENT '收款人姓名',
  `type` int NULL DEFAULT NULL COMMENT '提现方式；枚举 PayDemoWithdrawTypeEnum',
  `status` int NULL DEFAULT NULL COMMENT '提现状态；枚举 PayDemoWithdrawStatusEnum',
  `pay_transfer_id` bigint NULL DEFAULT NULL COMMENT '转账单编号；关联 PayTransferDO#getId()',
  `transfer_channel_code` varchar(64) NULL DEFAULT NULL COMMENT '转账渠道；枚举 cn.iocoder.yudao.module.pay.enums.PayChannelEnum',
  `transfer_time` datetime NULL DEFAULT NULL COMMENT '转账成功时间',
  `transfer_error_msg` varchar(255) NULL DEFAULT NULL COMMENT '转账错误提示',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='示例提现订单；演示业务系统的转账业务';

-- Table structure for pay_notify_log
DROP TABLE IF EXISTS `pay_notify_log`;
CREATE TABLE `pay_notify_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志编号，自增',
  `task_id` bigint NULL DEFAULT NULL COMMENT '通知任务编号；关联 PayNotifyTaskDO#getId()',
  `notify_times` int NULL DEFAULT NULL COMMENT '第几次被通知；对应到 PayNotifyTaskDO#getNotifyTimes()',
  `response` text NULL COMMENT 'HTTP 响应结果',
  `status` int NULL DEFAULT NULL COMMENT '支付通知状态；枚举 PayNotifyStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商户支付、退款等的通知 Log；每次通知时，都会在该表中，记录一次 Log，方便排查问题';

-- Table structure for pay_notify_task
DROP TABLE IF EXISTS `pay_notify_task`;
CREATE TABLE `pay_notify_task` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，自增',
  `app_id` bigint NULL DEFAULT NULL COMMENT '应用编号；关联 PayAppDO#getId()',
  `type` int NULL DEFAULT NULL COMMENT '通知类型；枚举 PayNotifyTypeEnum',
  `data_id` bigint NULL DEFAULT NULL COMMENT '数据编号，根据不同 type 进行关联：；1. PayNotifyTypeEnum#ORDER 时，关联 PayOrderDO#getId()；2. PayNotifyTypeEnum#REFUND 时，关联 PayRefundDO#getId()；3. PayNotifyTypeEnum#TRANSFER 时，关联 PayTransferDO#getId()',
  `merchant_order_id` varchar(255) NULL DEFAULT NULL COMMENT '商户订单编号',
  `merchant_refund_id` varchar(255) NULL DEFAULT NULL COMMENT '商户退款编号',
  `merchant_transfer_id` varchar(255) NULL DEFAULT NULL COMMENT '商户转账编号',
  `status` int NULL DEFAULT NULL COMMENT '通知状态；枚举 PayNotifyStatusEnum',
  `next_notify_time` datetime NULL DEFAULT NULL COMMENT '下一次通知时间',
  `last_execute_time` datetime NULL DEFAULT NULL COMMENT '最后一次执行时间',
  `notify_times` int NULL DEFAULT NULL COMMENT '当前通知次数',
  `max_notify_times` int NULL DEFAULT NULL COMMENT '最大可通知次数',
  `notify_url` varchar(512) NULL DEFAULT NULL COMMENT '通知地址',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付通知；在支付系统收到支付渠道的支付、退款的结果后，需要不断的通知到业务系统，直到成功。';

-- Table structure for pay_order
DROP TABLE IF EXISTS `pay_order`;
CREATE TABLE `pay_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单编号，数据库自增',
  `app_id` bigint NULL DEFAULT NULL COMMENT '应用编号；关联 PayAppDO#getId()',
  `channel_id` bigint NULL DEFAULT NULL COMMENT '渠道编号；关联 PayChannelDO#getId()',
  `channel_code` varchar(64) NULL DEFAULT NULL COMMENT '渠道编码；枚举 PayChannelEnum',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号',
  `user_type` int NULL DEFAULT NULL COMMENT '用户类型',
  `merchant_order_id` varchar(255) NULL DEFAULT NULL COMMENT '商户订单编号；例如说，内部系统 A 的订单号，需要保证每个 PayAppDO 唯一',
  `subject` varchar(255) NULL DEFAULT NULL COMMENT '商品标题',
  `body` varchar(255) NULL DEFAULT NULL COMMENT '商品描述信息',
  `notify_url` varchar(512) NULL DEFAULT NULL COMMENT '异步通知地址',
  `price` int NULL DEFAULT NULL COMMENT '支付金额，单位：分',
  `channel_fee_rate` double NULL DEFAULT NULL COMMENT '渠道手续费，单位：百分比；冗余 PayChannelDO#getFeeRate()',
  `channel_fee_price` int NULL DEFAULT NULL COMMENT '渠道手续金额，单位：分',
  `status` int NULL DEFAULT NULL COMMENT '支付状态；枚举 PayOrderStatusEnum',
  `user_ip` varchar(50) NULL DEFAULT NULL COMMENT '用户 IP',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '订单失效时间',
  `success_time` datetime NULL DEFAULT NULL COMMENT '订单支付成功时间',
  `extension_id` bigint NULL DEFAULT NULL COMMENT '支付成功的订单拓展单编号；关联 PayOrderExtensionDO#getId()',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '支付成功的外部订单号；关联 PayOrderExtensionDO#getNo()',
  `refund_price` int NULL DEFAULT NULL COMMENT '退款总金额，单位：分',
  `channel_user_id` varchar(255) NULL DEFAULT NULL COMMENT '渠道用户编号；例如说，微信 openid、支付宝账号',
  `channel_order_no` varchar(64) NULL DEFAULT NULL COMMENT '渠道订单号',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付订单 DO';

-- Table structure for pay_order_extension
DROP TABLE IF EXISTS `pay_order_extension`;
CREATE TABLE `pay_order_extension` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单拓展编号，数据库自增',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '外部订单号，根据规则生成；调用支付渠道时，使用该字段作为对接的订单号：；1. 微信支付：对应 JSAPI 支付 的 out_trade_no 字段；2. 支付宝支付：对应 电脑网站支付 的 out_trade_no 字段；例如说，P202110132239124200055',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单号；关联 PayOrderDO#getId()',
  `channel_id` bigint NULL DEFAULT NULL COMMENT '渠道编号；关联 PayChannelDO#getId()',
  `channel_code` varchar(64) NULL DEFAULT NULL COMMENT '渠道编码',
  `user_ip` varchar(50) NULL DEFAULT NULL COMMENT '用户 IP',
  `status` int NULL DEFAULT NULL COMMENT '支付状态；枚举 PayOrderStatusEnum',
  `channel_extras` json NULL COMMENT '支付渠道的额外参数；参见 参数说明',
  `channel_error_code` varchar(64) NULL DEFAULT NULL COMMENT '调用渠道的错误码',
  `channel_error_msg` varchar(255) NULL DEFAULT NULL COMMENT '调用渠道报错时，错误信息',
  `channel_notify_data` text NULL COMMENT '支付渠道的同步/异步通知的内容；对应 PayOrderRespDTO#getRawData()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付订单拓展 DO；每次调用支付渠道，都会生成一条对应记录';

-- Table structure for pay_refund
DROP TABLE IF EXISTS `pay_refund`;
CREATE TABLE `pay_refund` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '退款单编号，数据库自增',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '外部退款号，根据规则生成；调用支付渠道时，使用该字段作为对接的退款号：；1. 微信退款：对应 申请退款 的 out_refund_no 字段；2. 支付宝退款：对应 的 out_request_no 字段',
  `app_id` bigint NULL DEFAULT NULL COMMENT '应用编号；关联 PayAppDO#getId()',
  `channel_id` bigint NULL DEFAULT NULL COMMENT '渠道编号；关联 PayChannelDO#getId()',
  `channel_code` varchar(64) NULL DEFAULT NULL COMMENT '渠道编码；枚举 PayChannelEnum',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单编号；关联 PayOrderDO#getId()',
  `order_no` varchar(64) NULL DEFAULT NULL COMMENT '支付订单编号；冗余 PayOrderDO#getNo()',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号',
  `user_type` int NULL DEFAULT NULL COMMENT '用户类型',
  `merchant_order_id` varchar(255) NULL DEFAULT NULL COMMENT '商户订单编号；例如说，内部系统 A 的订单号，需要保证每个 PayAppDO 唯一',
  `merchant_refund_id` varchar(255) NULL DEFAULT NULL COMMENT '商户退款订单号；例如说，内部系统 A 的订单号，需要保证每个 PayAppDO 唯一',
  `notify_url` varchar(512) NULL DEFAULT NULL COMMENT '异步通知地址',
  `status` int NULL DEFAULT NULL COMMENT '退款状态；枚举 PayRefundStatusEnum',
  `pay_price` int NULL DEFAULT NULL COMMENT '支付金额，单位：分',
  `refund_price` int NULL DEFAULT NULL COMMENT '退款金额，单位：分',
  `reason` varchar(255) NULL DEFAULT NULL COMMENT '退款原因',
  `user_ip` varchar(50) NULL DEFAULT NULL COMMENT '用户 IP',
  `channel_order_no` varchar(64) NULL DEFAULT NULL COMMENT '渠道订单号；冗余 PayOrderDO#getChannelOrderNo()',
  `channel_refund_no` varchar(64) NULL DEFAULT NULL COMMENT '渠道退款单号；1. 微信退款：对应 申请退款 的 refund_id 字段；2. 支付宝退款：没有字段',
  `success_time` datetime NULL DEFAULT NULL COMMENT '退款成功时间',
  `channel_error_code` varchar(64) NULL DEFAULT NULL COMMENT '调用渠道的错误码',
  `channel_error_msg` varchar(255) NULL DEFAULT NULL COMMENT '调用渠道的错误提示',
  `channel_notify_data` text NULL COMMENT '支付渠道的同步/异步通知的内容；对应 PayRefundRespDTO#getRawData()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付退款单 DO；一个支付订单，可以拥有多个支付退款单；即 PayOrderDO : PayRefundDO = 1 : n';

-- Table structure for pay_transfer
DROP TABLE IF EXISTS `pay_transfer`;
CREATE TABLE `pay_transfer` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '转账单号',
  `app_id` bigint NULL DEFAULT NULL COMMENT '应用编号；关联 PayAppDO#getId()',
  `channel_id` bigint NULL DEFAULT NULL COMMENT '转账渠道编号；关联 PayChannelDO#getId()',
  `channel_code` varchar(64) NULL DEFAULT NULL COMMENT '转账渠道编码；枚举 PayChannelEnum',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号',
  `user_type` int NULL DEFAULT NULL COMMENT '用户类型',
  `merchant_transfer_id` varchar(255) NULL DEFAULT NULL COMMENT '商户转账单编号；例如说，内部系统 A 的订单号，需要保证每个 PayAppDO 唯一',
  `subject` varchar(255) NULL DEFAULT NULL COMMENT '转账标题',
  `price` int NULL DEFAULT NULL COMMENT '转账金额，单位：分',
  `user_account` varchar(255) NULL DEFAULT NULL COMMENT '收款人账号',
  `user_name` varchar(255) NULL DEFAULT NULL COMMENT '收款人姓名',
  `status` int NULL DEFAULT NULL COMMENT '转账状态；枚举 PayTransferStatusEnum',
  `success_time` datetime NULL DEFAULT NULL COMMENT '订单转账成功时间',
  `notify_url` varchar(512) NULL DEFAULT NULL COMMENT '异步通知地址',
  `user_ip` varchar(50) NULL DEFAULT NULL COMMENT '用户 IP',
  `channel_extras` json NULL COMMENT '渠道的额外参数',
  `channel_transfer_no` varchar(64) NULL DEFAULT NULL COMMENT '渠道转账单号',
  `channel_error_code` varchar(64) NULL DEFAULT NULL COMMENT '调用渠道的错误码',
  `channel_error_msg` varchar(255) NULL DEFAULT NULL COMMENT '调用渠道的错误提示',
  `channel_notify_data` text NULL COMMENT '渠道的同步/异步通知的内容',
  `channel_package_info` varchar(255) NULL DEFAULT NULL COMMENT '渠道 package 信息；特殊：目前只有微信转账有这个东西！！！',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='转账单 DO';

-- Table structure for pay_wallet
DROP TABLE IF EXISTS `pay_wallet`;
CREATE TABLE `pay_wallet` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户 id；关联 MemberUserDO 的 id 编号；关联 AdminUserDO 的 id 编号',
  `user_type` int NULL DEFAULT NULL COMMENT '用户类型, 预留 多商户转帐可能需要用到；关联 UserTypeEnum',
  `balance` int NULL DEFAULT NULL COMMENT '余额，单位分',
  `freeze_price` int NULL DEFAULT NULL COMMENT '冻结金额，单位分',
  `total_expense` int NULL DEFAULT NULL COMMENT '累计支出，单位分',
  `total_recharge` int NULL DEFAULT NULL COMMENT '累计充值，单位分',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员钱包 DO';

-- Table structure for pay_wallet_recharge
DROP TABLE IF EXISTS `pay_wallet_recharge`;
CREATE TABLE `pay_wallet_recharge` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `wallet_id` bigint NULL DEFAULT NULL COMMENT '钱包编号；关联 PayWalletDO#getId()',
  `total_price` int NULL DEFAULT NULL COMMENT '用户实际到账余额；例如充 100 送 20，则该值是 120',
  `pay_price` int NULL DEFAULT NULL COMMENT '实际支付金额',
  `bonus_price` int NULL DEFAULT NULL COMMENT '钱包赠送金额',
  `package_id` bigint NULL DEFAULT NULL COMMENT '充值套餐编号；关联 PayWalletRechargeDO#getPackageId() 字段',
  `pay_status` bit(1) NULL DEFAULT NULL COMMENT '是否已支付；true - 已支付；false - 未支付',
  `pay_order_id` bigint NULL DEFAULT NULL COMMENT '支付订单编号；关联 PayOrderDO#getId()',
  `pay_channel_code` varchar(64) NULL DEFAULT NULL COMMENT '支付成功的支付渠道；冗余 PayOrderDO#getChannelCode()',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '订单支付时间',
  `pay_refund_id` bigint NULL DEFAULT NULL COMMENT '支付退款单编号；关联 PayRefundDO#getId()',
  `refund_total_price` int NULL DEFAULT NULL COMMENT '退款金额，包含赠送金额',
  `refund_pay_price` int NULL DEFAULT NULL COMMENT '退款支付金额',
  `refund_bonus_price` int NULL DEFAULT NULL COMMENT '退款钱包赠送金额',
  `refund_time` datetime NULL DEFAULT NULL COMMENT '退款时间',
  `refund_status` int NULL DEFAULT NULL COMMENT '退款状态；枚举 PayRefundStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员钱包充值';

-- Table structure for pay_wallet_recharge_package
DROP TABLE IF EXISTS `pay_wallet_recharge_package`;
CREATE TABLE `pay_wallet_recharge_package` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '套餐名',
  `pay_price` int NULL DEFAULT NULL COMMENT '支付金额',
  `bonus_price` int NULL DEFAULT NULL COMMENT '赠送金额',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员钱包充值套餐 DO；通过充值套餐时，可以赠送一定金额；';

-- Table structure for pay_wallet_transaction
DROP TABLE IF EXISTS `pay_wallet_transaction`;
CREATE TABLE `pay_wallet_transaction` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '流水号',
  `wallet_id` bigint NULL DEFAULT NULL COMMENT '钱包编号；关联 PayWalletDO#getId()',
  `biz_type` int NULL DEFAULT NULL COMMENT '关联业务分类；枚举 PayWalletBizTypeEnum#getType()',
  `biz_id` varchar(255) NULL DEFAULT NULL COMMENT '关联业务编号',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '流水说明',
  `price` int NULL DEFAULT NULL COMMENT '交易金额，单位分；正值表示余额增加，负值表示余额减少',
  `balance` int NULL DEFAULT NULL COMMENT '交易后余额，单位分',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员钱包流水 DO';

-- ----------------------------
-- 商城 yudao-module-mall
-- ----------------------------

-- Table structure for product_brand
DROP TABLE IF EXISTS `product_brand`;
CREATE TABLE `product_brand` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '品牌编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '品牌名称',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '品牌图片',
  `sort` int NULL DEFAULT NULL COMMENT '品牌排序',
  `description` text NULL COMMENT '品牌描述',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品品牌 DO';

-- Table structure for product_browse_history
DROP TABLE IF EXISTS `product_browse_history`;
CREATE TABLE `product_browse_history` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录编号',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号',
  `user_deleted` bit(1) NULL DEFAULT NULL COMMENT '用户是否删除',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品浏览记录 DO';

-- Table structure for product_category
DROP TABLE IF EXISTS `product_category`;
CREATE TABLE `product_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父分类编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '分类名称',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '移动端分类图；建议 180*180 分辨率',
  `sort` int NULL DEFAULT NULL COMMENT '分类排序',
  `status` int NULL DEFAULT NULL COMMENT '开启状态；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品分类 DO';

-- Table structure for product_comment
DROP TABLE IF EXISTS `product_comment`;
CREATE TABLE `product_comment` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评论编号，主键自增',
  `user_id` bigint NULL DEFAULT NULL COMMENT '评价人的用户编号；关联 MemberUserDO 的 id 编号',
  `user_nickname` varchar(255) NULL DEFAULT NULL COMMENT '评价人名称',
  `user_avatar` varchar(512) NULL DEFAULT NULL COMMENT '评价人头像',
  `anonymous` bit(1) NULL DEFAULT NULL COMMENT '是否匿名',
  `order_id` bigint NULL DEFAULT NULL COMMENT '交易订单编号；关联 TradeOrderDO 的 id 编号',
  `order_item_id` bigint NULL DEFAULT NULL COMMENT '交易订单项编号；关联 TradeOrderItemDO 的 id 编号',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号；关联 ProductSpuDO#getId()',
  `spu_name` varchar(255) NULL DEFAULT NULL COMMENT '商品 SPU 名称；关联 ProductSpuDO#getName()',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 ProductSkuDO#getId()',
  `sku_pic_url` varchar(512) NULL DEFAULT NULL COMMENT '商品 SKU 图片地址；关联 ProductSkuDO#getPicUrl()',
  `sku_properties` json NULL COMMENT '属性数组，JSON 格式；关联 ProductSkuDO#getProperties()',
  `visible` bit(1) NULL DEFAULT NULL COMMENT '是否可见；true:显示；false:隐藏',
  `scores` int NULL DEFAULT NULL COMMENT '评分星级；1-5 分',
  `description_scores` int NULL DEFAULT NULL COMMENT '描述星级；1-5 星',
  `benefit_scores` int NULL DEFAULT NULL COMMENT '服务星级；1-5 星',
  `content` text NULL COMMENT '评论内容',
  `pic_urls` json NULL COMMENT '评论图片地址数组',
  `reply_status` bit(1) NULL DEFAULT NULL COMMENT '商家是否回复',
  `reply_user_id` bigint NULL DEFAULT NULL COMMENT '回复管理员编号；关联 AdminUserDO 的 id 编号',
  `reply_content` text NULL COMMENT '商家回复内容',
  `reply_time` datetime NULL DEFAULT NULL COMMENT '商家回复时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品评论 DO';

-- Table structure for product_favorite
DROP TABLE IF EXISTS `product_favorite`;
CREATE TABLE `product_favorite` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 MemberUserDO 的 id 编号',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号；关联 ProductSpuDO#getId()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品收藏 DO';

-- Table structure for product_property
DROP TABLE IF EXISTS `product_property`;
CREATE TABLE `product_property` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '名称',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品属性项 DO';

-- Table structure for product_property_value
DROP TABLE IF EXISTS `product_property_value`;
CREATE TABLE `product_property_value` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `property_id` bigint NULL DEFAULT NULL COMMENT '属性项的编号；关联 ProductPropertyDO#getId()',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '名称',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品属性值 DO';

-- Table structure for product_sku
DROP TABLE IF EXISTS `product_sku`;
CREATE TABLE `product_sku` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '商品 SKU 编号，自增',
  `spu_id` bigint NULL DEFAULT NULL COMMENT 'SPU 编号；关联 ProductSpuDO#getId()',
  `properties` json NULL COMMENT '属性数组，JSON 格式',
  `price` int NULL DEFAULT NULL COMMENT '商品价格，单位：分',
  `market_price` int NULL DEFAULT NULL COMMENT '市场价，单位：分',
  `cost_price` int NULL DEFAULT NULL COMMENT '成本价，单位：分',
  `bar_code` varchar(64) NULL DEFAULT NULL COMMENT '商品条码',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '图片地址',
  `stock` int NULL DEFAULT NULL COMMENT '库存',
  `weight` double NULL DEFAULT NULL COMMENT '商品重量，单位：kg 千克',
  `volume` double NULL DEFAULT NULL COMMENT '商品体积，单位：m^3 平米',
  `first_brokerage_price` int NULL DEFAULT NULL COMMENT '一级分销的佣金，单位：分',
  `second_brokerage_price` int NULL DEFAULT NULL COMMENT '二级分销的佣金，单位：分',
  `sales_count` int NULL DEFAULT NULL COMMENT '商品销量',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品 SKU DO';

-- Table structure for product_spu
DROP TABLE IF EXISTS `product_spu`;
CREATE TABLE `product_spu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '商品 SPU 编号，自增',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '商品名称',
  `keyword` varchar(128) NULL DEFAULT NULL COMMENT '关键字',
  `introduction` varchar(255) NULL DEFAULT NULL COMMENT '商品简介',
  `description` text NULL COMMENT '商品详情',
  `category_id` bigint NULL DEFAULT NULL COMMENT '商品分类编号；关联 ProductCategoryDO#getId()',
  `brand_id` bigint NULL DEFAULT NULL COMMENT '商品品牌编号；关联 ProductBrandDO#getId()',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '商品封面图',
  `slider_pic_urls` json NULL COMMENT '商品轮播图',
  `sort` int NULL DEFAULT NULL COMMENT '排序字段',
  `status` int NULL DEFAULT NULL COMMENT '商品状态；枚举 ProductSpuStatusEnum',
  `spec_type` bit(1) NULL DEFAULT NULL COMMENT '规格类型；false - 单规格；true - 多规格',
  `price` int NULL DEFAULT NULL COMMENT '商品价格，单位使用：分；基于其对应的 ProductSkuDO#getPrice() sku单价最低的商品的',
  `market_price` int NULL DEFAULT NULL COMMENT '市场价，单位使用：分；基于其对应的 ProductSkuDO#getMarketPrice() sku单价最低的商品的',
  `cost_price` int NULL DEFAULT NULL COMMENT '成本价，单位使用：分；基于其对应的 ProductSkuDO#getCostPrice() sku单价最低的商品的',
  `stock` int NULL DEFAULT NULL COMMENT '库存；基于其对应的 ProductSkuDO#getStock() 求和',
  `delivery_types` json NULL COMMENT '配送方式数组；对应 DeliveryTypeEnum 枚举',
  `delivery_template_id` bigint NULL DEFAULT NULL COMMENT '物流配置模板编号；对应 TradeDeliveryExpressTemplateDO 的 id 编号',
  `give_integral` int NULL DEFAULT NULL COMMENT '赠送积分',
  `sub_commission_type` bit(1) NULL DEFAULT NULL COMMENT '分销类型；false - 默认；true - 自行设置',
  `sales_count` int NULL DEFAULT NULL COMMENT '商品销量',
  `virtual_sales_count` int NULL DEFAULT NULL COMMENT '虚拟销量',
  `browse_count` int NULL DEFAULT NULL COMMENT '浏览量',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品 SPU DO';

-- Table structure for product_statistics
DROP TABLE IF EXISTS `product_statistics`;
CREATE TABLE `product_statistics` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `time` date NULL DEFAULT NULL COMMENT '统计日期',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号',
  `browse_count` int NULL DEFAULT NULL COMMENT '浏览量',
  `browse_user_count` int NULL DEFAULT NULL COMMENT '访客量',
  `favorite_count` int NULL DEFAULT NULL COMMENT '收藏数量',
  `cart_count` int NULL DEFAULT NULL COMMENT '加购数量',
  `order_count` int NULL DEFAULT NULL COMMENT '下单件数',
  `order_pay_count` int NULL DEFAULT NULL COMMENT '支付件数',
  `order_pay_price` int NULL DEFAULT NULL COMMENT '支付金额，单位：分',
  `after_sale_count` int NULL DEFAULT NULL COMMENT '退款件数',
  `after_sale_refund_price` int NULL DEFAULT NULL COMMENT '退款金额，单位：分',
  `browse_convert_percent` int NULL DEFAULT NULL COMMENT '访客支付转化率（百分比）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品统计 DO';

-- Table structure for promotion_article
DROP TABLE IF EXISTS `promotion_article`;
CREATE TABLE `promotion_article` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '文章管理编号',
  `category_id` bigint NULL DEFAULT NULL COMMENT '分类编号 ArticleCategoryDO#id',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '关联商品编号 ProductSpuDO#id',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '文章标题',
  `author` varchar(255) NULL DEFAULT NULL COMMENT '文章作者',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '文章封面图片地址',
  `introduction` varchar(255) NULL DEFAULT NULL COMMENT '文章简介',
  `browse_count` int NULL DEFAULT NULL COMMENT '浏览次数',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `recommend_hot` bit(1) NULL DEFAULT NULL COMMENT '是否热门(小程序)',
  `recommend_banner` bit(1) NULL DEFAULT NULL COMMENT '是否轮播图(小程序)',
  `content` text NULL COMMENT '文章内容',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章管理 DO';

-- Table structure for promotion_article_category
DROP TABLE IF EXISTS `promotion_article_category`;
CREATE TABLE `promotion_article_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '文章分类编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '文章分类名称',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '图标地址',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章分类 DO';

-- Table structure for promotion_banner
DROP TABLE IF EXISTS `promotion_banner`;
CREATE TABLE `promotion_banner` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '标题',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '跳转链接',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '图片链接',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `status` int NULL DEFAULT NULL COMMENT '状态 CommonStatusEnum',
  `position` int NULL DEFAULT NULL COMMENT '定位 BannerPositionEnum',
  `memo` varchar(255) NULL DEFAULT NULL COMMENT '备注',
  `browse_count` int NULL DEFAULT NULL COMMENT '点击次数',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='banner DO';

-- Table structure for promotion_bargain_activity
DROP TABLE IF EXISTS `promotion_bargain_activity`;
CREATE TABLE `promotion_bargain_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '砍价活动编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '砍价活动名称',
  `start_time` datetime NULL DEFAULT NULL COMMENT '活动开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '活动结束时间',
  `status` int NULL DEFAULT NULL COMMENT '活动状态；枚举 CommonStatusEnum',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号',
  `bargain_first_price` int NULL DEFAULT NULL COMMENT '砍价起始价格，单位：分',
  `bargain_min_price` int NULL DEFAULT NULL COMMENT '砍价底价，单位：分',
  `stock` int NULL DEFAULT NULL COMMENT '砍价库存(剩余库存砍价时扣减)',
  `total_stock` int NULL DEFAULT NULL COMMENT '砍价总库存',
  `help_max_count` int NULL DEFAULT NULL COMMENT '砍价人数；需要多少人，砍价才能成功，即 BargainRecordDO#getStatus() 更新为 BargainRecordDO#getStatus() 成功状态',
  `bargain_count` int NULL DEFAULT NULL COMMENT '帮砍次数；单个活动，用户可以帮砍的次数。；例如说：帮砍次数为 1 时，A 和 B 同时将该活动链接发给 C，C 只能帮其中一个人砍价。',
  `total_limit_count` int NULL DEFAULT NULL COMMENT '总限购数量',
  `random_min_price` int NULL DEFAULT NULL COMMENT '用户每次砍价的最小金额，单位：分',
  `random_max_price` int NULL DEFAULT NULL COMMENT '用户每次砍价的最大金额，单位：分',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='砍价活动 DO';

-- Table structure for promotion_bargain_help
DROP TABLE IF EXISTS `promotion_bargain_help`;
CREATE TABLE `promotion_bargain_help` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `activity_id` bigint NULL DEFAULT NULL COMMENT '砍价活动编号；关联 BargainActivityDO#getId() 字段',
  `record_id` bigint NULL DEFAULT NULL COMMENT '砍价记录编号；关联 BargainRecordDO#getId() 字段',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号',
  `reduce_price` int NULL DEFAULT NULL COMMENT '减少价格，单位：分',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='砍价助力 DO';

-- Table structure for promotion_bargain_record
DROP TABLE IF EXISTS `promotion_bargain_record`;
CREATE TABLE `promotion_bargain_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号',
  `activity_id` bigint NULL DEFAULT NULL COMMENT '砍价活动编号；关联 BargainActivityDO#getId() 字段',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号',
  `bargain_first_price` int NULL DEFAULT NULL COMMENT '砍价起始价格，单位：分',
  `bargain_price` int NULL DEFAULT NULL COMMENT '当前砍价，单位：分',
  `status` int NULL DEFAULT NULL COMMENT '砍价状态；砍价成功的条件是：（2 选 1）；1. 砍价到 BargainActivityDO#getBargainMinPrice() 底价；2. 助力人数到达 BargainActivityDO#getHelpMaxCount() 人；枚举 BargainRecordStatusEnum',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单编号',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='砍价记录 DO TODO';

-- Table structure for promotion_combination_activity
DROP TABLE IF EXISTS `promotion_combination_activity`;
CREATE TABLE `promotion_combination_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '活动编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '拼团名称',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号；关联 ProductSpuDO 的 id',
  `total_limit_count` int NULL DEFAULT NULL COMMENT '总限购数量',
  `single_limit_count` int NULL DEFAULT NULL COMMENT '单次限购数量',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `user_size` int NULL DEFAULT NULL COMMENT '几人团',
  `virtual_group` bit(1) NULL DEFAULT NULL COMMENT '虚拟成团',
  `status` int NULL DEFAULT NULL COMMENT '活动状态；枚举 CommonStatusEnum',
  `limit_duration` int NULL DEFAULT NULL COMMENT '限制时长（小时）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='拼团活动 DO';

-- Table structure for promotion_combination_product
DROP TABLE IF EXISTS `promotion_combination_product`;
CREATE TABLE `promotion_combination_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `activity_id` bigint NULL DEFAULT NULL COMMENT '拼团活动编号',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号',
  `combination_price` int NULL DEFAULT NULL COMMENT '拼团价格，单位分',
  `activity_status` int NULL DEFAULT NULL COMMENT '拼团商品状态；关联 CombinationActivityDO#getStatus()',
  `activity_start_time` datetime NULL DEFAULT NULL COMMENT '活动开始时间点；冗余 CombinationActivityDO#getStartTime()',
  `activity_end_time` datetime NULL DEFAULT NULL COMMENT '活动结束时间点；冗余 CombinationActivityDO#getEndTime()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='拼团商品 DO';

-- Table structure for promotion_combination_record
DROP TABLE IF EXISTS `promotion_combination_record`;
CREATE TABLE `promotion_combination_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `activity_id` bigint NULL DEFAULT NULL COMMENT '拼团活动编号；关联 CombinationActivityDO#getId()',
  `combination_price` int NULL DEFAULT NULL COMMENT '拼团商品单价；冗余 CombinationProductDO#getCombinationPrice()',
  `spu_id` bigint NULL DEFAULT NULL COMMENT 'SPU 编号',
  `spu_name` varchar(255) NULL DEFAULT NULL COMMENT '商品名字',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '商品图片',
  `sku_id` bigint NULL DEFAULT NULL COMMENT 'SKU 编号',
  `count` int NULL DEFAULT NULL COMMENT '购买的商品数量',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号',
  `nickname` varchar(255) NULL DEFAULT NULL COMMENT '用户昵称',
  `avatar` varchar(512) NULL DEFAULT NULL COMMENT '用户头像',
  `head_id` bigint NULL DEFAULT NULL COMMENT '团长编号；关联 CombinationRecordDO#getId()；如果是团长，则它的值是 #HEAD_ID_GROUP',
  `status` int NULL DEFAULT NULL COMMENT '开团状态；关联 CombinationRecordStatusEnum',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单编号',
  `user_size` int NULL DEFAULT NULL COMMENT '开团需要人数；关联 CombinationActivityDO#getUserSize()',
  `user_count` int NULL DEFAULT NULL COMMENT '已加入拼团人数',
  `virtual_group` bit(1) NULL DEFAULT NULL COMMENT '是否虚拟成团；默认为 false。；拼团过期都还没有成功，如果 CombinationActivityDO#getVirtualGroup() 为 true，则执行虚拟成团的逻辑，才会更新该字段为 true',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '过期时间；基于 CombinationRecordDO#getStartTime() + CombinationActivityDO#getLimitDuration() 计算',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间 (订单付款后开始的时间)',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间（成团时间/失败时间）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='拼团记录 DO；1. 用户参与拼团时，会创建一条记录；2. 团长的拼团记录，和参团人的拼团记录，通过 #headId 关联';

-- Table structure for promotion_coupon
DROP TABLE IF EXISTS `promotion_coupon`;
CREATE TABLE `promotion_coupon` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '优惠劵编号',
  `template_id` bigint NULL DEFAULT NULL COMMENT '优惠劵模板编号；关联 CouponTemplateDO#getId()',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '优惠劵名；冗余 CouponTemplateDO#getName()',
  `status` int NULL DEFAULT NULL COMMENT '优惠码状态；枚举 CouponStatusEnum',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 MemberUserDO 的 id 字段',
  `take_type` int NULL DEFAULT NULL COMMENT '领取类型；枚举 CouponTakeTypeEnum',
  `use_price` int NULL DEFAULT NULL COMMENT '是否设置满多少金额可用，单位：分；冗余 CouponTemplateDO#getUsePrice()',
  `valid_start_time` datetime NULL DEFAULT NULL COMMENT '生效开始时间',
  `valid_end_time` datetime NULL DEFAULT NULL COMMENT '生效结束时间',
  `product_scope` int NULL DEFAULT NULL COMMENT '商品范围；枚举 PromotionProductScopeEnum',
  `product_scope_values` json NULL COMMENT '商品范围编号的数组；冗余 CouponTemplateDO#getProductScopeValues()',
  `discount_type` int NULL DEFAULT NULL COMMENT '折扣类型；冗余 CouponTemplateDO#getDiscountType()',
  `discount_percent` int NULL DEFAULT NULL COMMENT '折扣百分比；冗余 CouponTemplateDO#getDiscountPercent()',
  `discount_price` int NULL DEFAULT NULL COMMENT '优惠金额，单位：分；冗余 CouponTemplateDO#getDiscountPrice()',
  `discount_limit_price` int NULL DEFAULT NULL COMMENT '折扣上限，仅在 #discountType 等于 PromotionDiscountTypeEnum#PERCENT 时生效；冗余 CouponTemplateDO#getDiscountLimitPrice()',
  `use_order_id` bigint NULL DEFAULT NULL COMMENT '使用订单号',
  `use_time` datetime NULL DEFAULT NULL COMMENT '使用时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='优惠劵 DO';

-- Table structure for promotion_coupon_template
DROP TABLE IF EXISTS `promotion_coupon_template`;
CREATE TABLE `promotion_coupon_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '模板编号，自增唯一',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '优惠劵名',
  `description` text NULL COMMENT '优惠券说明',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `total_count` int NULL DEFAULT NULL COMMENT '发放数量；-1 - 则表示不限制发放数量',
  `take_limit_count` int NULL DEFAULT NULL COMMENT '每人限领个数；-1 - 则表示不限制',
  `take_type` int NULL DEFAULT NULL COMMENT '领取方式；枚举 CouponTakeTypeEnum',
  `use_price` int NULL DEFAULT NULL COMMENT '是否设置满多少金额可用，单位：分；0 - 不限制；大于 0 - 多少金额可用',
  `product_scope` int NULL DEFAULT NULL COMMENT '商品范围；枚举 PromotionProductScopeEnum',
  `product_scope_values` json NULL COMMENT '商品范围编号的数组',
  `validity_type` int NULL DEFAULT NULL COMMENT '生效日期类型；枚举 CouponTemplateValidityTypeEnum',
  `valid_start_time` datetime NULL DEFAULT NULL COMMENT '固定日期 - 生效开始时间；当 #validityType 为 CouponTemplateValidityTypeEnum#DATE',
  `valid_end_time` datetime NULL DEFAULT NULL COMMENT '固定日期 - 生效结束时间；当 #validityType 为 CouponTemplateValidityTypeEnum#DATE',
  `fixed_start_term` int NULL DEFAULT NULL COMMENT '领取日期 - 开始天数；当 #validityType 为 CouponTemplateValidityTypeEnum#TERM',
  `fixed_end_term` int NULL DEFAULT NULL COMMENT '领取日期 - 结束天数；当 #validityType 为 CouponTemplateValidityTypeEnum#TERM',
  `discount_type` int NULL DEFAULT NULL COMMENT '折扣类型；枚举 PromotionDiscountTypeEnum',
  `discount_percent` int NULL DEFAULT NULL COMMENT '折扣百分比；例如，80% 为 80',
  `discount_price` int NULL DEFAULT NULL COMMENT '优惠金额，单位：分；当 #discountType 为 PromotionDiscountTypeEnum#PRICE 生效',
  `discount_limit_price` int NULL DEFAULT NULL COMMENT '折扣上限，仅在 #discountType 等于 PromotionDiscountTypeEnum#PERCENT 时生效；例如，折扣上限为 20 元，当使用 8 折优惠券，订单金额为 1000 元时，最高只可折扣 20 元，而非 80 元。',
  `take_count` int NULL DEFAULT NULL COMMENT '领取优惠券的数量',
  `use_count` int NULL DEFAULT NULL COMMENT '使用优惠券的次数',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='优惠劵模板 DO；当用户领取时，会生成 CouponDO 优惠劵';

-- Table structure for promotion_discount_activity
DROP TABLE IF EXISTS `promotion_discount_activity`;
CREATE TABLE `promotion_discount_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '活动编号，主键自增',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '活动标题',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum；活动被关闭后，不允许再次开启。',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='限时折扣活动 DO；一个活动下，可以有 DiscountProductDO 商品；；一个商品，在指定时间段内，只能属于一个活动；';

-- Table structure for promotion_discount_product
DROP TABLE IF EXISTS `promotion_discount_product`;
CREATE TABLE `promotion_discount_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `activity_id` bigint NULL DEFAULT NULL COMMENT '限时折扣活动的编号；关联 DiscountActivityDO#getId()',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号；关联 ProductSpuDO 的 id 编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 ProductSkuDO 的 id 编号',
  `discount_type` int NULL DEFAULT NULL COMMENT '折扣类型；枚举 PromotionDiscountTypeEnum',
  `discount_percent` int NULL DEFAULT NULL COMMENT '折扣百分比；例如，80% 为 80',
  `discount_price` int NULL DEFAULT NULL COMMENT '优惠金额，单位：分；当 #discountType 为 PromotionDiscountTypeEnum#PRICE 生效',
  `activity_name` varchar(255) NULL DEFAULT NULL COMMENT '活动标题；冗余 DiscountActivityDO#getName()',
  `activity_status` int NULL DEFAULT NULL COMMENT '活动状态；冗余 DiscountActivityDO#getStatus()',
  `activity_start_time` datetime NULL DEFAULT NULL COMMENT '活动开始时间点；冗余 DiscountActivityDO#getStartTime()',
  `activity_end_time` datetime NULL DEFAULT NULL COMMENT '活动结束时间点；冗余 DiscountActivityDO#getEndTime()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='限时折扣商品 DO';

-- Table structure for promotion_diy_page
DROP TABLE IF EXISTS `promotion_diy_page`;
CREATE TABLE `promotion_diy_page` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '装修页面编号',
  `template_id` bigint NULL DEFAULT NULL COMMENT '装修模板编号；关联 DiyTemplateDO#getId()',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '页面名称',
  `remark` text NULL COMMENT '备注',
  `preview_pic_urls` json NULL COMMENT '预览图，多个逗号分隔',
  `property` varchar(255) NULL DEFAULT NULL COMMENT '页面属性，JSON 格式',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='装修页面 DO';

-- Table structure for promotion_diy_template
DROP TABLE IF EXISTS `promotion_diy_template`;
CREATE TABLE `promotion_diy_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '装修模板编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '模板名称',
  `used` bit(1) NULL DEFAULT NULL COMMENT '是否使用',
  `used_time` datetime NULL DEFAULT NULL COMMENT '使用时间',
  `remark` text NULL COMMENT '备注',
  `preview_pic_urls` json NULL COMMENT '预览图',
  `property` varchar(255) NULL DEFAULT NULL COMMENT 'uni-app 底部导航属性，JSON 格式',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='装修模板 DO；1. 新建一个模版，下面可以包含多个 DiyPageDO 页面，例如说首页、我的；2. 如果需要使用某个模版，则将 #used 设置为 true，表示已使用，有且仅有一个';

-- Table structure for promotion_kefu_conversation
DROP TABLE IF EXISTS `promotion_kefu_conversation`;
CREATE TABLE `promotion_kefu_conversation` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '会话所属用户；关联 MemberUserRespDTO#getId()',
  `last_message_time` datetime NULL DEFAULT NULL COMMENT '最后聊天时间',
  `last_message_content` text NULL COMMENT '最后聊天内容',
  `last_message_content_type` int NULL DEFAULT NULL COMMENT '最后发送的消息类型；枚举 KeFuMessageContentTypeEnum',
  `admin_pinned` bit(1) NULL DEFAULT NULL COMMENT '管理端置顶',
  `user_deleted` bit(1) NULL DEFAULT NULL COMMENT '用户是否可见；false - 可见，默认值；true - 不可见，用户删除时设置为 true',
  `admin_deleted` bit(1) NULL DEFAULT NULL COMMENT '管理员是否可见；false - 可见，默认值；true - 不可见，管理员删除时设置为 true',
  `admin_unread_message_count` int NULL DEFAULT NULL COMMENT '管理员未读消息数；用户发送消息时增加，管理员查看后扣减',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客服会话 DO';

-- Table structure for promotion_kefu_message
DROP TABLE IF EXISTS `promotion_kefu_message`;
CREATE TABLE `promotion_kefu_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `conversation_id` bigint NULL DEFAULT NULL COMMENT '会话编号；关联 KeFuConversationDO#getId()',
  `sender_id` bigint NULL DEFAULT NULL COMMENT '发送人编号；存储的是用户编号',
  `sender_type` int NULL DEFAULT NULL COMMENT '发送人类型；枚举，UserTypeEnum',
  `receiver_id` bigint NULL DEFAULT NULL COMMENT '接收人编号；存储的是用户编号',
  `receiver_type` int NULL DEFAULT NULL COMMENT '接收人类型；枚举，UserTypeEnum',
  `content_type` int NULL DEFAULT NULL COMMENT '消息类型；枚举 KeFuMessageContentTypeEnum',
  `content` text NULL COMMENT '消息',
  `read_status` bit(1) NULL DEFAULT NULL COMMENT '是/否已读',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客服消息 DO';

-- Table structure for promotion_point_activity
DROP TABLE IF EXISTS `promotion_point_activity`;
CREATE TABLE `promotion_point_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '积分商城活动编号',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '积分商城活动商品',
  `status` int NULL DEFAULT NULL COMMENT '活动状态；枚举 CommonStatusEnum 对应的类',
  `remark` text NULL COMMENT '备注',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `stock` int NULL DEFAULT NULL COMMENT '积分商城活动库存(剩余库存积分兑换时扣减)',
  `total_stock` int NULL DEFAULT NULL COMMENT '积分商城活动总库存',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='积分商城活动 DO';

-- Table structure for promotion_point_product
DROP TABLE IF EXISTS `promotion_point_product`;
CREATE TABLE `promotion_point_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '积分商城商品编号',
  `activity_id` bigint NULL DEFAULT NULL COMMENT '积分商城活动 id；关联 PointActivityDO#getId()',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号',
  `count` int NULL DEFAULT NULL COMMENT '可兑换次数',
  `point` int NULL DEFAULT NULL COMMENT '所需兑换积分',
  `price` int NULL DEFAULT NULL COMMENT '所需兑换金额，单位：分',
  `stock` int NULL DEFAULT NULL COMMENT '积分商城商品库存',
  `activity_status` int NULL DEFAULT NULL COMMENT '积分商城商品状态；枚举 CommonStatusEnum 对应的类',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='积分商城商品 DO';

-- Table structure for promotion_reward_activity
DROP TABLE IF EXISTS `promotion_reward_activity`;
CREATE TABLE `promotion_reward_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '活动编号，主键自增',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '活动标题',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `remark` text NULL COMMENT '备注',
  `condition_type` int NULL DEFAULT NULL COMMENT '条件类型；枚举 PromotionConditionTypeEnum',
  `product_scope` int NULL DEFAULT NULL COMMENT '商品范围；枚举 PromotionProductScopeEnum',
  `product_scope_values` json NULL COMMENT '商品 SPU 编号的数组',
  `rules` json NULL COMMENT '优惠规则的数组',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='满减送活动 DO';

-- Table structure for promotion_seckill_activity
DROP TABLE IF EXISTS `promotion_seckill_activity`;
CREATE TABLE `promotion_seckill_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '秒杀活动编号',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '秒杀活动商品',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '秒杀活动名称',
  `status` int NULL DEFAULT NULL COMMENT '活动状态；枚举 CommonStatusEnum 对应的类',
  `remark` text NULL COMMENT '备注',
  `start_time` datetime NULL DEFAULT NULL COMMENT '活动开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '活动结束时间',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `config_ids` json NULL COMMENT '秒杀时段 id',
  `total_limit_count` int NULL DEFAULT NULL COMMENT '总限购数量',
  `single_limit_count` int NULL DEFAULT NULL COMMENT '单次限够数量',
  `stock` int NULL DEFAULT NULL COMMENT '秒杀库存(剩余库存秒杀时扣减)',
  `total_stock` int NULL DEFAULT NULL COMMENT '秒杀总库存',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='秒杀活动 DO';

-- Table structure for promotion_seckill_config
DROP TABLE IF EXISTS `promotion_seckill_config`;
CREATE TABLE `promotion_seckill_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '秒杀时段名称',
  `start_time` varchar(255) NULL DEFAULT NULL COMMENT '开始时间点',
  `end_time` varchar(255) NULL DEFAULT NULL COMMENT '结束时间点',
  `slider_pic_urls` json NULL COMMENT '秒杀轮播图',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum 对应的类',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='秒杀时段 DO';

-- Table structure for promotion_seckill_product
DROP TABLE IF EXISTS `promotion_seckill_product`;
CREATE TABLE `promotion_seckill_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '秒杀参与商品编号',
  `activity_id` bigint NULL DEFAULT NULL COMMENT '秒杀活动 id；关联 SeckillActivityDO#getId()',
  `config_ids` json NULL COMMENT '秒杀时段 id；关联 SeckillConfigDO#getId()',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号',
  `seckill_price` int NULL DEFAULT NULL COMMENT '秒杀金额，单位：分',
  `stock` int NULL DEFAULT NULL COMMENT '秒杀库存',
  `activity_status` int NULL DEFAULT NULL COMMENT '秒杀商品状态；枚举 CommonStatusEnum 对应的类',
  `activity_start_time` datetime NULL DEFAULT NULL COMMENT '活动开始时间点',
  `activity_end_time` datetime NULL DEFAULT NULL COMMENT '活动结束时间点',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='秒杀参与商品 DO';

-- Table structure for trade_after_sale
DROP TABLE IF EXISTS `trade_after_sale`;
CREATE TABLE `trade_after_sale` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '售后编号，主键自增',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '售后单号；例如说，1146347329394184195',
  `status` int NULL DEFAULT NULL COMMENT '退款状态；枚举 AfterSaleStatusEnum',
  `way` int NULL DEFAULT NULL COMMENT '售后方式；枚举 AfterSaleWayEnum',
  `type` int NULL DEFAULT NULL COMMENT '售后类型；枚举 AfterSaleTypeEnum',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 MemberUserDO 的 id 编号',
  `apply_reason` varchar(255) NULL DEFAULT NULL COMMENT '申请原因；type = 退款，对应 trade_after_sale_refund_reason 类型；type = 退货退款，对应 trade_after_sale_refund_and_return_reason 类型',
  `apply_description` text NULL COMMENT '补充描述',
  `apply_pic_urls` json NULL COMMENT '补充凭证图片；数组，以逗号分隔',
  `order_id` bigint NULL DEFAULT NULL COMMENT '交易订单编号；关联 TradeOrderDO#getId()',
  `order_no` varchar(64) NULL DEFAULT NULL COMMENT '订单流水号；冗余 TradeOrderDO#getNo()',
  `order_item_id` bigint NULL DEFAULT NULL COMMENT '交易订单项编号；关联 TradeOrderItemDO#getId()',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号；关联 ProductSpuDO 的 id 字段；冗余 TradeOrderItemDO#getSpuId()',
  `spu_name` varchar(255) NULL DEFAULT NULL COMMENT '商品 SPU 名称；关联 ProductSkuDO 的 name 字段；冗余 TradeOrderItemDO#getSpuName()',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 ProductSkuDO 的编号',
  `properties` json NULL COMMENT '属性数组，JSON 格式；冗余 TradeOrderItemDO#getProperties()',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '商品图片；冗余 TradeOrderItemDO#getPicUrl()',
  `count` int NULL DEFAULT NULL COMMENT '退货商品数量',
  `audit_time` datetime NULL DEFAULT NULL COMMENT '审批时间',
  `audit_user_id` bigint NULL DEFAULT NULL COMMENT '审批人；关联 AdminUserDO 的 id 编号',
  `audit_reason` varchar(255) NULL DEFAULT NULL COMMENT '审批备注；注意，只有审批不通过才会填写',
  `refund_price` int NULL DEFAULT NULL COMMENT '退款金额，单位：分。',
  `pay_refund_id` bigint NULL DEFAULT NULL COMMENT '支付退款编号；对接 pay-module-biz 支付服务的退款订单编号，即 PayRefundDO 的 id 编号',
  `refund_time` datetime NULL DEFAULT NULL COMMENT '退款时间',
  `logistics_id` bigint NULL DEFAULT NULL COMMENT '退货物流公司编号；关联 LogisticsDO 的 id 编号',
  `logistics_no` varchar(64) NULL DEFAULT NULL COMMENT '退货物流单号',
  `delivery_time` datetime NULL DEFAULT NULL COMMENT '退货时间',
  `receive_time` datetime NULL DEFAULT NULL COMMENT '收货时间',
  `receive_reason` varchar(255) NULL DEFAULT NULL COMMENT '收货备注；注意，只有拒绝收货才会填写',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='售后订单，用于处理 TradeOrderDO 交易订单的退款退货流程';

-- Table structure for trade_after_sale_log
DROP TABLE IF EXISTS `trade_after_sale_log`;
CREATE TABLE `trade_after_sale_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 1：AdminUserDO 的 id 字段；关联 2：MemberUserDO 的 id 字段',
  `user_type` int NULL DEFAULT NULL COMMENT '用户类型；枚举 UserTypeEnum',
  `after_sale_id` bigint NULL DEFAULT NULL COMMENT '售后编号；关联 AfterSaleDO#getId()',
  `before_status` int NULL DEFAULT NULL COMMENT '操作前状态',
  `after_status` int NULL DEFAULT NULL COMMENT '操作后状态',
  `operate_type` int NULL DEFAULT NULL COMMENT '操作类型；枚举 AfterSaleOperateTypeEnum',
  `content` text NULL COMMENT '操作明细',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='交易售后日志 DO';

-- Table structure for trade_brokerage_record
DROP TABLE IF EXISTS `trade_brokerage_record`;
CREATE TABLE `trade_brokerage_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；；关联 MemberUserDO.id',
  `biz_id` varchar(255) NULL DEFAULT NULL COMMENT '业务编号',
  `biz_type` int NULL DEFAULT NULL COMMENT '业务类型；；枚举 BrokerageRecordBizTypeEnum',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '标题',
  `description` text NULL COMMENT '说明',
  `price` int NULL DEFAULT NULL COMMENT '金额',
  `total_price` int NULL DEFAULT NULL COMMENT '当前总佣金',
  `status` int NULL DEFAULT NULL COMMENT '状态；；枚举 BrokerageRecordStatusEnum',
  `frozen_days` int NULL DEFAULT NULL COMMENT '冻结时间（天）',
  `unfreeze_time` datetime NULL DEFAULT NULL COMMENT '解冻时间',
  `source_user_level` int NULL DEFAULT NULL COMMENT '来源用户等级；；被推广用户和 #userId 的推广层级关系',
  `source_user_id` bigint NULL DEFAULT NULL COMMENT '来源用户编号；；关联 MemberUserDO.id 字段，被推广用户的编号',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='佣金记录 DO';

-- Table structure for trade_brokerage_user
DROP TABLE IF EXISTS `trade_brokerage_user`;
CREATE TABLE `trade_brokerage_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户编号；；对应 MemberUserDO 的 id 字段',
  `bind_user_id` bigint NULL DEFAULT NULL COMMENT '推广员编号；；关联 MemberUserDO 的 id 字段',
  `bind_user_time` datetime NULL DEFAULT NULL COMMENT '推广员绑定时间',
  `brokerage_enabled` bit(1) NULL DEFAULT NULL COMMENT '是否有分销资格',
  `brokerage_time` datetime NULL DEFAULT NULL COMMENT '成为分销员时间',
  `brokerage_price` int NULL DEFAULT NULL COMMENT '可用佣金',
  `frozen_price` int NULL DEFAULT NULL COMMENT '冻结佣金',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='分销用户 DO';

-- Table structure for trade_brokerage_withdraw
DROP TABLE IF EXISTS `trade_brokerage_withdraw`;
CREATE TABLE `trade_brokerage_withdraw` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 MemberUserDO 的 id 字段',
  `price` int NULL DEFAULT NULL COMMENT '提现金额，单位：分',
  `fee_price` int NULL DEFAULT NULL COMMENT '提现手续费，单位：分',
  `total_price` int NULL DEFAULT NULL COMMENT '当前总佣金，单位：分',
  `type` int NULL DEFAULT NULL COMMENT '提现类型；；枚举 BrokerageWithdrawTypeEnum',
  `user_name` varchar(255) NULL DEFAULT NULL COMMENT '提现姓名；1. BrokerageWithdrawTypeEnum#BANK：银行开户人；2. BrokerageWithdrawTypeEnum#WECHAT_API：微信真名；3. BrokerageWithdrawTypeEnum#ALIPAY_API：支付宝真名',
  `user_account` varchar(255) NULL DEFAULT NULL COMMENT '提现账号；1. BrokerageWithdrawTypeEnum#BANK：银行账号；2. BrokerageWithdrawTypeEnum#WECHAT_API：微信 openid；3. BrokerageWithdrawTypeEnum#ALIPAY_API：支付宝账号',
  `qr_code_url` varchar(512) NULL DEFAULT NULL COMMENT '收款码',
  `bank_name` varchar(255) NULL DEFAULT NULL COMMENT '银行名称',
  `bank_address` varchar(255) NULL DEFAULT NULL COMMENT '开户地址',
  `status` int NULL DEFAULT NULL COMMENT '状态；；枚举 BrokerageWithdrawStatusEnum',
  `audit_reason` varchar(255) NULL DEFAULT NULL COMMENT '审核驳回原因',
  `audit_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `remark` text NULL COMMENT '备注',
  `pay_transfer_id` bigint NULL DEFAULT NULL COMMENT '转账单编号；关联 cn.iocoder.yudao.module.pay.api.transfer.dto.PayTransferRespDTO#getId()',
  `transfer_channel_code` varchar(64) NULL DEFAULT NULL COMMENT '转账渠道；枚举 cn.iocoder.yudao.module.pay.enums.PayChannelEnum',
  `transfer_time` datetime NULL DEFAULT NULL COMMENT '转账成功时间',
  `transfer_error_msg` varchar(255) NULL DEFAULT NULL COMMENT '转账错误提示',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='佣金提现 DO';

-- Table structure for trade_cart
DROP TABLE IF EXISTS `trade_cart`;
CREATE TABLE `trade_cart` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，唯一自增',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 MemberUserDO 的 id 编号',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号；关联 ProductSpuDO 的 id 编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 ProductSkuDO 的 id 编号',
  `count` int NULL DEFAULT NULL COMMENT '商品购买数量',
  `selected` bit(1) NULL DEFAULT NULL COMMENT '是否选中',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='购物车的商品信息 DO；每个商品，对应一条记录，通过 #spuId 和 #skuId 关联';

-- Table structure for trade_config
DROP TABLE IF EXISTS `trade_config`;
CREATE TABLE `trade_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `after_sale_refund_reasons` json NULL COMMENT '售后的退款理由',
  `after_sale_return_reasons` json NULL COMMENT '售后的退货理由',
  `delivery_express_free_enabled` bit(1) NULL DEFAULT NULL COMMENT '是否启用全场包邮',
  `delivery_express_free_price` int NULL DEFAULT NULL COMMENT '全场包邮的最小金额，单位：分',
  `delivery_pick_up_enabled` bit(1) NULL DEFAULT NULL COMMENT '是否开启自提',
  `brokerage_enabled` bit(1) NULL DEFAULT NULL COMMENT '是否启用分佣',
  `brokerage_enabled_condition` int NULL DEFAULT NULL COMMENT '分佣模式；；枚举 BrokerageEnabledConditionEnum 对应的类',
  `brokerage_bind_mode` int NULL DEFAULT NULL COMMENT '分销关系绑定模式；；枚举 BrokerageBindModeEnum 对应的类',
  `brokerage_poster_urls` json NULL COMMENT '分销海报图地址数组',
  `brokerage_first_percent` int NULL DEFAULT NULL COMMENT '一级返佣比例',
  `brokerage_second_percent` int NULL DEFAULT NULL COMMENT '二级返佣比例',
  `brokerage_withdraw_min_price` int NULL DEFAULT NULL COMMENT '用户提现最低金额',
  `brokerage_withdraw_fee_percent` int NULL DEFAULT NULL COMMENT '用户提现手续费百分比',
  `brokerage_frozen_days` int NULL DEFAULT NULL COMMENT '佣金冻结时间(天)',
  `brokerage_withdraw_types` json NULL COMMENT '提现方式；；枚举 BrokerageWithdrawTypeEnum 对应的类',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='交易中心配置 DO';

-- Table structure for trade_delivery_express
DROP TABLE IF EXISTS `trade_delivery_express`;
CREATE TABLE `trade_delivery_express` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，自增',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '快递公司 code',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '快递公司名称',
  `logo` varchar(512) NULL DEFAULT NULL COMMENT '快递公司 logo',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递公司 DO';

-- Table structure for trade_delivery_express_template
DROP TABLE IF EXISTS `trade_delivery_express_template`;
CREATE TABLE `trade_delivery_express_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，自增',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '模板名称',
  `charge_mode` int NULL DEFAULT NULL COMMENT '配送计费方式；枚举 DeliveryExpressChargeModeEnum',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递运费模板 DO';

-- Table structure for trade_delivery_express_template_charge
DROP TABLE IF EXISTS `trade_delivery_express_template_charge`;
CREATE TABLE `trade_delivery_express_template_charge` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，自增',
  `template_id` bigint NULL DEFAULT NULL COMMENT '配送模板编号；关联 DeliveryExpressTemplateDO#getId()',
  `area_ids` json NULL COMMENT '配送区域编号列表',
  `charge_mode` int NULL DEFAULT NULL COMMENT '配送计费方式；冗余 DeliveryExpressTemplateDO#getChargeMode()',
  `start_count` double NULL DEFAULT NULL COMMENT '首件数量(件数,重量，或体积)',
  `start_price` int NULL DEFAULT NULL COMMENT '起步价，单位：分',
  `extra_count` double NULL DEFAULT NULL COMMENT '续件数量(件, 重量，或体积)',
  `extra_price` int NULL DEFAULT NULL COMMENT '额外价，单位：分',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递运费模板计费配置 DO';

-- Table structure for trade_delivery_express_template_free
DROP TABLE IF EXISTS `trade_delivery_express_template_free`;
CREATE TABLE `trade_delivery_express_template_free` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `template_id` bigint NULL DEFAULT NULL COMMENT '配送模板编号；关联 DeliveryExpressTemplateDO#getId()',
  `area_ids` json NULL COMMENT '配送区域编号列表',
  `free_price` int NULL DEFAULT NULL COMMENT '包邮金额，单位：分；订单总金额 >= 包邮金额时，才免运费',
  `free_count` int NULL DEFAULT NULL COMMENT '包邮件数；订单总件数 >= 包邮件数时，才免运费',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递运费模板包邮配置 DO';

-- Table structure for trade_delivery_pick_up_store
DROP TABLE IF EXISTS `trade_delivery_pick_up_store`;
CREATE TABLE `trade_delivery_pick_up_store` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '门店名称',
  `introduction` varchar(255) NULL DEFAULT NULL COMMENT '门店简介',
  `phone` varchar(32) NULL DEFAULT NULL COMMENT '门店手机',
  `area_id` int NULL DEFAULT NULL COMMENT '区域编号',
  `detail_address` varchar(255) NULL DEFAULT NULL COMMENT '门店详细地址',
  `logo` varchar(512) NULL DEFAULT NULL COMMENT '门店 logo',
  `opening_time` time NULL DEFAULT NULL COMMENT '营业开始时间',
  `closing_time` time NULL DEFAULT NULL COMMENT '营业结束时间',
  `latitude` double NULL DEFAULT NULL COMMENT '纬度',
  `longitude` double NULL DEFAULT NULL COMMENT '经度',
  `verify_user_ids` json NULL COMMENT '核销员工用户编号数组；订单自提核销时，只有对应门店的店员才能核销；关联 AdminUserRespDTO#getId() 管理员编号',
  `status` int NULL DEFAULT NULL COMMENT '门店状态；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='自提门店 DO';

-- Table structure for trade_order
DROP TABLE IF EXISTS `trade_order`;
CREATE TABLE `trade_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单编号，主键自增',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '订单流水号；例如说，1146347329394184195',
  `type` int NULL DEFAULT NULL COMMENT '订单类型；枚举 TradeOrderTypeEnum',
  `terminal` int NULL DEFAULT NULL COMMENT '订单来源；枚举 TerminalEnum',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 MemberUserDO 的 id 编号',
  `user_ip` varchar(50) NULL DEFAULT NULL COMMENT '用户 IP',
  `user_remark` text NULL COMMENT '用户备注',
  `status` int NULL DEFAULT NULL COMMENT '订单状态；枚举 TradeOrderStatusEnum',
  `product_count` int NULL DEFAULT NULL COMMENT '购买的商品数量',
  `finish_time` datetime NULL DEFAULT NULL COMMENT '订单完成时间',
  `cancel_time` datetime NULL DEFAULT NULL COMMENT '订单取消时间',
  `cancel_type` int NULL DEFAULT NULL COMMENT '取消类型；枚举 TradeOrderCancelTypeEnum',
  `remark` text NULL COMMENT '商家备注',
  `comment_status` bit(1) NULL DEFAULT NULL COMMENT '是否评价；true - 已评价；false - 未评价',
  `brokerage_user_id` bigint NULL DEFAULT NULL COMMENT '推广人编号；关联 BrokerageUserDO#getId() 字段，即 MemberUserRespDTO#getId() 字段',
  `pay_order_id` bigint NULL DEFAULT NULL COMMENT '支付订单编号；对接 pay-module-biz 支付服务的支付订单编号，即 PayOrderDO 的 id 编号',
  `pay_status` bit(1) NULL DEFAULT NULL COMMENT '是否已支付；true - 已经支付过；false - 没有支付过',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '付款时间',
  `pay_channel_code` varchar(64) NULL DEFAULT NULL COMMENT '支付渠道；对应 PayChannelEnum 枚举',
  `total_price` int NULL DEFAULT NULL COMMENT '商品原价，单位：分；totalPrice = TradeOrderItemDO#getPrice() * TradeOrderItemDO#getCount() 求和；对应 taobao 的 trade.total_fee 字段',
  `discount_price` int NULL DEFAULT NULL COMMENT '优惠金额，单位：分；对应 taobao 的 order.discount_fee 字段',
  `delivery_price` int NULL DEFAULT NULL COMMENT '运费金额，单位：分',
  `adjust_price` int NULL DEFAULT NULL COMMENT '订单调价，单位：分；正数，加价；负数，减价',
  `pay_price` int NULL DEFAULT NULL COMMENT '应付金额（总），单位：分；= #totalPrice；- #couponPrice；- #pointPrice；- #discountPrice；+ #deliveryPrice；+ #adjustPrice；- #vipPrice',
  `delivery_type` int NULL DEFAULT NULL COMMENT '配送方式；枚举 DeliveryTypeEnum',
  `logistics_id` bigint NULL DEFAULT NULL COMMENT '发货物流公司编号；如果无需发货，则 logisticsId 设置为 0。原因是，不想再添加额外字段；关联 DeliveryExpressDO#getId()',
  `logistics_no` varchar(64) NULL DEFAULT NULL COMMENT '发货物流单号；如果无需发货，则 logisticsNo 设置 ""。原因是，不想再添加额外字段',
  `delivery_time` datetime NULL DEFAULT NULL COMMENT '发货时间',
  `receive_time` datetime NULL DEFAULT NULL COMMENT '收货时间',
  `receiver_name` varchar(255) NULL DEFAULT NULL COMMENT '收件人名称',
  `receiver_mobile` varchar(32) NULL DEFAULT NULL COMMENT '收件人手机',
  `receiver_area_id` int NULL DEFAULT NULL COMMENT '收件人地区编号',
  `receiver_detail_address` varchar(255) NULL DEFAULT NULL COMMENT '收件人详细地址',
  `pick_up_store_id` bigint NULL DEFAULT NULL COMMENT '自提门店编号；关联 DeliveryPickUpStoreDO#getId()',
  `pick_up_verify_code` varchar(512) NULL DEFAULT NULL COMMENT '自提核销码',
  `refund_status` int NULL DEFAULT NULL COMMENT '售后状态；枚举 TradeOrderRefundStatusEnum',
  `refund_price` int NULL DEFAULT NULL COMMENT '退款金额，单位：分；注意，退款并不会影响 #payPrice 实际支付金额；也就说，一个订单最终产生多少金额的收入 = payPrice - refundPrice',
  `coupon_id` bigint NULL DEFAULT NULL COMMENT '优惠劵编号',
  `coupon_price` int NULL DEFAULT NULL COMMENT '优惠劵减免金额，单位：分；对应 taobao 的 trade.coupon_fee 字段',
  `use_point` int NULL DEFAULT NULL COMMENT '使用的积分',
  `point_price` int NULL DEFAULT NULL COMMENT '积分抵扣的金额，单位：分；对应 taobao 的 trade.point_fee 字段',
  `give_point` int NULL DEFAULT NULL COMMENT '赠送的积分',
  `refund_point` int NULL DEFAULT NULL COMMENT '退还的使用的积分',
  `vip_price` int NULL DEFAULT NULL COMMENT 'VIP 减免金额，单位：分',
  `give_coupon_template_counts` json NULL COMMENT '赠送的优惠劵；key: 优惠劵模版编号；value：对应的优惠券数量；目的：用于订单支付后赠送优惠券',
  `give_coupon_ids` json NULL COMMENT '赠送的优惠劵编号；目的：用于后续取消或者售后订单时，需要扣减赠送',
  `seckill_activity_id` bigint NULL DEFAULT NULL COMMENT '秒杀活动编号；关联 SeckillActivityDO 的 id 字段',
  `bargain_activity_id` bigint NULL DEFAULT NULL COMMENT '砍价活动编号；关联 BargainActivityDO 的 id 字段',
  `bargain_record_id` bigint NULL DEFAULT NULL COMMENT '砍价记录编号；关联 BargainRecordDO 的 id 字段',
  `combination_activity_id` bigint NULL DEFAULT NULL COMMENT '拼团活动编号；关联 CombinationActivityDO 的 id 字段',
  `combination_head_id` bigint NULL DEFAULT NULL COMMENT '拼团团长编号；关联 CombinationRecordDO 的 headId 字段',
  `combination_record_id` bigint NULL DEFAULT NULL COMMENT '拼团记录编号；关联 CombinationRecordDO 的 id 字段',
  `point_activity_id` bigint NULL DEFAULT NULL COMMENT '积分商城活动的编号；关联 PointActivityDO 的 id 字段',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='交易订单 DO';

-- Table structure for trade_order_item
DROP TABLE IF EXISTS `trade_order_item`;
CREATE TABLE `trade_order_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 MemberUserDO 的 id 编号',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单编号；关联 TradeOrderDO#getId()',
  `cart_id` bigint NULL DEFAULT NULL COMMENT '购物车项编号；关联 CartDO#getId()',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '商品 SPU 编号；关联 ProductSkuDO 的 spuId 编号',
  `spu_name` varchar(255) NULL DEFAULT NULL COMMENT '商品 SPU 名称；冗余 ProductSkuDO 的 spuName 编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 ProductSkuDO 的 id 编号',
  `properties` json NULL COMMENT '属性数组，JSON 格式；冗余 ProductSkuDO 的 properties 字段',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '商品图片',
  `count` int NULL DEFAULT NULL COMMENT '购买数量',
  `comment_status` bit(1) NULL DEFAULT NULL COMMENT '是否评价；true - 已评价；false - 未评价',
  `price` int NULL DEFAULT NULL COMMENT '商品原价（单），单位：分；对应 ProductSkuDO 的 price 字段；对应 taobao 的 order.price 字段',
  `discount_price` int NULL DEFAULT NULL COMMENT '优惠金额（总），单位：分；对应 taobao 的 order.discount_fee 字段',
  `delivery_price` int NULL DEFAULT NULL COMMENT '运费金额（总），单位：分',
  `adjust_price` int NULL DEFAULT NULL COMMENT '订单调价（总），单位：分；正数，加价；负数，减价',
  `pay_price` int NULL DEFAULT NULL COMMENT '应付金额（总），单位：分；= #price * #count；- #couponPrice；- #pointPrice；- #discountPrice；+ #deliveryPrice；+ #adjustPrice；- #vipPrice',
  `coupon_price` int NULL DEFAULT NULL COMMENT '优惠劵减免金额，单位：分；对应 taobao 的 trade.coupon_fee 字段',
  `point_price` int NULL DEFAULT NULL COMMENT '积分抵扣的金额，单位：分；对应 taobao 的 trade.point_fee 字段',
  `use_point` int NULL DEFAULT NULL COMMENT '使用的积分；目的：用于后续取消或者售后订单时，需要归还赠送',
  `give_point` int NULL DEFAULT NULL COMMENT '赠送的积分；目的：用于后续取消或者售后订单时，需要扣减赠送',
  `vip_price` int NULL DEFAULT NULL COMMENT 'VIP 减免金额，单位：分',
  `after_sale_id` bigint NULL DEFAULT NULL COMMENT '售后单编号；关联 AfterSaleDO#getId() 字段',
  `after_sale_status` int NULL DEFAULT NULL COMMENT '售后状态；枚举 TradeOrderItemAfterSaleStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='交易订单项 DO';

-- Table structure for trade_order_log
DROP TABLE IF EXISTS `trade_order_log`;
CREATE TABLE `trade_order_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 AdminUserDO 的 id 字段、或者 MemberUserDO 的 id 字段',
  `user_type` int NULL DEFAULT NULL COMMENT '用户类型；枚举 UserTypeEnum',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单号；关联 TradeOrderDO#getId()',
  `before_status` int NULL DEFAULT NULL COMMENT '操作前状态',
  `after_status` int NULL DEFAULT NULL COMMENT '操作后状态',
  `operate_type` int NULL DEFAULT NULL COMMENT '操作类型；TradeOrderOperateTypeEnum',
  `content` text NULL COMMENT '订单日志信息',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单日志 DO';

-- Table structure for trade_statistics
DROP TABLE IF EXISTS `trade_statistics`;
CREATE TABLE `trade_statistics` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `time` datetime NULL DEFAULT NULL COMMENT '统计日期',
  `order_create_count` int NULL DEFAULT NULL COMMENT '创建订单数',
  `order_pay_count` int NULL DEFAULT NULL COMMENT '支付订单商品数',
  `order_pay_price` int NULL DEFAULT NULL COMMENT '总支付金额，单位：分',
  `after_sale_count` int NULL DEFAULT NULL COMMENT '退款订单数',
  `after_sale_refund_price` int NULL DEFAULT NULL COMMENT '总退款金额，单位：分',
  `brokerage_settlement_price` int NULL DEFAULT NULL COMMENT '佣金金额（已结算），单位：分',
  `wallet_pay_price` int NULL DEFAULT NULL COMMENT '总支付金额（余额），单位：分',
  `recharge_pay_count` int NULL DEFAULT NULL COMMENT '充值订单数；；从 PayWalletRechargeDO 计算',
  `recharge_pay_price` int NULL DEFAULT NULL COMMENT '充值金额，单位：分',
  `recharge_refund_count` int NULL DEFAULT NULL COMMENT '充值退款订单数',
  `recharge_refund_price` int NULL DEFAULT NULL COMMENT '充值退款金额，单位：分',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='交易统计 DO；；以天为维度，统计全部的数据';

-- ----------------------------
-- CRM yudao-module-crm
-- ----------------------------

-- Table structure for crm_business
DROP TABLE IF EXISTS `crm_business`;
CREATE TABLE `crm_business` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '商机名称',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 CrmCustomerDO#getId()',
  `follow_up_status` bit(1) NULL DEFAULT NULL COMMENT '跟进状态',
  `contact_last_time` datetime NULL DEFAULT NULL COMMENT '最后跟进时间',
  `contact_next_time` datetime NULL DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人的用户编号；关联 AdminUserDO 的 id 字段',
  `status_type_id` bigint NULL DEFAULT NULL COMMENT '商机状态组编号；关联 CrmBusinessStatusTypeDO#getId()',
  `status_id` bigint NULL DEFAULT NULL COMMENT '商机状态编号；关联 CrmBusinessStatusDO#getId()',
  `end_status` int NULL DEFAULT NULL COMMENT '结束状态；枚举 CrmBusinessEndStatusEnum',
  `end_remark` text NULL COMMENT '结束时的备注',
  `deal_time` datetime NULL DEFAULT NULL COMMENT '预计成交日期',
  `total_product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品总金额，单位：元；productPrice = ∑(CrmBusinessProductDO#getTotalPrice())',
  `discount_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '整单折扣，百分比',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '商机总金额，单位：元',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 商机 DO';

-- Table structure for crm_business_product
DROP TABLE IF EXISTS `crm_business_product`;
CREATE TABLE `crm_business_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `business_id` bigint NULL DEFAULT NULL COMMENT '商机编号；关联 CrmBusinessDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 CrmProductDO#getId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单价，单位：元；冗余 CrmProductDO#getPrice()',
  `business_price` decimal(24,6) NULL DEFAULT NULL COMMENT '商机价格, 单位：元',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总计价格，单位：元；totalPrice = businessPrice * count',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 商机产品关联表 DO；CrmBusinessDO : CrmBusinessProductDO = 1 : N';

-- Table structure for crm_business_status
DROP TABLE IF EXISTS `crm_business_status`;
CREATE TABLE `crm_business_status` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type_id` bigint NULL DEFAULT NULL COMMENT '状态类型编号；关联 CrmBusinessStatusTypeDO#getId()',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '状态名',
  `percent` int NULL DEFAULT NULL COMMENT '赢单率，百分比',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 商机状态 DO；注意，它是个配置表';

-- Table structure for crm_business_status_type
DROP TABLE IF EXISTS `crm_business_status_type`;
CREATE TABLE `crm_business_status_type` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '状态类型名',
  `dept_ids` json NULL COMMENT '使用的部门编号',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 商机状态组 DO；注意，它是个配置表';

-- Table structure for crm_clue
DROP TABLE IF EXISTS `crm_clue`;
CREATE TABLE `crm_clue` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '线索名称',
  `follow_up_status` bit(1) NULL DEFAULT NULL COMMENT '跟进状态',
  `contact_last_time` datetime NULL DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` text NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime NULL DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人的用户编号；关联 AdminUserDO 的 id 字段',
  `transform_status` bit(1) NULL DEFAULT NULL COMMENT '转化状态；true 表示已转换，会更新 #customerId 字段',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 CrmCustomerDO#getId()',
  `mobile` varchar(32) NULL DEFAULT NULL COMMENT '手机号',
  `telephone` varchar(32) NULL DEFAULT NULL COMMENT '电话',
  `qq` varchar(255) NULL DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(255) NULL DEFAULT NULL COMMENT 'wechat',
  `email` varchar(128) NULL DEFAULT NULL COMMENT 'email',
  `area_id` int NULL DEFAULT NULL COMMENT '所在地；关联 cn.iocoder.yudao.framework.ip.core.Area#getId() 字段',
  `detail_address` varchar(255) NULL DEFAULT NULL COMMENT '详细地址',
  `industry_id` int NULL DEFAULT NULL COMMENT '所属行业；对应字典 DictTypeConstants#CRM_CUSTOMER_INDUSTRY',
  `level` int NULL DEFAULT NULL COMMENT '客户等级；对应字典 DictTypeConstants#CRM_CUSTOMER_LEVEL',
  `source` int NULL DEFAULT NULL COMMENT '客户来源；对应字典 DictTypeConstants#CRM_CUSTOMER_SOURCE',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 线索 DO';

-- Table structure for crm_contact
DROP TABLE IF EXISTS `crm_contact`;
CREATE TABLE `crm_contact` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '联系人姓名',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 CrmCustomerDO#getId()',
  `contact_last_time` datetime NULL DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` text NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime NULL DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人用户编号；关联 AdminUserDO 的 id 字段',
  `mobile` varchar(32) NULL DEFAULT NULL COMMENT '手机号',
  `telephone` varchar(32) NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(128) NULL DEFAULT NULL COMMENT '电子邮箱',
  `qq` bigint NULL DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(255) NULL DEFAULT NULL COMMENT '微信',
  `area_id` int NULL DEFAULT NULL COMMENT '所在地；关联 cn.iocoder.yudao.framework.ip.core.Area#getId() 字段',
  `detail_address` varchar(255) NULL DEFAULT NULL COMMENT '详细地址',
  `sex` int NULL DEFAULT NULL COMMENT '性别；枚举 cn.iocoder.yudao.module.system.enums.common.SexEnum',
  `master` bit(1) NULL DEFAULT NULL COMMENT '是否关键决策人',
  `post` varchar(255) NULL DEFAULT NULL COMMENT '职位',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '直属上级；关联 CrmContactDO#id',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 联系人 DO';

-- Table structure for crm_contact_business
DROP TABLE IF EXISTS `crm_contact_business`;
CREATE TABLE `crm_contact_business` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `contact_id` bigint NULL DEFAULT NULL COMMENT '联系人编号；关联 CrmContactDO#getId() 字段',
  `business_id` bigint NULL DEFAULT NULL COMMENT '商机编号；关联 CrmBusinessDO#getId() 字段',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 联系人与商机的关联 DO';

-- Table structure for crm_contract
DROP TABLE IF EXISTS `crm_contract`;
CREATE TABLE `crm_contract` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '合同编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '合同名称',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '合同编号',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 CrmCustomerDO#getId()',
  `business_id` bigint NULL DEFAULT NULL COMMENT '商机编号，非必须；关联 CrmBusinessDO#getId()',
  `contact_last_time` datetime NULL DEFAULT NULL COMMENT '最后跟进时间',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人的用户编号；关联 AdminUserDO 的 id 字段',
  `process_instance_id` varchar(255) NULL DEFAULT NULL COMMENT '工作流编号；关联 ProcessInstance 的 id 属性',
  `audit_status` int NULL DEFAULT NULL COMMENT '审批状态；枚举 CrmAuditStatusEnum',
  `order_date` datetime NULL DEFAULT NULL COMMENT '下单日期',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `total_product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品总金额，单位：元',
  `discount_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '整单折扣',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合同总金额，单位：分',
  `sign_contact_id` bigint NULL DEFAULT NULL COMMENT '客户签约人，非必须；关联 CrmContactDO#getId()',
  `sign_user_id` bigint NULL DEFAULT NULL COMMENT '公司签约人，非必须；关联 AdminUserDO 的 id 字段',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 合同 DO';

-- Table structure for crm_contract_config
DROP TABLE IF EXISTS `crm_contract_config`;
CREATE TABLE `crm_contract_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `notify_enabled` bit(1) NULL DEFAULT NULL COMMENT '是否开启提前提醒',
  `notify_days` int NULL DEFAULT NULL COMMENT '提前提醒天数',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='crm_contract_config';

-- Table structure for crm_contract_product
DROP TABLE IF EXISTS `crm_contract_product`;
CREATE TABLE `crm_contract_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `contract_id` bigint NULL DEFAULT NULL COMMENT '合同编号；关联 CrmContractDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 CrmProductDO#getId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单价，单位：元',
  `contract_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合同价格, 单位：元',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总计价格，单位：元；totalPrice = businessPrice * count',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 合同产品关联表 DO';

-- Table structure for crm_customer
DROP TABLE IF EXISTS `crm_customer`;
CREATE TABLE `crm_customer` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '客户名称',
  `follow_up_status` bit(1) NULL DEFAULT NULL COMMENT '跟进状态',
  `contact_last_time` datetime NULL DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` text NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime NULL DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人的用户编号；关联 AdminUserDO 的 id 字段',
  `owner_time` datetime NULL DEFAULT NULL COMMENT '成为负责人的时间',
  `lock_status` bit(1) NULL DEFAULT NULL COMMENT '锁定状态',
  `deal_status` bit(1) NULL DEFAULT NULL COMMENT '成交状态',
  `mobile` varchar(32) NULL DEFAULT NULL COMMENT '手机',
  `telephone` varchar(32) NULL DEFAULT NULL COMMENT '电话',
  `qq` varchar(255) NULL DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(255) NULL DEFAULT NULL COMMENT 'wechat',
  `email` varchar(128) NULL DEFAULT NULL COMMENT 'email',
  `area_id` int NULL DEFAULT NULL COMMENT '所在地；关联 cn.iocoder.yudao.framework.ip.core.Area#getId() 字段',
  `detail_address` varchar(255) NULL DEFAULT NULL COMMENT '详细地址',
  `industry_id` int NULL DEFAULT NULL COMMENT '所属行业；对应字典 DictTypeConstants#CRM_CUSTOMER_INDUSTRY',
  `level` int NULL DEFAULT NULL COMMENT '客户等级；对应字典 DictTypeConstants#CRM_CUSTOMER_LEVEL',
  `source` int NULL DEFAULT NULL COMMENT '客户来源；对应字典 DictTypeConstants#CRM_CUSTOMER_SOURCE',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 客户 DO';

-- Table structure for crm_customer_limit_config
DROP TABLE IF EXISTS `crm_customer_limit_config`;
CREATE TABLE `crm_customer_limit_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `type` int NULL DEFAULT NULL COMMENT '规则类型；；枚举 CrmCustomerLimitConfigTypeEnum',
  `user_ids` json NULL COMMENT '规则适用人群',
  `dept_ids` json NULL COMMENT '规则适用部门',
  `max_count` int NULL DEFAULT NULL COMMENT '数量上限',
  `deal_count_enabled` bit(1) NULL DEFAULT NULL COMMENT '成交客户是否占有拥有客户数；当且仅当 #type 为 1 时，进行使用',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客户限制配置 DO';

-- Table structure for crm_customer_pool_config
DROP TABLE IF EXISTS `crm_customer_pool_config`;
CREATE TABLE `crm_customer_pool_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `enabled` bit(1) NULL DEFAULT NULL COMMENT '是否启用客户公海',
  `contact_expire_days` int NULL DEFAULT NULL COMMENT '未跟进放入公海天数',
  `deal_expire_days` int NULL DEFAULT NULL COMMENT '未成交放入公海天数',
  `notify_enabled` bit(1) NULL DEFAULT NULL COMMENT '是否开启提前提醒',
  `notify_days` int NULL DEFAULT NULL COMMENT '提前提醒天数',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客户公海配置 DO';

-- Table structure for crm_follow_up_record
DROP TABLE IF EXISTS `crm_follow_up_record`;
CREATE TABLE `crm_follow_up_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `biz_type` int NULL DEFAULT NULL COMMENT '数据类型；枚举 CrmBizTypeEnum',
  `biz_id` bigint NULL DEFAULT NULL COMMENT '数据编号；关联 CrmBizTypeEnum 对应模块 DO 的 id 字段',
  `type` int NULL DEFAULT NULL COMMENT '跟进类型；关联 DictTypeConstants#CRM_FOLLOW_UP_TYPE 字典',
  `content` text NULL COMMENT '跟进内容',
  `next_time` datetime NULL DEFAULT NULL COMMENT '下次联系时间',
  `pic_urls` json NULL COMMENT '图片',
  `file_urls` json NULL COMMENT '附件',
  `business_ids` json NULL COMMENT '关联的商机编号数组；关联 CrmBusinessDO#getId()',
  `contact_ids` json NULL COMMENT '关联的联系人编号数组；关联 CrmContactDO#getId()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='跟进记录 DO；用于记录客户、联系人的每一次跟进';

-- Table structure for crm_owner_record
DROP TABLE IF EXISTS `crm_owner_record`;
CREATE TABLE `crm_owner_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `biz_type` int NULL DEFAULT NULL COMMENT 'CRM 业务类型；枚举 CrmBizTypeEnum',
  `biz_id` bigint NULL DEFAULT NULL COMMENT 'CRM 业务编号',
  `pre_owner_user_id` bigint NULL DEFAULT NULL COMMENT '变更前负责人',
  `post_owner_user_id` bigint NULL DEFAULT NULL COMMENT '变更后负责人',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 负责人变更记录 DO';

-- Table structure for crm_performance_config
DROP TABLE IF EXISTS `crm_performance_config`;
CREATE TABLE `crm_performance_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `biz_type` int NULL DEFAULT NULL COMMENT '目标类型；枚举 CrmPerformanceConfigBizTypeEnum',
  `object_id` bigint NULL DEFAULT NULL COMMENT '目标对象编号',
  `object_type` int NULL DEFAULT NULL COMMENT '目标对象类型；枚举 CrmPerformanceConfigObjectTypeEnum',
  `year` int NULL DEFAULT NULL COMMENT '年份',
  `year_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '年度目标金额',
  `january_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '一月目标金额',
  `february_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '二月目标金额',
  `march_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '三月目标金额',
  `april_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '四月目标金额',
  `may_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '五月目标金额',
  `june_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '六月目标金额',
  `july_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '七月目标金额',
  `august_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '八月目标金额',
  `september_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '九月目标金额',
  `october_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '十月目标金额',
  `november_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '十一月目标金额',
  `december_target_price` decimal(24,6) NULL DEFAULT NULL COMMENT '十二月目标金额',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 业绩目标 DO';

-- Table structure for crm_permission
DROP TABLE IF EXISTS `crm_permission`;
CREATE TABLE `crm_permission` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `biz_type` int NULL DEFAULT NULL COMMENT '数据类型；枚举 CrmBizTypeEnum',
  `biz_id` bigint NULL DEFAULT NULL COMMENT '数据编号；关联 CrmBizTypeEnum 对应模块 DO 的 id 字段',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 AdminUser 的 id 字段',
  `level` int NULL DEFAULT NULL COMMENT '权限级别；关联 CrmPermissionLevelEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 数据权限 DO';

-- Table structure for crm_product
DROP TABLE IF EXISTS `crm_product`;
CREATE TABLE `crm_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '产品名称',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '产品编码',
  `unit` int NULL DEFAULT NULL COMMENT '单位；字典 DictTypeConstants#CRM_PRODUCT_UNIT',
  `price` decimal(24,6) NULL DEFAULT NULL COMMENT '价格，单位：元',
  `status` int NULL DEFAULT NULL COMMENT '状态；关联 CrmProductStatusEnum',
  `category_id` bigint NULL DEFAULT NULL COMMENT '产品分类 ID；关联 CrmProductCategoryDO#getId() 字段',
  `description` text NULL COMMENT '产品描述',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人的用户编号；关联 AdminUserDO 的 id 字段',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 产品 DO';

-- Table structure for crm_product_category
DROP TABLE IF EXISTS `crm_product_category`;
CREATE TABLE `crm_product_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '分类名称',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父级编号；关联 CrmProductCategoryDO#getId()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='产品分类 DO';

-- Table structure for crm_receivable
DROP TABLE IF EXISTS `crm_receivable`;
CREATE TABLE `crm_receivable` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '回款编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '回款计划编号；关联 CrmReceivablePlanDO#getId()，非必须',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 CrmCustomerDO#getId()',
  `contract_id` bigint NULL DEFAULT NULL COMMENT '合同编号；关联 CrmContractDO#getId()',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人编号，关联 AdminUserRespDTO#getId()',
  `return_time` datetime NULL DEFAULT NULL COMMENT '回款日期',
  `return_type` int NULL DEFAULT NULL COMMENT '回款方式；枚举 CrmReceivableReturnTypeEnum',
  `price` decimal(24,6) NULL DEFAULT NULL COMMENT '计划回款金额，单位：元',
  `remark` text NULL COMMENT '备注',
  `process_instance_id` varchar(255) NULL DEFAULT NULL COMMENT '工作流编号；关联 ProcessInstance 的 id 属性',
  `audit_status` int NULL DEFAULT NULL COMMENT '审批状态；枚举 CrmAuditStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='回款 DO';

-- Table structure for crm_receivable_plan
DROP TABLE IF EXISTS `crm_receivable_plan`;
CREATE TABLE `crm_receivable_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `period` int NULL DEFAULT NULL COMMENT '期数',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 CrmCustomerDO#getId()',
  `contract_id` bigint NULL DEFAULT NULL COMMENT '合同编号；关联 CrmContractDO#getId()',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '负责人编号；关联 AdminUserDO 的 id 字段',
  `return_time` datetime NULL DEFAULT NULL COMMENT '计划回款日期',
  `return_type` int NULL DEFAULT NULL COMMENT '计划回款类型；枚举 CrmReceivableReturnTypeEnum',
  `price` decimal(24,6) NULL DEFAULT NULL COMMENT '计划回款金额，单位：元',
  `receivable_id` bigint NULL DEFAULT NULL COMMENT '回款编号，关联 CrmReceivableDO#getId()',
  `remind_days` int NULL DEFAULT NULL COMMENT '提前几天提醒',
  `remind_time` datetime NULL DEFAULT NULL COMMENT '提醒日期',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 回款计划 DO';

-- ----------------------------
-- ERP yudao-module-erp
-- ----------------------------

-- Table structure for erp_account
DROP TABLE IF EXISTS `erp_account`;
CREATE TABLE `erp_account` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '结算账户编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '账户名称',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '账户编码',
  `remark` text NULL COMMENT '备注',
  `status` int NULL DEFAULT NULL COMMENT '开启状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `default_status` bit(1) NULL DEFAULT NULL COMMENT '是否默认',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 结算账户 DO';

-- Table structure for erp_customer
DROP TABLE IF EXISTS `erp_customer`;
CREATE TABLE `erp_customer` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '客户编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '客户名称',
  `contact` varchar(255) NULL DEFAULT NULL COMMENT '联系人',
  `mobile` varchar(32) NULL DEFAULT NULL COMMENT '手机号码',
  `telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(128) NULL DEFAULT NULL COMMENT '电子邮箱',
  `fax` varchar(255) NULL DEFAULT NULL COMMENT '传真',
  `remark` text NULL COMMENT '备注',
  `status` int NULL DEFAULT NULL COMMENT '开启状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `tax_no` varchar(64) NULL DEFAULT NULL COMMENT '纳税人识别号',
  `tax_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '税率',
  `bank_name` varchar(255) NULL DEFAULT NULL COMMENT '开户行',
  `bank_account` varchar(255) NULL DEFAULT NULL COMMENT '开户账号',
  `bank_address` varchar(255) NULL DEFAULT NULL COMMENT '开户地址',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 客户 DO';

-- Table structure for erp_finance_payment
DROP TABLE IF EXISTS `erp_finance_payment`;
CREATE TABLE `erp_finance_payment` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '付款单号',
  `status` int NULL DEFAULT NULL COMMENT '付款状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `payment_time` datetime NULL DEFAULT NULL COMMENT '付款时间',
  `finance_user_id` bigint NULL DEFAULT NULL COMMENT '财务人员编号；关联 AdminUserDO 的 id 字段',
  `supplier_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 ErpSupplierDO#getId()',
  `account_id` bigint NULL DEFAULT NULL COMMENT '付款账户编号；关联 ErpAccountDO#getId()',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计价格，单位：元',
  `discount_price` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠金额，单位：元',
  `payment_price` decimal(24,6) NULL DEFAULT NULL COMMENT '实付金额，单位：分；paymentPrice = totalPrice - discountPrice',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 付款单 DO';

-- Table structure for erp_finance_payment_item
DROP TABLE IF EXISTS `erp_finance_payment_item`;
CREATE TABLE `erp_finance_payment_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库项编号',
  `payment_id` bigint NULL DEFAULT NULL COMMENT '付款单编号；关联 ErpFinancePaymentDO#getId()',
  `biz_type` int NULL DEFAULT NULL COMMENT '业务类型；枚举 cn.iocoder.yudao.module.erp.enums.common.ErpBizTypeEnum 的采购入库、退货',
  `biz_id` bigint NULL DEFAULT NULL COMMENT '业务编号；例如说：ErpPurchaseInDO#getId()',
  `biz_no` varchar(64) NULL DEFAULT NULL COMMENT '业务单号；例如说：ErpPurchaseInDO#getNo()',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '应付金额，单位：分',
  `paid_price` decimal(24,6) NULL DEFAULT NULL COMMENT '已付金额，单位：分',
  `payment_price` decimal(24,6) NULL DEFAULT NULL COMMENT '本次付款，单位：分',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 付款项 DO';

-- Table structure for erp_finance_receipt
DROP TABLE IF EXISTS `erp_finance_receipt`;
CREATE TABLE `erp_finance_receipt` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '收款单号',
  `status` int NULL DEFAULT NULL COMMENT '收款状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `receipt_time` datetime NULL DEFAULT NULL COMMENT '收款时间',
  `finance_user_id` bigint NULL DEFAULT NULL COMMENT '财务人员编号；关联 AdminUserDO 的 id 字段',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 ErpCustomerDO#getId()',
  `account_id` bigint NULL DEFAULT NULL COMMENT '收款账户编号；关联 ErpAccountDO#getId()',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计价格，单位：元',
  `discount_price` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠金额，单位：元',
  `receipt_price` decimal(24,6) NULL DEFAULT NULL COMMENT '实付金额，单位：分；receiptPrice = totalPrice - discountPrice',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 收款单 DO';

-- Table structure for erp_finance_receipt_item
DROP TABLE IF EXISTS `erp_finance_receipt_item`;
CREATE TABLE `erp_finance_receipt_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库项编号',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '收款单编号；关联 ErpFinanceReceiptDO#getId()',
  `biz_type` int NULL DEFAULT NULL COMMENT '业务类型；枚举 cn.iocoder.yudao.module.erp.enums.common.ErpBizTypeEnum 的销售出库、退货',
  `biz_id` bigint NULL DEFAULT NULL COMMENT '业务编号；例如说：ErpSaleOutDO#getId()',
  `biz_no` varchar(64) NULL DEFAULT NULL COMMENT '业务单号；例如说：ErpSaleOutDO#getNo()',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '应收金额，单位：分',
  `receipted_price` decimal(24,6) NULL DEFAULT NULL COMMENT '已收金额，单位：分',
  `receipt_price` decimal(24,6) NULL DEFAULT NULL COMMENT '本次收款，单位：分',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 收款项 DO';

-- Table structure for erp_product
DROP TABLE IF EXISTS `erp_product`;
CREATE TABLE `erp_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '产品编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '产品名称',
  `bar_code` varchar(64) NULL DEFAULT NULL COMMENT '产品条码',
  `category_id` bigint NULL DEFAULT NULL COMMENT '产品分类编号；关联 ErpProductCategoryDO#getId()',
  `unit_id` bigint NULL DEFAULT NULL COMMENT '单位编号；关联 ErpProductUnitDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '产品状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `standard` varchar(255) NULL DEFAULT NULL COMMENT '产品规格',
  `remark` text NULL COMMENT '产品备注',
  `expiry_day` int NULL DEFAULT NULL COMMENT '保质期天数',
  `weight` decimal(24,6) NULL DEFAULT NULL COMMENT '基础重量（kg）',
  `purchase_price` decimal(24,6) NULL DEFAULT NULL COMMENT '采购价格，单位：元',
  `sale_price` decimal(24,6) NULL DEFAULT NULL COMMENT '销售价格，单位：元',
  `min_price` decimal(24,6) NULL DEFAULT NULL COMMENT '最低价格，单位：元',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 产品 DO';

-- Table structure for erp_product_category
DROP TABLE IF EXISTS `erp_product_category`;
CREATE TABLE `erp_product_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父分类编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '分类名称',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '分类编码',
  `sort` int NULL DEFAULT NULL COMMENT '分类排序',
  `status` int NULL DEFAULT NULL COMMENT '开启状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 产品分类 DO';

-- Table structure for erp_product_unit
DROP TABLE IF EXISTS `erp_product_unit`;
CREATE TABLE `erp_product_unit` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '单位编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '单位名字',
  `status` int NULL DEFAULT NULL COMMENT '单位状态',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 产品单位 DO';

-- Table structure for erp_purchase_in
DROP TABLE IF EXISTS `erp_purchase_in`;
CREATE TABLE `erp_purchase_in` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '采购入库单号',
  `status` int NULL DEFAULT NULL COMMENT '入库状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `supplier_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 ErpSupplierDO#getId()',
  `account_id` bigint NULL DEFAULT NULL COMMENT '结算账户编号；关联 ErpAccountDO#getId()',
  `in_time` datetime NULL DEFAULT NULL COMMENT '入库时间',
  `order_id` bigint NULL DEFAULT NULL COMMENT '采购订单编号；关联 ErpPurchaseOrderDO#getId()',
  `order_no` varchar(64) NULL DEFAULT NULL COMMENT '采购订单号；冗余 ErpPurchaseOrderDO#getNo()',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '最终合计价格，单位：元；totalPrice = totalProductPrice + totalTaxPrice - discountPrice + otherPrice',
  `payment_price` decimal(24,6) NULL DEFAULT NULL COMMENT '已支付金额，单位：元；目的：和 cn.iocoder.yudao.module.erp.dal.dataobject.finance.ErpFinancePaymentDO 结合，记录已支付金额',
  `total_product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠金额，单位：元；discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `other_price` decimal(24,6) NULL DEFAULT NULL COMMENT '其它金额，单位：元',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件地址',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 采购入库 DO';

-- Table structure for erp_purchase_in_items
DROP TABLE IF EXISTS `erp_purchase_in_items`;
CREATE TABLE `erp_purchase_in_items` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `in_id` bigint NULL DEFAULT NULL COMMENT '采购入库编号；关联 ErpPurchaseInDO##getId()',
  `order_item_id` bigint NULL DEFAULT NULL COMMENT '采购订单项编号；关联 ErpPurchaseOrderItemDO#getId()；目的：方便更新关联的采购订单项的入库数量',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位单位；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总价，单位：元；totalPrice = productPrice * count',
  `tax_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '税额，单位：元；taxPrice = totalPrice * taxPercent',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 采购入库项 DO';

-- Table structure for erp_purchase_order
DROP TABLE IF EXISTS `erp_purchase_order`;
CREATE TABLE `erp_purchase_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '采购订单号',
  `status` int NULL DEFAULT NULL COMMENT '采购状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `supplier_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 ErpSupplierDO#getId()',
  `account_id` bigint NULL DEFAULT NULL COMMENT '结算账户编号；关联 ErpAccountDO#getId()',
  `order_time` datetime NULL DEFAULT NULL COMMENT '下单时间',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '最终合计价格，单位：元；totalPrice = totalProductPrice + totalTaxPrice - discountPrice',
  `total_product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠金额，单位：元；discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `deposit_price` decimal(24,6) NULL DEFAULT NULL COMMENT '定金金额，单位：元',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件地址',
  `remark` text NULL COMMENT '备注',
  `in_count` decimal(24,6) NULL DEFAULT NULL COMMENT '采购入库数量',
  `return_count` decimal(24,6) NULL DEFAULT NULL COMMENT '采购退货数量',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 采购订单 DO';

-- Table structure for erp_purchase_order_items
DROP TABLE IF EXISTS `erp_purchase_order_items`;
CREATE TABLE `erp_purchase_order_items` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `order_id` bigint NULL DEFAULT NULL COMMENT '采购订单编号；关联 ErpPurchaseOrderDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位单位；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总价，单位：元；totalPrice = productPrice * count',
  `tax_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '税额，单位：元；taxPrice = totalPrice * taxPercent',
  `remark` text NULL COMMENT '备注',
  `in_count` decimal(24,6) NULL DEFAULT NULL COMMENT '采购入库数量',
  `return_count` decimal(24,6) NULL DEFAULT NULL COMMENT '采购退货数量',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 采购订单项 DO';

-- Table structure for erp_purchase_return
DROP TABLE IF EXISTS `erp_purchase_return`;
CREATE TABLE `erp_purchase_return` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '采购退货单号',
  `status` int NULL DEFAULT NULL COMMENT '退货状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `supplier_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 ErpSupplierDO#getId()',
  `account_id` bigint NULL DEFAULT NULL COMMENT '结算账户编号；关联 ErpAccountDO#getId()',
  `return_time` datetime NULL DEFAULT NULL COMMENT '退货时间',
  `order_id` bigint NULL DEFAULT NULL COMMENT '采购订单编号；关联 ErpPurchaseOrderDO#getId()',
  `order_no` varchar(64) NULL DEFAULT NULL COMMENT '采购订单号；冗余 ErpPurchaseOrderDO#getNo()',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '最终合计价格，单位：元；totalPrice = totalProductPrice + totalTaxPrice - discountPrice + otherPrice',
  `refund_price` decimal(24,6) NULL DEFAULT NULL COMMENT '已退款金额，单位：元；目的：和 cn.iocoder.yudao.module.erp.dal.dataobject.finance.ErpFinancePaymentDO 结合，记录已支付金额',
  `total_product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠金额，单位：元；discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `other_price` decimal(24,6) NULL DEFAULT NULL COMMENT '其它金额，单位：元',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件地址',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 采购退货 DO';

-- Table structure for erp_purchase_return_items
DROP TABLE IF EXISTS `erp_purchase_return_items`;
CREATE TABLE `erp_purchase_return_items` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `return_id` bigint NULL DEFAULT NULL COMMENT '采购退货编号；关联 ErpPurchaseReturnDO##getId()',
  `order_item_id` bigint NULL DEFAULT NULL COMMENT '采购订单项编号；关联 ErpPurchaseOrderItemDO#getId()；目的：方便更新关联的采购订单项的退货数量',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位单位；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总价，单位：元；totalPrice = productPrice * count',
  `tax_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '税额，单位：元；taxPrice = totalPrice * taxPercent',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 采购退货项 DO';

-- Table structure for erp_sale_order
DROP TABLE IF EXISTS `erp_sale_order`;
CREATE TABLE `erp_sale_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '销售订单号',
  `status` int NULL DEFAULT NULL COMMENT '销售状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 ErpCustomerDO#getId()',
  `account_id` bigint NULL DEFAULT NULL COMMENT '结算账户编号；关联 ErpAccountDO#getId()',
  `sale_user_id` bigint NULL DEFAULT NULL COMMENT '销售员编号；关联 AdminUserDO 的 id 字段',
  `order_time` datetime NULL DEFAULT NULL COMMENT '下单时间',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '最终合计价格，单位：元；totalPrice = totalProductPrice + totalTaxPrice - discountPrice',
  `total_product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠金额，单位：元；discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `deposit_price` decimal(24,6) NULL DEFAULT NULL COMMENT '定金金额，单位：元',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件地址',
  `remark` text NULL COMMENT '备注',
  `out_count` decimal(24,6) NULL DEFAULT NULL COMMENT '销售出库数量',
  `return_count` decimal(24,6) NULL DEFAULT NULL COMMENT '销售退货数量',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 销售订单 DO';

-- Table structure for erp_sale_order_items
DROP TABLE IF EXISTS `erp_sale_order_items`;
CREATE TABLE `erp_sale_order_items` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `order_id` bigint NULL DEFAULT NULL COMMENT '销售订单编号；关联 ErpSaleOrderDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位单位；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总价，单位：元；totalPrice = productPrice * count',
  `tax_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '税额，单位：元；taxPrice = totalPrice * taxPercent',
  `remark` text NULL COMMENT '备注',
  `out_count` decimal(24,6) NULL DEFAULT NULL COMMENT '销售出库数量',
  `return_count` decimal(24,6) NULL DEFAULT NULL COMMENT '销售退货数量',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 销售订单项 DO';

-- Table structure for erp_sale_out
DROP TABLE IF EXISTS `erp_sale_out`;
CREATE TABLE `erp_sale_out` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '销售出库单号',
  `status` int NULL DEFAULT NULL COMMENT '出库状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 ErpCustomerDO#getId()',
  `account_id` bigint NULL DEFAULT NULL COMMENT '结算账户编号；关联 ErpAccountDO#getId()',
  `sale_user_id` bigint NULL DEFAULT NULL COMMENT '销售员编号；关联 AdminUserDO 的 id 字段',
  `out_time` datetime NULL DEFAULT NULL COMMENT '出库时间',
  `order_id` bigint NULL DEFAULT NULL COMMENT '销售订单编号；关联 ErpSaleOrderDO#getId()',
  `order_no` varchar(64) NULL DEFAULT NULL COMMENT '销售订单号；冗余 ErpSaleOrderDO#getNo()',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '最终合计价格，单位：元；totalPrice = totalProductPrice + totalTaxPrice - discountPrice + otherPrice',
  `receipt_price` decimal(24,6) NULL DEFAULT NULL COMMENT '已收款金额，单位：元；目的：和 cn.iocoder.yudao.module.erp.dal.dataobject.finance.ErpFinanceReceiptDO 结合，记录已收款金额',
  `total_product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠金额，单位：元；discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `other_price` decimal(24,6) NULL DEFAULT NULL COMMENT '其它金额，单位：元',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件地址',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 销售出库 DO';

-- Table structure for erp_sale_out_items
DROP TABLE IF EXISTS `erp_sale_out_items`;
CREATE TABLE `erp_sale_out_items` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `out_id` bigint NULL DEFAULT NULL COMMENT '销售出库编号；关联 ErpStockOutDO##getId()',
  `order_item_id` bigint NULL DEFAULT NULL COMMENT '销售订单项编号；关联 ErpSaleOrderItemDO#getId()；目的：方便更新关联的销售订单项的出库数量',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位单位；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总价，单位：元；totalPrice = productPrice * count',
  `tax_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '税额，单位：元；taxPrice = totalPrice * taxPercent',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 销售出库项 DO';

-- Table structure for erp_sale_return
DROP TABLE IF EXISTS `erp_sale_return`;
CREATE TABLE `erp_sale_return` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '销售退货单号',
  `status` int NULL DEFAULT NULL COMMENT '退货状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 ErpCustomerDO#getId()',
  `account_id` bigint NULL DEFAULT NULL COMMENT '结算账户编号；关联 ErpAccountDO#getId()',
  `sale_user_id` bigint NULL DEFAULT NULL COMMENT '销售员编号；关联 AdminUserDO 的 id 字段',
  `return_time` datetime NULL DEFAULT NULL COMMENT '退货时间',
  `order_id` bigint NULL DEFAULT NULL COMMENT '销售订单编号；关联 ErpSaleOrderDO#getId()',
  `order_no` varchar(64) NULL DEFAULT NULL COMMENT '销售订单号；冗余 ErpSaleOrderDO#getNo()',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '最终合计价格，单位：元；totalPrice = totalProductPrice + totalTaxPrice - discountPrice + otherPrice',
  `refund_price` decimal(24,6) NULL DEFAULT NULL COMMENT '已退款金额，单位：元；目的：和 cn.iocoder.yudao.module.erp.dal.dataobject.finance.ErpFinanceReceiptDO 结合，记录已退款金额',
  `total_product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24,6) NULL DEFAULT NULL COMMENT '优惠金额，单位：元；discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `other_price` decimal(24,6) NULL DEFAULT NULL COMMENT '其它金额，单位：元',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件地址',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 销售退货 DO';

-- Table structure for erp_sale_return_items
DROP TABLE IF EXISTS `erp_sale_return_items`;
CREATE TABLE `erp_sale_return_items` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `return_id` bigint NULL DEFAULT NULL COMMENT '销售退货编号；关联 ErpSaleReturnDO##getId()',
  `order_item_id` bigint NULL DEFAULT NULL COMMENT '销售订单项编号；关联 ErpSaleOrderItemDO#getId()；目的：方便更新关联的销售订单项的退货数量',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位单位；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总价，单位：元；totalPrice = productPrice * count',
  `tax_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24,6) NULL DEFAULT NULL COMMENT '税额，单位：元；taxPrice = totalPrice * taxPercent',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 销售退货项 DO';

-- Table structure for erp_stock
DROP TABLE IF EXISTS `erp_stock`;
CREATE TABLE `erp_stock` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '库存数量',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 产品库存 DO';

-- Table structure for erp_stock_check
DROP TABLE IF EXISTS `erp_stock_check`;
CREATE TABLE `erp_stock_check` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '盘点编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '盘点单号',
  `check_time` datetime NULL DEFAULT NULL COMMENT '盘点时间',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计金额，单位：元',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `remark` text NULL COMMENT '备注',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件 URL',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 库存盘点单 DO';

-- Table structure for erp_stock_check_item
DROP TABLE IF EXISTS `erp_stock_check_item`;
CREATE TABLE `erp_stock_check_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '盘点项编号',
  `check_id` bigint NULL DEFAULT NULL COMMENT '盘点编号；关联 ErpStockCheckDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位编号；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单价',
  `stock_count` decimal(24,6) NULL DEFAULT NULL COMMENT '账面数量（当前库存）',
  `actual_count` decimal(24,6) NULL DEFAULT NULL COMMENT '实际数量（实际库存）',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '盈亏数量；count = stockCount - actualCount',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计金额，单位：元',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 库存盘点单项 DO';

-- Table structure for erp_stock_in
DROP TABLE IF EXISTS `erp_stock_in`;
CREATE TABLE `erp_stock_in` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '入库单号',
  `supplier_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 ErpSupplierDO#getId()',
  `in_time` datetime NULL DEFAULT NULL COMMENT '入库时间',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计金额，单位：元',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `remark` text NULL COMMENT '备注',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件 URL',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 其它入库单 DO';

-- Table structure for erp_stock_in_item
DROP TABLE IF EXISTS `erp_stock_in_item`;
CREATE TABLE `erp_stock_in_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库项编号',
  `in_id` bigint NULL DEFAULT NULL COMMENT '入库编号；关联 ErpStockInDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位编号；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单价',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '产品数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计金额，单位：元',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 其它入库单项 DO';

-- Table structure for erp_stock_move
DROP TABLE IF EXISTS `erp_stock_move`;
CREATE TABLE `erp_stock_move` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '调拨编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '调拨单号',
  `move_time` datetime NULL DEFAULT NULL COMMENT '调拨时间',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计金额，单位：元',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `remark` text NULL COMMENT '备注',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件 URL',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 库存调拨单 DO';

-- Table structure for erp_stock_move_item
DROP TABLE IF EXISTS `erp_stock_move_item`;
CREATE TABLE `erp_stock_move_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '调拨项编号',
  `move_id` bigint NULL DEFAULT NULL COMMENT '调拨编号；关联 ErpStockMoveDO#getId()',
  `from_warehouse_id` bigint NULL DEFAULT NULL COMMENT '调出仓库编号；关联 ErpWarehouseDO#getId()',
  `to_warehouse_id` bigint NULL DEFAULT NULL COMMENT '调入仓库编号；关联 ErpWarehouseDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位编号；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单价',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '产品数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计金额，单位：元',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 库存调拨单项 DO';

-- Table structure for erp_stock_out
DROP TABLE IF EXISTS `erp_stock_out`;
CREATE TABLE `erp_stock_out` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '出库编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '出库单号',
  `customer_id` bigint NULL DEFAULT NULL COMMENT '客户编号',
  `out_time` datetime NULL DEFAULT NULL COMMENT '出库时间',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计金额，单位：元',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.module.erp.enums.ErpAuditStatus',
  `remark` text NULL COMMENT '备注',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '附件 URL',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 其它出库单 DO';

-- Table structure for erp_stock_out_item
DROP TABLE IF EXISTS `erp_stock_out_item`;
CREATE TABLE `erp_stock_out_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '出库项编号',
  `out_id` bigint NULL DEFAULT NULL COMMENT '出库编号；关联 ErpStockOutDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `product_unit_id` bigint NULL DEFAULT NULL COMMENT '产品单位编号；冗余 ErpProductDO#getUnitId()',
  `product_price` decimal(24,6) NULL DEFAULT NULL COMMENT '产品单价',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '产品数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '合计金额，单位：元',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 其它出库单项 DO';

-- Table structure for erp_stock_record
DROP TABLE IF EXISTS `erp_stock_record`;
CREATE TABLE `erp_stock_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 ErpProductDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 ErpWarehouseDO#getId()',
  `count` decimal(24,6) NULL DEFAULT NULL COMMENT '出入库数量；正数，表示入库；负数，表示出库',
  `total_count` decimal(24,6) NULL DEFAULT NULL COMMENT '总库存量；出入库之后，目前的库存量',
  `biz_type` int NULL DEFAULT NULL COMMENT '业务类型；枚举 ErpStockRecordBizTypeEnum',
  `biz_id` bigint NULL DEFAULT NULL COMMENT '业务编号；例如说：ErpStockInDO#getId()',
  `biz_item_id` bigint NULL DEFAULT NULL COMMENT '业务项编号；例如说：ErpStockInItemDO#getId()',
  `biz_no` varchar(64) NULL DEFAULT NULL COMMENT '业务单号；例如说：ErpStockInDO#getNo()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 产品库存明细 DO';

-- Table structure for erp_supplier
DROP TABLE IF EXISTS `erp_supplier`;
CREATE TABLE `erp_supplier` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '供应商编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '供应商名称',
  `contact` varchar(255) NULL DEFAULT NULL COMMENT '联系人',
  `mobile` varchar(32) NULL DEFAULT NULL COMMENT '手机号码',
  `telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(128) NULL DEFAULT NULL COMMENT '电子邮箱',
  `fax` varchar(255) NULL DEFAULT NULL COMMENT '传真',
  `remark` text NULL COMMENT '备注',
  `status` int NULL DEFAULT NULL COMMENT '开启状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `tax_no` varchar(64) NULL DEFAULT NULL COMMENT '纳税人识别号',
  `tax_percent` decimal(24,6) NULL DEFAULT NULL COMMENT '税率',
  `bank_name` varchar(255) NULL DEFAULT NULL COMMENT '开户行',
  `bank_account` varchar(255) NULL DEFAULT NULL COMMENT '开户账号',
  `bank_address` varchar(255) NULL DEFAULT NULL COMMENT '开户地址',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 供应商 DO';

-- Table structure for erp_warehouse
DROP TABLE IF EXISTS `erp_warehouse`;
CREATE TABLE `erp_warehouse` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '仓库编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '仓库名称',
  `address` varchar(255) NULL DEFAULT NULL COMMENT '仓库地址',
  `sort` bigint NULL DEFAULT NULL COMMENT '排序',
  `remark` text NULL COMMENT '备注',
  `principal` varchar(255) NULL DEFAULT NULL COMMENT '负责人',
  `warehouse_price` decimal(24,6) NULL DEFAULT NULL COMMENT '仓储费，单位：元',
  `truckage_price` decimal(24,6) NULL DEFAULT NULL COMMENT '搬运费，单位：元',
  `status` int NULL DEFAULT NULL COMMENT '开启状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `default_status` bit(1) NULL DEFAULT NULL COMMENT '是否默认',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ERP 仓库 DO';

-- ----------------------------
-- IoT yudao-module-iot
-- ----------------------------

-- Table structure for iot_alert_config
DROP TABLE IF EXISTS `iot_alert_config`;
CREATE TABLE `iot_alert_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '配置编号',
  `name` text NULL COMMENT '配置名称',
  `description` text NULL COMMENT '配置描述',
  `level` int NULL DEFAULT NULL COMMENT '配置状态；字典 DictTypeConstants#ALERT_LEVEL',
  `status` int NULL DEFAULT NULL COMMENT '配置状态；枚举 CommonStatusEnum',
  `scene_rule_ids` json NULL COMMENT '关联的场景联动规则编号数组；关联 IotSceneRuleDO#getId()',
  `receive_user_ids` json NULL COMMENT '接收的用户编号数组；关联 AdminUserRespDTO#getId()',
  `receive_types` json NULL COMMENT '接收的类型数组；枚举 IotAlertReceiveTypeEnum',
  `sms_template_code` text NULL COMMENT '短信模板编号；关联 SmsTemplateDO 的 code 属性',
  `mail_template_code` text NULL COMMENT '邮件模板编号；关联 MailTemplateDO 的 code 属性',
  `notify_template_code` text NULL COMMENT '站内信模板编号；关联 NotifyTemplateDO 的 code 属性',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 告警配置 DO';

-- Table structure for iot_alert_record
DROP TABLE IF EXISTS `iot_alert_record`;
CREATE TABLE `iot_alert_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录编号',
  `config_id` bigint NULL DEFAULT NULL COMMENT '告警名称；冗余 IotAlertConfigDO#getId()',
  `config_name` text NULL COMMENT '告警名称；冗余 IotAlertConfigDO#getName()',
  `config_level` int NULL DEFAULT NULL COMMENT '告警级别；冗余 IotAlertConfigDO#getLevel()；字典 cn.iocoder.yudao.module.iot.enums.DictTypeConstants#ALERT_LEVEL',
  `scene_rule_id` bigint NULL DEFAULT NULL COMMENT '场景规则编号；关联 IotSceneRuleDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 IotProductDO#getId()',
  `device_id` bigint NULL DEFAULT NULL COMMENT '设备编号；关联 IotDeviceDO#getId()',
  `device_message` json NULL COMMENT '触发的设备消息',
  `process_status` bit(1) NULL DEFAULT NULL COMMENT '是否处理',
  `process_remark` text NULL COMMENT '处理结果（备注）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 告警记录 DO';

-- Table structure for iot_data_rule
DROP TABLE IF EXISTS `iot_data_rule`;
CREATE TABLE `iot_data_rule` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '数据流转规格编号',
  `name` text NULL COMMENT '数据流转规格名称',
  `description` text NULL COMMENT '数据流转规格描述',
  `status` int NULL DEFAULT NULL COMMENT '数据流转规格状态；枚举 CommonStatusEnum',
  `source_configs` json NULL COMMENT '数据源配置数组',
  `sink_ids` json NULL COMMENT '数据目的编号数组；关联 IotDataSinkDO#getId()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 数据流转规则 DO；监听 SourceConfig 数据源，转发到 IotDataSinkDO 数据目的';

-- Table structure for iot_data_sink
DROP TABLE IF EXISTS `iot_data_sink`;
CREATE TABLE `iot_data_sink` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '数据流转目的编号',
  `name` text NULL COMMENT '数据流转目的名称',
  `description` text NULL COMMENT '数据流转目的描述',
  `status` int NULL DEFAULT NULL COMMENT '数据流转目的状态；枚举 CommonStatusEnum',
  `type` int NULL DEFAULT NULL COMMENT '数据流转目的类型；枚举 IotDataSinkTypeEnum',
  `config` json NULL COMMENT '数据流转目的配置',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 数据流转目的 DO';

-- Table structure for iot_device
DROP TABLE IF EXISTS `iot_device`;
CREATE TABLE `iot_device` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '设备 ID，主键，自增',
  `device_name` varchar(255) NULL DEFAULT NULL COMMENT '设备名称，在产品内唯一，用于标识设备',
  `nickname` varchar(255) NULL DEFAULT NULL COMMENT '设备备注名称',
  `serial_number` varchar(255) NULL DEFAULT NULL COMMENT '设备序列号',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '设备图片',
  `group_ids` json NULL COMMENT '设备分组编号集合；关联 IotDeviceGroupDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；；关联 IotProductDO#getId()',
  `product_key` varchar(128) NULL DEFAULT NULL COMMENT '产品标识；；冗余 IotProductDO#getProductKey()',
  `device_type` int NULL DEFAULT NULL COMMENT '设备类型；；冗余 IotProductDO#getDeviceType()',
  `gateway_id` bigint NULL DEFAULT NULL COMMENT '网关设备编号；；子设备需要关联的网关设备 ID；；关联 IotDeviceDO#getId()',
  `state` int NULL DEFAULT NULL COMMENT '设备状态；；枚举 IotDeviceStateEnum',
  `online_time` datetime NULL DEFAULT NULL COMMENT '最后上线时间',
  `offline_time` datetime NULL DEFAULT NULL COMMENT '最后离线时间',
  `active_time` datetime NULL DEFAULT NULL COMMENT '设备激活时间',
  `firmware_id` bigint NULL DEFAULT NULL COMMENT '固件编号；关联 IotOtaFirmwareDO#getId()',
  `device_secret` varchar(128) NULL DEFAULT NULL COMMENT '设备密钥，用于设备认证',
  `latitude` decimal(24,6) NULL DEFAULT NULL COMMENT '设备位置的纬度',
  `longitude` decimal(24,6) NULL DEFAULT NULL COMMENT '设备位置的经度',
  `config` text NULL COMMENT '设备配置；JSON 格式，可下发给 device 进行自定义配置',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 设备 DO';

-- Table structure for iot_device_group
DROP TABLE IF EXISTS `iot_device_group`;
CREATE TABLE `iot_device_group` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分组 ID',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '分组名字',
  `status` int NULL DEFAULT NULL COMMENT '分组状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `description` text NULL COMMENT '分组描述',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 设备分组 DO';

-- Table structure for iot_device_modbus_config
DROP TABLE IF EXISTS `iot_device_modbus_config`;
CREATE TABLE `iot_device_modbus_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 IotProductDO#getId()',
  `device_id` bigint NULL DEFAULT NULL COMMENT '设备编号；关联 IotDeviceDO#getId()',
  `ip` varchar(50) NULL DEFAULT NULL COMMENT 'Modbus 服务器 IP 地址',
  `port` int NULL DEFAULT NULL COMMENT 'Modbus 服务器端口',
  `slave_id` int NULL DEFAULT NULL COMMENT '从站地址',
  `timeout` int NULL DEFAULT NULL COMMENT '连接超时时间，单位：毫秒',
  `retry_interval` int NULL DEFAULT NULL COMMENT '重试间隔，单位：毫秒',
  `mode` int NULL DEFAULT NULL COMMENT '模式',
  `frame_format` int NULL DEFAULT NULL COMMENT '数据帧格式',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 设备 Modbus 连接配置 DO';

-- Table structure for iot_device_modbus_point
DROP TABLE IF EXISTS `iot_device_modbus_point`;
CREATE TABLE `iot_device_modbus_point` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `device_id` bigint NULL DEFAULT NULL COMMENT '设备编号；关联 IotDeviceDO#getId()',
  `thing_model_id` bigint NULL DEFAULT NULL COMMENT '物模型属性编号；关联 IotThingModelDO#getId()',
  `identifier` varchar(255) NULL DEFAULT NULL COMMENT '属性标识符；冗余 IotThingModelDO#getIdentifier()',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '属性名称；冗余 IotThingModelDO#getName()',
  `function_code` int NULL DEFAULT NULL COMMENT 'Modbus 功能码；取值范围：FC01-04（读线圈、读离散输入、读保持寄存器、读输入寄存器）',
  `register_address` int NULL DEFAULT NULL COMMENT '寄存器起始地址',
  `register_count` int NULL DEFAULT NULL COMMENT '寄存器数量',
  `byte_order` varchar(255) NULL DEFAULT NULL COMMENT '字节序；枚举 IotModbusByteOrderEnum',
  `raw_data_type` text NULL COMMENT '原始数据类型；枚举 IotModbusRawDataTypeEnum',
  `scale` decimal(24,6) NULL DEFAULT NULL COMMENT '缩放因子',
  `poll_interval` int NULL DEFAULT NULL COMMENT '轮询间隔（毫秒）',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 设备 Modbus 点位配置 DO';

-- Table structure for iot_ota_firmware
DROP TABLE IF EXISTS `iot_ota_firmware`;
CREATE TABLE `iot_ota_firmware` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '固件编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '固件名称',
  `description` text NULL COMMENT '固件描述',
  `version` varchar(255) NULL DEFAULT NULL COMMENT '版本号',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 cn.iocoder.yudao.module.iot.dal.dataobject.product.IotProductDO#getId()',
  `file_url` varchar(512) NULL DEFAULT NULL COMMENT '固件文件 URL',
  `file_size` bigint NULL DEFAULT NULL COMMENT '固件文件大小',
  `file_digest_algorithm` varchar(255) NULL DEFAULT NULL COMMENT '固件文件签名算法；枚举 DigestAlgorithm，目前只使用 MD5',
  `file_digest_value` varchar(255) NULL DEFAULT NULL COMMENT '固件文件签名结果',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT OTA 固件 DO';

-- Table structure for iot_ota_task
DROP TABLE IF EXISTS `iot_ota_task`;
CREATE TABLE `iot_ota_task` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '任务名称',
  `description` text NULL COMMENT '任务描述',
  `firmware_id` bigint NULL DEFAULT NULL COMMENT '固件编号；；关联 IotOtaFirmwareDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '任务状态；；关联 IotOtaTaskStatusEnum',
  `device_scope` int NULL DEFAULT NULL COMMENT '设备升级范围；；关联 IotOtaTaskDeviceScopeEnum',
  `device_total_count` int NULL DEFAULT NULL COMMENT '设备总数数量',
  `device_success_count` int NULL DEFAULT NULL COMMENT '设备成功数量',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT OTA 升级任务 DO';

-- Table structure for iot_ota_task_record
DROP TABLE IF EXISTS `iot_ota_task_record`;
CREATE TABLE `iot_ota_task_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '升级记录编号',
  `firmware_id` bigint NULL DEFAULT NULL COMMENT '固件编号；关联 IotOtaFirmwareDO#getId()',
  `task_id` bigint NULL DEFAULT NULL COMMENT '任务编号；关联 IotOtaTaskDO#getId()',
  `device_id` bigint NULL DEFAULT NULL COMMENT '设备编号；关联 IotDeviceDO#getId()',
  `from_firmware_id` bigint NULL DEFAULT NULL COMMENT '来源的固件编号；关联 IotDeviceDO#getFirmwareId()',
  `status` int NULL DEFAULT NULL COMMENT '升级状态；关联 IotOtaTaskRecordStatusEnum',
  `progress` int NULL DEFAULT NULL COMMENT '升级进度，百分比',
  `description` text NULL COMMENT '升级进度描述；注意，只记录设备最后一次的升级进度描述；如果想看历史记录，可以查看 IotDeviceMessageDO 设备日志',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT OTA 升级任务记录 DO';

-- Table structure for iot_product
DROP TABLE IF EXISTS `iot_product`;
CREATE TABLE `iot_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '产品 ID',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '产品名称',
  `product_key` varchar(128) NULL DEFAULT NULL COMMENT '产品标识',
  `product_secret` varchar(128) NULL DEFAULT NULL COMMENT '产品密钥，用于一型一密动态注册',
  `register_enabled` bit(1) NULL DEFAULT NULL COMMENT '是否开启动态注册',
  `category_id` bigint NULL DEFAULT NULL COMMENT '产品分类编号；；关联 IotProductCategoryDO#getId()',
  `icon` varchar(512) NULL DEFAULT NULL COMMENT '产品图标',
  `pic_url` varchar(512) NULL DEFAULT NULL COMMENT '产品图片',
  `description` text NULL COMMENT '产品描述',
  `status` int NULL DEFAULT NULL COMMENT '产品状态；；枚举 cn.iocoder.yudao.module.iot.enums.product.IotProductStatusEnum',
  `device_type` int NULL DEFAULT NULL COMMENT '设备类型；；枚举 cn.iocoder.yudao.module.iot.enums.product.IotProductDeviceTypeEnum',
  `net_type` int NULL DEFAULT NULL COMMENT '联网方式；；枚举 cn.iocoder.yudao.module.iot.enums.product.IotNetTypeEnum',
  `protocol_type` varchar(255) NULL DEFAULT NULL COMMENT '协议类型；；枚举 cn.iocoder.yudao.module.iot.core.enums.IotProtocolTypeEnum',
  `serialize_type` varchar(255) NULL DEFAULT NULL COMMENT '序列化类型；；枚举 cn.iocoder.yudao.module.iot.core.enums.IotSerializeTypeEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 产品 DO';

-- Table structure for iot_product_category
DROP TABLE IF EXISTS `iot_product_category`;
CREATE TABLE `iot_product_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类 ID',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '分类名字',
  `sort` int NULL DEFAULT NULL COMMENT '分类排序',
  `status` int NULL DEFAULT NULL COMMENT '分类状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `description` text NULL COMMENT '分类描述',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 产品分类 DO';

-- Table structure for iot_scene_rule
DROP TABLE IF EXISTS `iot_scene_rule`;
CREATE TABLE `iot_scene_rule` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '场景联动编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '场景联动名称',
  `description` text NULL COMMENT '场景联动描述',
  `status` int NULL DEFAULT NULL COMMENT '场景联动状态；枚举 CommonStatusEnum',
  `last_trigger_time` datetime NULL DEFAULT NULL COMMENT '最后触发时间',
  `triggers` json NULL COMMENT '场景定义配置',
  `actions` json NULL COMMENT '场景动作配置',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 场景联动规则 DO';

-- Table structure for iot_thing_model
DROP TABLE IF EXISTS `iot_thing_model`;
CREATE TABLE `iot_thing_model` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '物模型功能编号',
  `identifier` varchar(255) NULL DEFAULT NULL COMMENT '功能标识',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '功能名称',
  `description` text NULL COMMENT '功能描述',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品标识；；关联 IotProductDO#getId()',
  `product_key` varchar(128) NULL DEFAULT NULL COMMENT '产品标识；；关联 IotProductDO#getProductKey()',
  `type` int NULL DEFAULT NULL COMMENT '功能类型；；枚举 IotThingModelTypeEnum',
  `property` json NULL COMMENT '属性',
  `event` json NULL COMMENT '事件',
  `service` json NULL COMMENT '服务',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 产品物模型功能 DO；；每个 IotProductDO 和 IotThingModelDO 是“一对多”的关系，它的每个属性、事件、服务都对应一条记录';

-- ----------------------------
-- MES yudao-module-mes
-- ----------------------------

-- Table structure for mes_cal_holiday
DROP TABLE IF EXISTS `mes_cal_holiday`;
CREATE TABLE `mes_cal_holiday` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `day` datetime NULL DEFAULT NULL COMMENT '日期',
  `type` int NULL DEFAULT NULL COMMENT '日期类型；字典 cn.iocoder.yudao.module.mes.enums.DictTypeConstants#MES_CAL_HOLIDAY_TYPE',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 假期设置 DO';

-- Table structure for mes_cal_plan
DROP TABLE IF EXISTS `mes_cal_plan`;
CREATE TABLE `mes_cal_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '计划编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '计划名称',
  `calendar_type` int NULL DEFAULT NULL COMMENT '班组类型',
  `start_date` datetime NULL DEFAULT NULL COMMENT '开始日期',
  `end_date` datetime NULL DEFAULT NULL COMMENT '结束日期',
  `shift_type` int NULL DEFAULT NULL COMMENT '轮班方式；字典 DictTypeConstants#MES_CAL_SHIFT_TYPE；枚举 MesCalShiftTypeEnum',
  `shift_method` int NULL DEFAULT NULL COMMENT '倒班方式；字典 DictTypeConstants#MES_CAL_SHIFT_METHOD；枚举 MesCalShiftMethodEnum',
  `shift_count` int NULL DEFAULT NULL COMMENT '倒班天数',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_CAL_PLAN_STATUS；枚举 MesCalPlanStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 排班计划 DO';

-- Table structure for mes_cal_plan_shift
DROP TABLE IF EXISTS `mes_cal_plan_shift`;
CREATE TABLE `mes_cal_plan_shift` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '班次编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '排班计划编号；关联 MesCalPlanDO#getId()',
  `sort` int NULL DEFAULT NULL COMMENT '显示顺序',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '班次名称',
  `start_time` varchar(255) NULL DEFAULT NULL COMMENT '开始时间（HH:mm 格式）',
  `end_time` varchar(255) NULL DEFAULT NULL COMMENT '结束时间（HH:mm 格式）',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 计划班次 DO';

-- Table structure for mes_cal_plan_team
DROP TABLE IF EXISTS `mes_cal_plan_team`;
CREATE TABLE `mes_cal_plan_team` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '排班计划编号；关联 MesCalPlanDO#getId()',
  `team_id` bigint NULL DEFAULT NULL COMMENT '班组编号；关联 MesCalTeamDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 计划班组关联 DO';

-- Table structure for mes_cal_team
DROP TABLE IF EXISTS `mes_cal_team`;
CREATE TABLE `mes_cal_team` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '班组编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '班组编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '班组名称',
  `calendar_type` int NULL DEFAULT NULL COMMENT '班组类型',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 班组 DO';

-- Table structure for mes_cal_team_member
DROP TABLE IF EXISTS `mes_cal_team_member`;
CREATE TABLE `mes_cal_team_member` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '班组成员编号',
  `team_id` bigint NULL DEFAULT NULL COMMENT '班组编号；关联 MesCalTeamDO#getId()',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 system_users 表',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 班组成员 DO';

-- Table structure for mes_cal_team_shift
DROP TABLE IF EXISTS `mes_cal_team_shift`;
CREATE TABLE `mes_cal_team_shift` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '排班计划编号；关联 MesCalPlanDO#getId()',
  `team_id` bigint NULL DEFAULT NULL COMMENT '班组编号；关联 MesCalTeamDO#getId()',
  `shift_id` bigint NULL DEFAULT NULL COMMENT '班次编号；关联 MesCalPlanShiftDO#getId()',
  `day` datetime NULL DEFAULT NULL COMMENT '日期',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 班组排班 DO';

-- Table structure for mes_dv_check_plan
DROP TABLE IF EXISTS `mes_dv_check_plan`;
CREATE TABLE `mes_dv_check_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '方案编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '方案名称',
  `type` int NULL DEFAULT NULL COMMENT '方案类型；字典 DictTypeConstants#MES_DV_SUBJECT_TYPE',
  `start_date` datetime NULL DEFAULT NULL COMMENT '开始日期',
  `end_date` datetime NULL DEFAULT NULL COMMENT '结束日期',
  `cycle_type` int NULL DEFAULT NULL COMMENT '周期类型；字典 DictTypeConstants#MES_DV_CYCLE_TYPE',
  `cycle_count` int NULL DEFAULT NULL COMMENT '周期数量',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_DV_CHECK_PLAN_STATUS；枚举 MesDvCheckPlanStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 点检保养方案 DO';

-- Table structure for mes_dv_check_plan_machinery
DROP TABLE IF EXISTS `mes_dv_check_plan_machinery`;
CREATE TABLE `mes_dv_check_plan_machinery` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '方案编号；关联 MesDvCheckPlanDO#getId()',
  `machinery_id` bigint NULL DEFAULT NULL COMMENT '设备编号；关联 MesDvMachineryDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 点检保养方案设备 DO';

-- Table structure for mes_dv_check_plan_subject
DROP TABLE IF EXISTS `mes_dv_check_plan_subject`;
CREATE TABLE `mes_dv_check_plan_subject` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '方案编号；关联 MesDvCheckPlanDO#getId()',
  `subject_id` bigint NULL DEFAULT NULL COMMENT '项目编号；关联 MesDvSubjectDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 点检保养方案项目 DO';

-- Table structure for mes_dv_check_record
DROP TABLE IF EXISTS `mes_dv_check_record`;
CREATE TABLE `mes_dv_check_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '点检计划编号；关联 MesDvCheckPlanDO#getId()',
  `machinery_id` bigint NULL DEFAULT NULL COMMENT '设备编号；关联 MesDvMachineryDO#getId()',
  `check_time` datetime NULL DEFAULT NULL COMMENT '点检时间',
  `user_id` bigint NULL DEFAULT NULL COMMENT '点检人编号；关联 AdminUserDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_DV_CHECK_RECORD_STATUS；枚举 MesDvCheckRecordStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 设备点检记录 DO';

-- Table structure for mes_dv_check_record_line
DROP TABLE IF EXISTS `mes_dv_check_record_line`;
CREATE TABLE `mes_dv_check_record_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `record_id` bigint NULL DEFAULT NULL COMMENT '点检记录编号；关联 MesDvCheckRecordDO#getId()',
  `subject_id` bigint NULL DEFAULT NULL COMMENT '点检项目编号；关联 MesDvSubjectDO#getId()',
  `check_status` int NULL DEFAULT NULL COMMENT '点检结果；字典 DictTypeConstants#MES_DV_CHECK_RESULT；枚举 MesDvCheckResultEnum',
  `check_result` varchar(255) NULL DEFAULT NULL COMMENT '异常描述；仅 #checkStatus 为异常时使用',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 设备点检记录明细 DO';

-- Table structure for mes_dv_machinery
DROP TABLE IF EXISTS `mes_dv_machinery`;
CREATE TABLE `mes_dv_machinery` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '设备编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '设备名称',
  `brand` varchar(255) NULL DEFAULT NULL COMMENT '品牌',
  `specification` varchar(255) NULL DEFAULT NULL COMMENT '规格型号',
  `machinery_type_id` bigint NULL DEFAULT NULL COMMENT '设备类型编号；关联 MesDvMachineryTypeDO#getId()',
  `workshop_id` bigint NULL DEFAULT NULL COMMENT '所属车间编号；关联 cn.iocoder.yudao.module.mes.dal.dataobject.md.workstation.MesMdWorkshopDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '设备状态；字典 DictTypeConstants#MES_DV_MACHINERY_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.dv.MesDvMachineryStatusEnum',
  `last_mainten_time` datetime NULL DEFAULT NULL COMMENT '最近保养时间',
  `last_check_time` datetime NULL DEFAULT NULL COMMENT '最近点检时间',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 设备台账 DO';

-- Table structure for mes_dv_machinery_type
DROP TABLE IF EXISTS `mes_dv_machinery_type`;
CREATE TABLE `mes_dv_machinery_type` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '类型编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '类型名称',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父类型编号；关联 MesDvMachineryTypeDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `sort` int NULL DEFAULT NULL COMMENT '显示排序',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 设备类型 DO';

-- Table structure for mes_dv_mainten_record
DROP TABLE IF EXISTS `mes_dv_mainten_record`;
CREATE TABLE `mes_dv_mainten_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '计划编号；关联 MesDvCheckPlanDO#getId()',
  `machinery_id` bigint NULL DEFAULT NULL COMMENT '设备编号；关联 MesDvMachineryDO#getId()',
  `mainten_time` datetime NULL DEFAULT NULL COMMENT '保养时间',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 AdminUserDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_MAINTEN_RECORD_STATUS；枚举 MesDvMaintenRecordStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 设备保养记录 DO';

-- Table structure for mes_dv_mainten_record_line
DROP TABLE IF EXISTS `mes_dv_mainten_record_line`;
CREATE TABLE `mes_dv_mainten_record_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `record_id` bigint NULL DEFAULT NULL COMMENT '保养记录编号；关联 MesDvMaintenRecordDO#getId()',
  `subject_id` bigint NULL DEFAULT NULL COMMENT '项目编号；关联 MesDvSubjectDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '保养结果；字典 DictTypeConstants#MES_MAINTEN_STATUS；枚举 MesDvMaintenStatusEnum',
  `result` varchar(255) NULL DEFAULT NULL COMMENT '异常描述',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 设备保养记录明细 DO';

-- Table structure for mes_dv_repair
DROP TABLE IF EXISTS `mes_dv_repair`;
CREATE TABLE `mes_dv_repair` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '维修工单编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '维修工单名称',
  `machinery_id` bigint NULL DEFAULT NULL COMMENT '设备编号；关联 MesDvMachineryDO#getId()',
  `require_date` datetime NULL DEFAULT NULL COMMENT '报修日期',
  `finish_date` datetime NULL DEFAULT NULL COMMENT '维修完成日期',
  `confirm_date` datetime NULL DEFAULT NULL COMMENT '验收日期',
  `result` int NULL DEFAULT NULL COMMENT '维修结果；字典 DictTypeConstants#MES_DV_REPAIR_RESULT；枚举 MesDvRepairResultEnum',
  `accepted_user_id` bigint NULL DEFAULT NULL COMMENT '维修人用户编号；关联 AdminUserDO#getId()',
  `confirm_user_id` bigint NULL DEFAULT NULL COMMENT '验收人用户编号；关联 AdminUserDO#getId()',
  `source_doc_type` int NULL DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint NULL DEFAULT NULL COMMENT '来源单据编号',
  `source_doc_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编码',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_DV_REPAIR_STATUS；枚举 MesDvRepairStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 维修工单 DO';

-- Table structure for mes_dv_repair_line
DROP TABLE IF EXISTS `mes_dv_repair_line`;
CREATE TABLE `mes_dv_repair_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `repair_id` bigint NULL DEFAULT NULL COMMENT '维修工单编号；关联 MesDvRepairDO#getId()',
  `subject_id` bigint NULL DEFAULT NULL COMMENT '点检保养项目编号；关联 MesDvSubjectDO#getId()',
  `malfunction` varchar(255) NULL DEFAULT NULL COMMENT '故障描述',
  `malfunction_url` varchar(512) NULL DEFAULT NULL COMMENT '故障图片 URL',
  `description` text NULL COMMENT '维修描述',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 维修工单行 DO';

-- Table structure for mes_dv_subject
DROP TABLE IF EXISTS `mes_dv_subject`;
CREATE TABLE `mes_dv_subject` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '项目编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '项目名称',
  `type` int NULL DEFAULT NULL COMMENT '项目类型；字典类型 mes_dv_subject_type',
  `content` text NULL COMMENT '项目内容',
  `standard` varchar(255) NULL DEFAULT NULL COMMENT '标准',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 点检保养项目 DO';

-- Table structure for mes_md_auto_code_part
DROP TABLE IF EXISTS `mes_md_auto_code_part`;
CREATE TABLE `mes_md_auto_code_part` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分段 ID',
  `rule_id` bigint NULL DEFAULT NULL COMMENT '规则 ID；关联 MesMdAutoCodeRuleDO#getId()',
  `sort` int NULL DEFAULT NULL COMMENT '分段序号',
  `type` int NULL DEFAULT NULL COMMENT '分段类型；字典 DictTypeConstants#MES_MD_AUTO_CODE_PART_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.md.autocode.MesMdAutoCodePartTypeEnum',
  `length` int NULL DEFAULT NULL COMMENT '分段长度',
  `date_format` varchar(255) NULL DEFAULT NULL COMMENT '日期格式；例如：yyyyMMdd、yyyyMM、HHmmss',
  `fix_character` varchar(255) NULL DEFAULT NULL COMMENT '固定字符',
  `serial_start_no` int NULL DEFAULT NULL COMMENT '流水号起始值',
  `serial_step` int NULL DEFAULT NULL COMMENT '流水号步长',
  `cycle_flag` bit(1) NULL DEFAULT NULL COMMENT '流水号是否循环',
  `cycle_method` int NULL DEFAULT NULL COMMENT '循环方式；字典 DictTypeConstants#MES_MD_AUTO_CODE_CYCLE_METHOD；枚举 cn.iocoder.yudao.module.mes.enums.md.autocode.MesMdAutoCodeCycleMethodEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 编码规则组成 DO';

-- Table structure for mes_md_auto_code_record
DROP TABLE IF EXISTS `mes_md_auto_code_record`;
CREATE TABLE `mes_md_auto_code_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录 ID',
  `rule_id` bigint NULL DEFAULT NULL COMMENT '规则 ID；关联 MesMdAutoCodeRuleDO#getId()',
  `result` varchar(255) NULL DEFAULT NULL COMMENT '生成的编码',
  `serial_no` bigint NULL DEFAULT NULL COMMENT '生成的流水号；当规则组成中包含流水号分段（MesMdAutoCodePartTypeEnum#SERIAL_NUMBER）时记录，方便追溯和调试',
  `input_char` varchar(255) NULL DEFAULT NULL COMMENT '传入的参数',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 编码生成记录 DO';

-- Table structure for mes_md_auto_code_rule
DROP TABLE IF EXISTS `mes_md_auto_code_rule`;
CREATE TABLE `mes_md_auto_code_rule` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '规则 ID',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '规则编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '规则名称',
  `description` text NULL COMMENT '描述',
  `max_length` int NULL DEFAULT NULL COMMENT '最大长度',
  `padded` bit(1) NULL DEFAULT NULL COMMENT '是否补齐',
  `padded_char` varchar(255) NULL DEFAULT NULL COMMENT '补齐字符',
  `padded_method` int NULL DEFAULT NULL COMMENT '补齐方式；字典 DictTypeConstants#MES_MD_AUTO_CODE_PADDED_METHOD；枚举 cn.iocoder.yudao.module.mes.enums.md.autocode.MesMdAutoCodePaddedMethodEnum',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 编码规则 DO';

-- Table structure for mes_md_client
DROP TABLE IF EXISTS `mes_md_client`;
CREATE TABLE `mes_md_client` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '客户编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '客户编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '客户名称',
  `nickname` varchar(255) NULL DEFAULT NULL COMMENT '客户简称',
  `english_name` varchar(255) NULL DEFAULT NULL COMMENT '客户英文名称',
  `description` text NULL COMMENT '客户简介',
  `logo` varchar(512) NULL DEFAULT NULL COMMENT '客户LOGO地址',
  `type` int NULL DEFAULT NULL COMMENT '客户类型；字典 cn.iocoder.yudao.module.mes.enums.DictTypeConstants#MES_CLIENT_TYPE',
  `address` varchar(255) NULL DEFAULT NULL COMMENT '客户地址',
  `website` varchar(255) NULL DEFAULT NULL COMMENT '客户官网地址',
  `email` varchar(128) NULL DEFAULT NULL COMMENT '客户邮箱地址',
  `telephone` varchar(32) NULL DEFAULT NULL COMMENT '客户电话',
  `contact1_name` varchar(255) NULL DEFAULT NULL COMMENT '联系人1',
  `contact1_telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系人1-电话',
  `contact1_email` varchar(128) NULL DEFAULT NULL COMMENT '联系人1-邮箱',
  `contact2_name` varchar(255) NULL DEFAULT NULL COMMENT '联系人2',
  `contact2_telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系人2-电话',
  `contact2_email` varchar(128) NULL DEFAULT NULL COMMENT '联系人2-邮箱',
  `credit_code` varchar(64) NULL DEFAULT NULL COMMENT '统一社会信用代码',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 客户 DO';

-- Table structure for mes_md_item
DROP TABLE IF EXISTS `mes_md_item`;
CREATE TABLE `mes_md_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '物料编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '物料编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '物料名称',
  `specification` varchar(255) NULL DEFAULT NULL COMMENT '规格型号',
  `unit_measure_id` bigint NULL DEFAULT NULL COMMENT '计量单位编号；关联 MesMdUnitMeasureDO#getId()',
  `item_type_id` bigint NULL DEFAULT NULL COMMENT '物料分类编号；关联 MesMdItemTypeDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `safe_stock_flag` bit(1) NULL DEFAULT NULL COMMENT '是否启用安全库存',
  `min_stock` decimal(24,6) NULL DEFAULT NULL COMMENT '最低库存量',
  `max_stock` decimal(24,6) NULL DEFAULT NULL COMMENT '最高库存量',
  `high_value` bit(1) NULL DEFAULT NULL COMMENT '是否高值物料',
  `batch_flag` bit(1) NULL DEFAULT NULL COMMENT '是否启用批次管理',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 物料产品 DO';

-- Table structure for mes_md_item_batch_config
DROP TABLE IF EXISTS `mes_md_item_batch_config`;
CREATE TABLE `mes_md_item_batch_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `produce_date_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-生产日期',
  `expire_date_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-有效期',
  `receipt_date_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-入库日期',
  `vendor_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-供应商',
  `client_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-客户',
  `sales_order_code_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-销售订单编号',
  `purchase_order_code_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-采购订单编号',
  `work_order_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-生产工单',
  `task_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-生产任务',
  `workstation_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-工作站',
  `tool_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-工具',
  `mold_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-模具',
  `lot_number_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-生产批号',
  `quality_status_flag` bit(1) NULL DEFAULT NULL COMMENT '批次属性-质量状态',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 物料批次属性配置 DO';

-- Table structure for mes_md_item_type
DROP TABLE IF EXISTS `mes_md_item_type`;
CREATE TABLE `mes_md_item_type` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '分类编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '分类名称',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父分类编号',
  `item_or_product` varchar(255) NULL DEFAULT NULL COMMENT '物料/产品标识；字典 DictTypeConstants#MES_MD_ITEM_OR_PRODUCT；枚举 cn.iocoder.yudao.module.mes.enums.md.MesMdItemTypeEnum',
  `sort` int NULL DEFAULT NULL COMMENT '显示排序',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 物料产品分类 DO';

-- Table structure for mes_md_product_bom
DROP TABLE IF EXISTS `mes_md_product_bom`;
CREATE TABLE `mes_md_product_bom` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'BOM编号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料产品编号；关联 MesMdItemDO#getId()',
  `bom_item_id` bigint NULL DEFAULT NULL COMMENT 'BOM物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '物料使用比例',
  `status` int NULL DEFAULT NULL COMMENT '是否启用；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 产品 BOM DO';

-- Table structure for mes_md_product_sip
DROP TABLE IF EXISTS `mes_md_product_sip`;
CREATE TABLE `mes_md_product_sip` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料产品编号；关联 MesMdItemDO#getId()',
  `sort` int NULL DEFAULT NULL COMMENT '排列顺序',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '标题',
  `description` text NULL COMMENT '详细描述',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '图片地址',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 产品SIP DO';

-- Table structure for mes_md_product_sop
DROP TABLE IF EXISTS `mes_md_product_sop`;
CREATE TABLE `mes_md_product_sop` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料产品编号；关联 MesMdItemDO#getId()',
  `sort` int NULL DEFAULT NULL COMMENT '排列顺序',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '标题',
  `description` text NULL COMMENT '详细描述',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '图片地址',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 产品SOP DO';

-- Table structure for mes_md_unit_measure
DROP TABLE IF EXISTS `mes_md_unit_measure`;
CREATE TABLE `mes_md_unit_measure` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '单位编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '单位编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '单位名称',
  `primary_flag` bit(1) NULL DEFAULT NULL COMMENT '是否主单位',
  `primary_id` bigint NULL DEFAULT NULL COMMENT '主单位编号；关联 MesMdUnitMeasureDO#getId()',
  `change_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '与主单位换算比例',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 计量单位 DO';

-- Table structure for mes_md_vendor
DROP TABLE IF EXISTS `mes_md_vendor`;
CREATE TABLE `mes_md_vendor` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '供应商编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '供应商编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '供应商名称',
  `nickname` varchar(255) NULL DEFAULT NULL COMMENT '供应商简称',
  `english_name` varchar(255) NULL DEFAULT NULL COMMENT '供应商英文名称',
  `description` text NULL COMMENT '供应商简介',
  `logo` varchar(512) NULL DEFAULT NULL COMMENT '供应商LOGO地址',
  `level` varchar(255) NULL DEFAULT NULL COMMENT '供应商等级；字典 cn.iocoder.yudao.module.mes.enums.DictTypeConstants#MES_VENDOR_LEVEL',
  `score` int NULL DEFAULT NULL COMMENT '供应商评分',
  `address` varchar(255) NULL DEFAULT NULL COMMENT '供应商地址',
  `website` varchar(255) NULL DEFAULT NULL COMMENT '供应商官网地址',
  `email` varchar(128) NULL DEFAULT NULL COMMENT '供应商邮箱地址',
  `telephone` varchar(32) NULL DEFAULT NULL COMMENT '供应商电话',
  `contact1_name` varchar(255) NULL DEFAULT NULL COMMENT '联系人1',
  `contact1_telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系人1-电话',
  `contact1_email` varchar(128) NULL DEFAULT NULL COMMENT '联系人1-邮箱',
  `contact2_name` varchar(255) NULL DEFAULT NULL COMMENT '联系人2',
  `contact2_telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系人2-电话',
  `contact2_email` varchar(128) NULL DEFAULT NULL COMMENT '联系人2-邮箱',
  `credit_code` varchar(64) NULL DEFAULT NULL COMMENT '统一社会信用代码',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 供应商 DO';

-- Table structure for mes_md_workshop
DROP TABLE IF EXISTS `mes_md_workshop`;
CREATE TABLE `mes_md_workshop` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '车间编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '车间名称',
  `area` decimal(24,6) NULL DEFAULT NULL COMMENT '面积（平方米）',
  `charge_user_id` bigint NULL DEFAULT NULL COMMENT '负责人用户编号；关联 AdminUserDO 的 id',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 车间 DO';

-- Table structure for mes_md_workstation
DROP TABLE IF EXISTS `mes_md_workstation`;
CREATE TABLE `mes_md_workstation` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '工作站编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '工作站名称',
  `address` varchar(255) NULL DEFAULT NULL COMMENT '工作站地点',
  `workshop_id` bigint NULL DEFAULT NULL COMMENT '所在车间编号；关联 MesMdWorkshopDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '线边库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 工作站 DO';

-- Table structure for mes_md_workstation_machine
DROP TABLE IF EXISTS `mes_md_workstation_machine`;
CREATE TABLE `mes_md_workstation_machine` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `machinery_id` bigint NULL DEFAULT NULL COMMENT '设备编号',
  `quantity` int NULL DEFAULT NULL COMMENT '数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 设备资源 DO';

-- Table structure for mes_md_workstation_tool
DROP TABLE IF EXISTS `mes_md_workstation_tool`;
CREATE TABLE `mes_md_workstation_tool` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `tool_type_id` bigint NULL DEFAULT NULL COMMENT '工具类型编号',
  `quantity` int NULL DEFAULT NULL COMMENT '数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 工装夹具资源 DO';

-- Table structure for mes_md_workstation_worker
DROP TABLE IF EXISTS `mes_md_workstation_worker`;
CREATE TABLE `mes_md_workstation_worker` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `post_id` bigint NULL DEFAULT NULL COMMENT '岗位编号；关联 system_post 的 id',
  `quantity` int NULL DEFAULT NULL COMMENT '数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 人力资源 DO';

-- Table structure for mes_pro_andon_config
DROP TABLE IF EXISTS `mes_pro_andon_config`;
CREATE TABLE `mes_pro_andon_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `reason` varchar(255) NULL DEFAULT NULL COMMENT '呼叫原因',
  `level` int NULL DEFAULT NULL COMMENT '级别；字典 DictTypeConstants#MES_PRO_ANDON_LEVEL；枚举 MesProAndonLevelEnum',
  `handler_role_id` bigint NULL DEFAULT NULL COMMENT '处置人角色编号；关联 system_role#id',
  `handler_user_id` bigint NULL DEFAULT NULL COMMENT '处置人编号；关联 system_users#id',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 安灯呼叫配置 DO';

-- Table structure for mes_pro_andon_record
DROP TABLE IF EXISTS `mes_pro_andon_record`;
CREATE TABLE `mes_pro_andon_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `config_id` bigint NULL DEFAULT NULL COMMENT '安灯配置编号；关联 MesProAndonConfigDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `user_id` bigint NULL DEFAULT NULL COMMENT '发起用户编号；关联 system_users#id',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `reason` text NULL COMMENT '呼叫原因（快照值，不随配置变更）',
  `level` int NULL DEFAULT NULL COMMENT '级别（快照值）；字典 DictTypeConstants#MES_PRO_ANDON_LEVEL；枚举 MesProAndonLevelEnum',
  `status` int NULL DEFAULT NULL COMMENT '处置状态；字典 DictTypeConstants#MES_PRO_ANDON_STATUS；枚举 MesProAndonStatusEnum',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处置时间',
  `handler_user_id` bigint NULL DEFAULT NULL COMMENT '处置人编号；关联 system_users#id',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 安灯呼叫记录 DO';

-- Table structure for mes_pro_card
DROP TABLE IF EXISTS `mes_pro_card`;
CREATE TABLE `mes_pro_card` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '流转卡编码',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料编号；关联 MesMdItemDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `transfered_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '流转数量',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_PRO_WORK_ORDER_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.pro.MesProWorkOrderStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产流转卡 DO';

-- Table structure for mes_pro_card_process
DROP TABLE IF EXISTS `mes_pro_card_process`;
CREATE TABLE `mes_pro_card_process` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `card_id` bigint NULL DEFAULT NULL COMMENT '流转卡编号；关联 MesProCardDO#getId()',
  `sort` int NULL DEFAULT NULL COMMENT '序号',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `input_time` datetime NULL DEFAULT NULL COMMENT '进入工序时间',
  `output_time` datetime NULL DEFAULT NULL COMMENT '出工序时间',
  `input_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '投入数量',
  `output_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '产出数量',
  `unqualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '不合格品数量',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工位编号；关联 MesMdWorkstationDO#getId()',
  `user_id` bigint NULL DEFAULT NULL COMMENT '操作人编号；关联 AdminUserDO#getId()',
  `ipqc_id` bigint NULL DEFAULT NULL COMMENT '过程检验单编号',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 流转卡工序记录 DO';

-- Table structure for mes_pro_feedback
DROP TABLE IF EXISTS `mes_pro_feedback`;
CREATE TABLE `mes_pro_feedback` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '报工单编号',
  `type` int NULL DEFAULT NULL COMMENT '报工类型；字典 DictTypeConstants#MES_PRO_FEEDBACK_TYPE；枚举 MesProFeedbackTypeEnum',
  `channel` varchar(255) NULL DEFAULT NULL COMMENT '报工途径；字典类型 mes_pro_feedback_channel',
  `feedback_time` datetime NULL DEFAULT NULL COMMENT '报工时间',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `route_id` bigint NULL DEFAULT NULL COMMENT '工艺路线编号；关联 MesProRouteDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `task_id` bigint NULL DEFAULT NULL COMMENT '生产任务编号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料编号（冗余自任务）；关联 MesMdItemDO#getId()',
  `expire_date` datetime NULL DEFAULT NULL COMMENT '过期日期',
  `lot_number` varchar(255) NULL DEFAULT NULL COMMENT '生产批号',
  `scheduled_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '排产数量',
  `feedback_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '本次报工数量',
  `qualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '不良品数量',
  `uncheck_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '待检测数量',
  `labor_scrap_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '工废数量',
  `material_scrap_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '料废数量',
  `other_scrap_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '其他废品数量',
  `feedback_user_id` bigint NULL DEFAULT NULL COMMENT '报工用户编号；关联 AdminUserDO#getId()',
  `approve_user_id` bigint NULL DEFAULT NULL COMMENT '审核用户编号；关联 AdminUserDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_PRO_FEEDBACK_STATUS；枚举 MesProFeedbackStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产报工 DO';

-- Table structure for mes_pro_process
DROP TABLE IF EXISTS `mes_pro_process`;
CREATE TABLE `mes_pro_process` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '工序编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '工序名称',
  `attention` varchar(255) NULL DEFAULT NULL COMMENT '工艺要求',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产工序 DO';

-- Table structure for mes_pro_process_content
DROP TABLE IF EXISTS `mes_pro_process_content`;
CREATE TABLE `mes_pro_process_content` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `sort` int NULL DEFAULT NULL COMMENT '顺序编号',
  `content` text NULL COMMENT '步骤说明',
  `device` varchar(255) NULL DEFAULT NULL COMMENT '辅助设备',
  `material` varchar(255) NULL DEFAULT NULL COMMENT '辅助材料',
  `doc_url` varchar(512) NULL DEFAULT NULL COMMENT '材料文档 URL',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产工序内容 DO';

-- Table structure for mes_pro_route
DROP TABLE IF EXISTS `mes_pro_route`;
CREATE TABLE `mes_pro_route` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '工艺路线编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '工艺路线名称',
  `description` text NULL COMMENT '工艺路线说明',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 工艺路线 DO';

-- Table structure for mes_pro_route_process
DROP TABLE IF EXISTS `mes_pro_route_process`;
CREATE TABLE `mes_pro_route_process` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `route_id` bigint NULL DEFAULT NULL COMMENT '工艺路线编号；关联 MesProRouteDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `sort` int NULL DEFAULT NULL COMMENT '序号',
  `next_process_id` bigint NULL DEFAULT NULL COMMENT '下一道工序编号；关联 MesProProcessDO#getId()',
  `link_type` int NULL DEFAULT NULL COMMENT '与下一道工序关系；字典 cn.iocoder.yudao.module.mes.enums.DictTypeConstants#MES_PRO_LINK_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.pro.MesProLinkTypeEnum',
  `prepare_time` int NULL DEFAULT NULL COMMENT '准备时间（分钟）',
  `wait_time` int NULL DEFAULT NULL COMMENT '等待时间（分钟）',
  `color_code` varchar(64) NULL DEFAULT NULL COMMENT '甘特图显示颜色',
  `key_flag` bit(1) NULL DEFAULT NULL COMMENT '是否关键工序',
  `check_flag` bit(1) NULL DEFAULT NULL COMMENT '是否质检工序',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 工艺路线工序 DO';

-- Table structure for mes_pro_route_product
DROP TABLE IF EXISTS `mes_pro_route_product`;
CREATE TABLE `mes_pro_route_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `route_id` bigint NULL DEFAULT NULL COMMENT '工艺路线编号；关联 MesProRouteDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料编号；关联 cn.iocoder.yudao.module.mes.dal.dataobject.md.item.MesMdItemDO#getId()',
  `quantity` int NULL DEFAULT NULL COMMENT '生产数量',
  `production_time` decimal(24,6) NULL DEFAULT NULL COMMENT '生产用时',
  `time_unit_type` varchar(255) NULL DEFAULT NULL COMMENT '时间单位；字典 cn.iocoder.yudao.module.mes.enums.DictTypeConstants#MES_TIME_UNIT_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.pro.MesTimeUnitTypeEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 工艺路线产品 DO';

-- Table structure for mes_pro_route_product_bom
DROP TABLE IF EXISTS `mes_pro_route_product_bom`;
CREATE TABLE `mes_pro_route_product_bom` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `route_id` bigint NULL DEFAULT NULL COMMENT '工艺路线编号；关联 MesProRouteDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品物料编号；关联 cn.iocoder.yudao.module.mes.dal.dataobject.md.item.MesMdItemDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT 'BOM 物料编号；关联 cn.iocoder.yudao.module.mes.dal.dataobject.md.item.MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '用料比例',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 工艺路线产品 BOM DO';

-- Table structure for mes_pro_task
DROP TABLE IF EXISTS `mes_pro_task`;
CREATE TABLE `mes_pro_task` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '任务编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '任务名称',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `route_id` bigint NULL DEFAULT NULL COMMENT '工艺路线编号；关联 MesProRouteDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '排产数量',
  `produced_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '已生产数量',
  `qualify_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '合格品数量',
  `unqualify_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '不良品数量',
  `changed_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '调整数量',
  `client_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 MesMdClientDO#getId()',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始生产时间',
  `duration` int NULL DEFAULT NULL COMMENT '生产时长（工作日，1=8小时）',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束生产时间',
  `color_code` varchar(64) NULL DEFAULT NULL COMMENT '甘特图显示颜色',
  `finish_date` datetime NULL DEFAULT NULL COMMENT '完成日期',
  `cancel_date` datetime NULL DEFAULT NULL COMMENT '取消日期',
  `status` int NULL DEFAULT NULL COMMENT '任务状态；字典 DictTypeConstants#MES_PRO_TASK_STATUS；枚举 MesProTaskStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产任务 DO';

-- Table structure for mes_pro_task_issue
DROP TABLE IF EXISTS `mes_pro_task_issue`;
CREATE TABLE `mes_pro_task_issue` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `task_id` bigint NULL DEFAULT NULL COMMENT '生产任务编号；关联 MesProTaskDO#getId()',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `source_doc_type` varchar(255) NULL DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint NULL DEFAULT NULL COMMENT '来源单据编号',
  `source_line_id` bigint NULL DEFAULT NULL COMMENT '来源单据行编号',
  `source_doc_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编码',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '投料批次',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料编号；关联 MesMdItemDO#getId()',
  `unit_measure_id` bigint NULL DEFAULT NULL COMMENT '单位编号；关联 MesMdUnitMeasureDO#getId()',
  `issued_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '总投料数量',
  `available_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '当前可用数量',
  `used_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '当前使用数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产任务投料 DO';

-- Table structure for mes_pro_work_order
DROP TABLE IF EXISTS `mes_pro_work_order`;
CREATE TABLE `mes_pro_work_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '工单编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '工单名称',
  `type` int NULL DEFAULT NULL COMMENT '工单类型；字典 DictTypeConstants#MES_PRO_WORK_ORDER_TYPE；枚举 MesProWorkOrderTypeEnum',
  `order_source_type` int NULL DEFAULT NULL COMMENT '来源类型；字典 DictTypeConstants#MES_PRO_WORK_ORDER_SOURCE_TYPE；枚举 MesProWorkOrderSourceTypeEnum',
  `order_source_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编号',
  `product_id` bigint NULL DEFAULT NULL COMMENT '产品编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '生产数量',
  `quantity_produced` decimal(24,6) NULL DEFAULT NULL COMMENT '已生产数量',
  `quantity_changed` decimal(24,6) NULL DEFAULT NULL COMMENT '调整数量',
  `quantity_scheduled` decimal(24,6) NULL DEFAULT NULL COMMENT '已排产数量',
  `client_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 MesMdClientDO#getId()',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 MesMdVendorDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `request_date` datetime NULL DEFAULT NULL COMMENT '需求日期',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父工单编号；关联 MesProWorkOrderDO#getId()',
  `finish_date` datetime NULL DEFAULT NULL COMMENT '完成时间',
  `cancel_date` datetime NULL DEFAULT NULL COMMENT '取消时间',
  `status` int NULL DEFAULT NULL COMMENT '工单状态；字典 DictTypeConstants#MES_PRO_WORK_ORDER_STATUS；枚举 MesProWorkOrderStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产工单 DO';

-- Table structure for mes_pro_work_order_bom
DROP TABLE IF EXISTS `mes_pro_work_order_bom`;
CREATE TABLE `mes_pro_work_order_bom` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT 'BOM 物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '预计使用量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产工单 BOM DO';

-- Table structure for mes_pro_work_record
DROP TABLE IF EXISTS `mes_pro_work_record`;
CREATE TABLE `mes_pro_work_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 AdminUserDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `type` int NULL DEFAULT NULL COMMENT '当前状态；字典 DictTypeConstants#MES_PRO_WORK_RECORD_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.pro.MesProWorkRecordTypeEnum',
  `clock_in_time` datetime NULL DEFAULT NULL COMMENT '上工时间',
  `clock_out_time` datetime NULL DEFAULT NULL COMMENT '下工时间',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 用户工作站绑定关系（当前快照） DO';

-- Table structure for mes_pro_work_record_log
DROP TABLE IF EXISTS `mes_pro_work_record_log`;
CREATE TABLE `mes_pro_work_record_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 AdminUserDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `type` int NULL DEFAULT NULL COMMENT '操作类型；字典 DictTypeConstants#MES_PRO_WORK_RECORD_TYPE；枚举 MesProWorkRecordTypeEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 上下工记录流水 DO';

-- Table structure for mes_qc_defect
DROP TABLE IF EXISTS `mes_qc_defect`;
CREATE TABLE `mes_qc_defect` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '缺陷编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '缺陷描述',
  `type` int NULL DEFAULT NULL COMMENT '检测项类型；字典类型 cn.iocoder.yudao.module.mes.enums.DictTypeConstants#MES_INDICATOR_TYPE',
  `level` int NULL DEFAULT NULL COMMENT '缺陷等级；字典 DictTypeConstants#MES_DEFECT_LEVEL；枚举 cn.iocoder.yudao.module.mes.enums.qc.MesQcDefectLevelEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 缺陷类型 DO';

-- Table structure for mes_qc_defect_record
DROP TABLE IF EXISTS `mes_qc_defect_record`;
CREATE TABLE `mes_qc_defect_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `qc_type` int NULL DEFAULT NULL COMMENT '检验类型；字典 DictTypeConstants#MES_QC_TYPE；枚举 MesQcTypeEnum',
  `qc_id` bigint NULL DEFAULT NULL COMMENT '检验单 ID；关联 MesQcIqcDO#getId()；关联 MesQcIpqcDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '检验行 ID；关联 MesQcIqcLineDO#getId()；关联 MesQcIpqcLineDO#getId()',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '缺陷描述',
  `level` int NULL DEFAULT NULL COMMENT '缺陷等级；字典 DictTypeConstants#MES_DEFECT_LEVEL；枚举 MesQcDefectLevelEnum',
  `quantity` int NULL DEFAULT NULL COMMENT '缺陷数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 质检缺陷记录 DO；通用缺陷记录表，通过 #qcType 区分检验类型（IQC、IPQC、OQC、RQC），多模块复用';

-- Table structure for mes_qc_indicator
DROP TABLE IF EXISTS `mes_qc_indicator`;
CREATE TABLE `mes_qc_indicator` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '检测项编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '检测项名称',
  `type` int NULL DEFAULT NULL COMMENT '检测项类型；枚举 cn.iocoder.yudao.module.mes.enums.DictTypeConstants#MES_INDICATOR_TYPE',
  `tool` varchar(255) NULL DEFAULT NULL COMMENT '检测工具',
  `result_type` int NULL DEFAULT NULL COMMENT '结果值类型；字典 DictTypeConstants#MES_QC_RESULT_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.qc.MesQcResultValueTypeEnum',
  `result_specification` varchar(255) NULL DEFAULT NULL COMMENT '结果值属性；1. FILE 时：存 IMG/FILE；2. DICT 时：存字典类型名',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 质检指标 DO';

-- Table structure for mes_qc_indicator_result
DROP TABLE IF EXISTS `mes_qc_indicator_result`;
CREATE TABLE `mes_qc_indicator_result` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '样品编号',
  `qc_id` bigint NULL DEFAULT NULL COMMENT '关联质检单 ID（IQC/IPQC/OQC/RQC 的 id）；关联 IQC MesQcIqcDO#getId()；关联 IPQC MesQcIpqcDO#getId()；关联 OQC MesQcOqcDO#getId()；关联 RQC MesQcRqcDO#getId()',
  `qc_type` int NULL DEFAULT NULL COMMENT '质检类型；字典 DictTypeConstants#MES_QC_TYPE；枚举 MesQcTypeEnum',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料 ID；关联 MesMdItemDO#getId()',
  `sn` varchar(64) NULL DEFAULT NULL COMMENT '物资 SN',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 检验结果记录 DO';

-- Table structure for mes_qc_indicator_result_detail
DROP TABLE IF EXISTS `mes_qc_indicator_result_detail`;
CREATE TABLE `mes_qc_indicator_result_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `result_id` bigint NULL DEFAULT NULL COMMENT '关联检验结果 ID；关联 MesQcIndicatorResultDO#getId()',
  `indicator_id` bigint NULL DEFAULT NULL COMMENT '检测指标 ID；关联 MesQcIndicatorDO#getId()',
  `value` varchar(255) NULL DEFAULT NULL COMMENT '检测值（统一存为字符串）',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 检验结果明细记录 DO';

-- Table structure for mes_qc_ipqc
DROP TABLE IF EXISTS `mes_qc_ipqc`;
CREATE TABLE `mes_qc_ipqc` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '检验单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '检验单名称',
  `type` int NULL DEFAULT NULL COMMENT 'IPQC 检验类型；字典 cn.iocoder.yudao.module.mes.enums.DictTypeConstants#MES_IPQC_TYPE',
  `template_id` bigint NULL DEFAULT NULL COMMENT '检验模板 ID；关联 MesQcTemplateDO#getId()',
  `source_doc_type` int NULL DEFAULT NULL COMMENT '来源单据类型；字典 DictTypeConstants#MES_QC_SOURCE_DOC_TYPE；枚举 MesQcSourceDocTypeEnum',
  `source_doc_id` bigint NULL DEFAULT NULL COMMENT '来源单据 ID；关联：根据 #sourceDocType 不同：；1. MesQcSourceDocTypeEnum#PRO_FEEDBACK 时，关联 MesProFeedbackDO#getId()',
  `source_line_id` bigint NULL DEFAULT NULL COMMENT '来源单据行 ID；关联：根据 #sourceDocType 不同：；1. MesQcSourceDocTypeEnum#PRO_FEEDBACK 时，关联 cn.iocoder.yudao.module.mes.dal.dataobject.wm.productproduce.MesWmProductProduceLineDO#getId()',
  `source_doc_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编号（冗余）',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单 ID；关联 MesProWorkOrderDO#getId()',
  `task_id` bigint NULL DEFAULT NULL COMMENT '生产任务 ID；关联 cn.iocoder.yudao.module.mes.dal.dataobject.pro.task.MesProTaskDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工位 ID；关联 MesMdWorkstationDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序 ID；关联 cn.iocoder.yudao.module.mes.dal.dataobject.pro.process.MesProProcessDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料 ID；关联 MesMdItemDO#getId()',
  `check_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '检测数量',
  `qualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '不合格品数量',
  `labor_scrap_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '工废数量',
  `material_scrap_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '料废数量',
  `other_scrap_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '其他废品数量',
  `critical_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '致命缺陷率（%）',
  `major_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '严重缺陷率（%）',
  `minor_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '轻微缺陷率（%）',
  `critical_quantity` int NULL DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int NULL DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int NULL DEFAULT NULL COMMENT '轻微缺陷数量',
  `check_result` int NULL DEFAULT NULL COMMENT '检测结果；字典 DictTypeConstants#MES_QC_CHECK_RESULT；枚举 cn.iocoder.yudao.module.mes.enums.qc.MesQcCheckResultEnum',
  `inspect_date` datetime NULL DEFAULT NULL COMMENT '检测日期',
  `inspector_user_id` bigint NULL DEFAULT NULL COMMENT '检测人员用户 ID；关联 AdminUserDO 的 id',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_ORDER_STATUS；枚举 MesQcStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 过程检验单（IPQC, In-Process Quality Control） DO';

-- Table structure for mes_qc_ipqc_line
DROP TABLE IF EXISTS `mes_qc_ipqc_line`;
CREATE TABLE `mes_qc_ipqc_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `ipqc_id` bigint NULL DEFAULT NULL COMMENT '过程检验单 ID；关联 MesQcIpqcDO#getId()',
  `indicator_id` bigint NULL DEFAULT NULL COMMENT '检测指标 ID；关联 MesQcIndicatorDO#getId()',
  `tool` varchar(255) NULL DEFAULT NULL COMMENT '检测工具；冗余 MesQcIndicatorDO#getTool()',
  `check_method` varchar(255) NULL DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24,6) NULL DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint NULL DEFAULT NULL COMMENT '计量单位 ID；关联 MesMdUnitMeasureDO#getId()',
  `max_threshold` decimal(24,6) NULL DEFAULT NULL COMMENT '误差上限',
  `min_threshold` decimal(24,6) NULL DEFAULT NULL COMMENT '误差下限',
  `critical_quantity` int NULL DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int NULL DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int NULL DEFAULT NULL COMMENT '轻微缺陷数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 过程检验单行 DO';

-- Table structure for mes_qc_iqc
DROP TABLE IF EXISTS `mes_qc_iqc`;
CREATE TABLE `mes_qc_iqc` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '检验单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '检验单名称',
  `template_id` bigint NULL DEFAULT NULL COMMENT '检验模板 ID；关联 MesQcTemplateDO#getId()',
  `source_doc_type` int NULL DEFAULT NULL COMMENT '来源单据类型；字典 DictTypeConstants#MES_QC_SOURCE_DOC_TYPE；枚举 MesQcSourceDocTypeEnum',
  `source_doc_id` bigint NULL DEFAULT NULL COMMENT '来源单据 ID；关联：根据 #sourceDocType 不同：；1. MesQcSourceDocTypeEnum#ARRIVAL_NOTICE 时，关联 MesWmArrivalNoticeDO#getId()',
  `source_line_id` bigint NULL DEFAULT NULL COMMENT '来源单据行 ID；关联：根据 #sourceDocType 不同：；1. MesQcSourceDocTypeEnum#ARRIVAL_NOTICE 时，关联 MesWmArrivalNoticeLineDO#getId()',
  `source_doc_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编号（冗余）',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商 ID；关联 MesMdVendorDO#getId()',
  `vendor_batch` varchar(255) NULL DEFAULT NULL COMMENT '供应商批次号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料 ID；关联 MesMdItemDO#getId()',
  `received_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '本次接收数量',
  `check_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '本次检测数量',
  `qualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '不合格品数量',
  `critical_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '致命缺陷率（%）',
  `major_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '严重缺陷率（%）',
  `minor_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '轻微缺陷率（%）',
  `critical_quantity` int NULL DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int NULL DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int NULL DEFAULT NULL COMMENT '轻微缺陷数量',
  `check_result` int NULL DEFAULT NULL COMMENT '检测结果；字典 DictTypeConstants#MES_QC_CHECK_RESULT；枚举 MesQcCheckResultEnum',
  `receive_date` datetime NULL DEFAULT NULL COMMENT '来料日期',
  `inspect_date` datetime NULL DEFAULT NULL COMMENT '检测日期',
  `inspector_user_id` bigint NULL DEFAULT NULL COMMENT '检测人员用户 ID；关联 AdminUserDO 的 id',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_ORDER_STATUS；枚举 MesQcStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 来料检验单（IQC, Incoming Quality Control） DO';

-- Table structure for mes_qc_iqc_line
DROP TABLE IF EXISTS `mes_qc_iqc_line`;
CREATE TABLE `mes_qc_iqc_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `iqc_id` bigint NULL DEFAULT NULL COMMENT '来料检验单 ID；关联 MesQcIqcDO#getId()',
  `indicator_id` bigint NULL DEFAULT NULL COMMENT '检测指标 ID；关联 MesQcIndicatorDO#getId()',
  `tool` varchar(255) NULL DEFAULT NULL COMMENT '检测工具；冗余 MesQcIndicatorDO#getTool()',
  `check_method` varchar(255) NULL DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24,6) NULL DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint NULL DEFAULT NULL COMMENT '计量单位 ID；关联 MesMdUnitMeasureDO#getId()',
  `max_threshold` decimal(24,6) NULL DEFAULT NULL COMMENT '误差上限',
  `min_threshold` decimal(24,6) NULL DEFAULT NULL COMMENT '误差下限',
  `critical_quantity` int NULL DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int NULL DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int NULL DEFAULT NULL COMMENT '轻微缺陷数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 来料检验单行 DO';

-- Table structure for mes_qc_oqc
DROP TABLE IF EXISTS `mes_qc_oqc`;
CREATE TABLE `mes_qc_oqc` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '检验单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '检验单名称',
  `template_id` bigint NULL DEFAULT NULL COMMENT '检验模板 ID；关联 MesQcTemplateDO#getId()',
  `source_doc_type` int NULL DEFAULT NULL COMMENT '来源单据类型；字典 DictTypeConstants#MES_QC_SOURCE_DOC_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.qc.MesQcSourceDocTypeEnum',
  `source_doc_id` bigint NULL DEFAULT NULL COMMENT '来源单据 ID；关联：根据 #sourceDocType 不同：；1. cn.iocoder.yudao.module.mes.enums.qc.MesQcSourceDocTypeEnum#PRODUCT_SALES 时，关联 cn.iocoder.yudao.module.mes.dal.dataobject.wm.productsales.MesWmProductSalesDO#getId()',
  `source_line_id` bigint NULL DEFAULT NULL COMMENT '来源单据行 ID；关联：根据 #sourceDocType 不同：；1. cn.iocoder.yudao.module.mes.enums.qc.MesQcSourceDocTypeEnum#PRODUCT_SALES 时，关联 cn.iocoder.yudao.module.mes.dal.dataobject.wm.productsales.MesWmProductSalesLineDO#getId()',
  `source_doc_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编号（冗余）',
  `client_id` bigint NULL DEFAULT NULL COMMENT '客户 ID；关联 MesMdClientDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料 ID；关联 MesMdItemDO#getId()',
  `min_check_quantity` int NULL DEFAULT NULL COMMENT '最低检测数',
  `max_unqualified_quantity` int NULL DEFAULT NULL COMMENT '最大不合格数',
  `out_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '本次出货数量',
  `check_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '本次检测数量',
  `qualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '不合格品数量',
  `critical_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '致命缺陷率（%）',
  `major_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '严重缺陷率（%）',
  `minor_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '轻微缺陷率（%）',
  `critical_quantity` int NULL DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int NULL DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int NULL DEFAULT NULL COMMENT '轻微缺陷数量',
  `check_result` int NULL DEFAULT NULL COMMENT '检测结果；字典 DictTypeConstants#MES_QC_CHECK_RESULT；枚举 cn.iocoder.yudao.module.mes.enums.qc.MesQcCheckResultEnum',
  `out_date` datetime NULL DEFAULT NULL COMMENT '出货日期',
  `inspect_date` datetime NULL DEFAULT NULL COMMENT '检测日期',
  `inspector_user_id` bigint NULL DEFAULT NULL COMMENT '检测人员用户 ID；关联 AdminUserDO 的 id',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_ORDER_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.qc.MesQcStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 出货检验单（OQC, Outgoing Quality Control） DO';

-- Table structure for mes_qc_oqc_line
DROP TABLE IF EXISTS `mes_qc_oqc_line`;
CREATE TABLE `mes_qc_oqc_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `oqc_id` bigint NULL DEFAULT NULL COMMENT '出货检验单 ID；关联 MesQcOqcDO#getId()',
  `indicator_id` bigint NULL DEFAULT NULL COMMENT '检测指标 ID；关联 MesQcIndicatorDO#getId()',
  `tool` varchar(255) NULL DEFAULT NULL COMMENT '检测工具；冗余 MesQcIndicatorDO#getTool()',
  `check_method` varchar(255) NULL DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24,6) NULL DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint NULL DEFAULT NULL COMMENT '计量单位 ID；关联 MesMdUnitMeasureDO#getId()',
  `max_threshold` decimal(24,6) NULL DEFAULT NULL COMMENT '误差上限',
  `min_threshold` decimal(24,6) NULL DEFAULT NULL COMMENT '误差下限',
  `critical_quantity` int NULL DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int NULL DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int NULL DEFAULT NULL COMMENT '轻微缺陷数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 出货检验单行 DO';

-- Table structure for mes_qc_rqc
DROP TABLE IF EXISTS `mes_qc_rqc`;
CREATE TABLE `mes_qc_rqc` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '检验单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '检验单名称',
  `template_id` bigint NULL DEFAULT NULL COMMENT '检验模板 ID；关联 MesQcTemplateDO#getId()',
  `source_doc_type` int NULL DEFAULT NULL COMMENT '来源单据类型；关联 cn.iocoder.yudao.module.mes.enums.MesBizTypeConstants',
  `source_doc_id` bigint NULL DEFAULT NULL COMMENT '来源单据 ID',
  `source_line_id` bigint NULL DEFAULT NULL COMMENT '来源单据行 ID',
  `source_doc_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编码（冗余）',
  `type` int NULL DEFAULT NULL COMMENT '检验类型；字典 mes_rqc_type',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料 ID；关联 MesMdItemDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `check_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '检测数量',
  `qualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '不合格数量',
  `critical_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '致命缺陷率（%）',
  `major_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '严重缺陷率（%）',
  `minor_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '轻微缺陷率（%）',
  `critical_quantity` int NULL DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int NULL DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int NULL DEFAULT NULL COMMENT '轻微缺陷数量',
  `check_result` int NULL DEFAULT NULL COMMENT '检测结果；字典 DictTypeConstants#MES_QC_CHECK_RESULT；枚举 cn.iocoder.yudao.module.mes.enums.qc.MesQcCheckResultEnum',
  `inspect_date` datetime NULL DEFAULT NULL COMMENT '检测日期',
  `inspector_user_id` bigint NULL DEFAULT NULL COMMENT '检测人员用户 ID；关联 AdminUserDO 的 id',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_ORDER_STATUS；枚举 MesQcStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 退货检验单（RQC, Return Quality Control） DO';

-- Table structure for mes_qc_rqc_line
DROP TABLE IF EXISTS `mes_qc_rqc_line`;
CREATE TABLE `mes_qc_rqc_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `rqc_id` bigint NULL DEFAULT NULL COMMENT '退货检验单 ID；关联 MesQcRqcDO#getId()',
  `indicator_id` bigint NULL DEFAULT NULL COMMENT '检测指标 ID；关联 MesQcIndicatorDO#getId()',
  `tool` varchar(255) NULL DEFAULT NULL COMMENT '检测工具；冗余 MesQcIndicatorDO#getTool()',
  `check_method` varchar(255) NULL DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24,6) NULL DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint NULL DEFAULT NULL COMMENT '计量单位 ID；关联 MesMdUnitMeasureDO#getId()',
  `max_threshold` decimal(24,6) NULL DEFAULT NULL COMMENT '误差上限',
  `min_threshold` decimal(24,6) NULL DEFAULT NULL COMMENT '误差下限',
  `critical_quantity` int NULL DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int NULL DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int NULL DEFAULT NULL COMMENT '轻微缺陷数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 退货检验行 DO';

-- Table structure for mes_qc_template
DROP TABLE IF EXISTS `mes_qc_template`;
CREATE TABLE `mes_qc_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '方案编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '方案名称',
  `types` json NULL COMMENT '检测种类；字典 DictTypeConstants#MES_QC_TYPE',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 质检方案 DO';

-- Table structure for mes_qc_template_indicator
DROP TABLE IF EXISTS `mes_qc_template_indicator`;
CREATE TABLE `mes_qc_template_indicator` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `template_id` bigint NULL DEFAULT NULL COMMENT '质检方案编号；关联 MesQcTemplateDO#getId()',
  `indicator_id` bigint NULL DEFAULT NULL COMMENT '质检指标编号；关联 MesQcIndicatorDO#getId()',
  `check_method` varchar(255) NULL DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24,6) NULL DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint NULL DEFAULT NULL COMMENT '计量单位编号；关联 MesMdUnitMeasureDO#getId()',
  `threshold_max` decimal(24,6) NULL DEFAULT NULL COMMENT '误差上限',
  `threshold_min` decimal(24,6) NULL DEFAULT NULL COMMENT '误差下限',
  `doc_url` varchar(512) NULL DEFAULT NULL COMMENT '说明图 URL',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 质检方案-检测指标项 DO';

-- Table structure for mes_qc_template_item
DROP TABLE IF EXISTS `mes_qc_template_item`;
CREATE TABLE `mes_qc_template_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `template_id` bigint NULL DEFAULT NULL COMMENT '质检方案编号；关联 MesQcTemplateDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料编号；关联 MesMdItemDO#getId()',
  `quantity_check` int NULL DEFAULT NULL COMMENT '最低检测数',
  `quantity_unqualified` int NULL DEFAULT NULL COMMENT '最大不合格数（0=不启用）',
  `critical_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '最大致命缺陷率（%，0=不允许）',
  `major_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '最大严重缺陷率（%，0=不允许）',
  `minor_rate` decimal(24,6) NULL DEFAULT NULL COMMENT '最大轻微缺陷率（%）',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 质检方案-产品关联 DO';

-- Table structure for mes_tm_tool
DROP TABLE IF EXISTS `mes_tm_tool`;
CREATE TABLE `mes_tm_tool` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '工具编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '工具名称',
  `brand` varchar(255) NULL DEFAULT NULL COMMENT '品牌',
  `specification` varchar(255) NULL DEFAULT NULL COMMENT '型号规格',
  `tool_type_id` bigint NULL DEFAULT NULL COMMENT '工具类型编号；关联 MesTmToolTypeDO#getId()',
  `quantity` int NULL DEFAULT NULL COMMENT '数量',
  `available_quantity` int NULL DEFAULT NULL COMMENT '可用数量',
  `mainten_type` int NULL DEFAULT NULL COMMENT '保养维护类型；字典 DictTypeConstants#MES_TM_MAINTEN_TYPE；枚举 MesTmMaintenTypeEnum',
  `next_mainten_period` int NULL DEFAULT NULL COMMENT '下次保养周期（次数）',
  `next_mainten_date` datetime NULL DEFAULT NULL COMMENT '下次保养日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_TM_TOOL_STATUS；枚举 MesTmToolStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 工具台账 DO';

-- Table structure for mes_tm_tool_type
DROP TABLE IF EXISTS `mes_tm_tool_type`;
CREATE TABLE `mes_tm_tool_type` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '类型编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '类型名称',
  `code_flag` bit(1) NULL DEFAULT NULL COMMENT '是否编码管理',
  `mainten_type` int NULL DEFAULT NULL COMMENT '保养维护类型；字典 DictTypeConstants#MES_TM_MAINTEN_TYPE；枚举 MesTmMaintenTypeEnum',
  `mainten_period` int NULL DEFAULT NULL COMMENT '保养周期',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 工具类型 DO';

-- Table structure for mes_wm_arrival_notice
DROP TABLE IF EXISTS `mes_wm_arrival_notice`;
CREATE TABLE `mes_wm_arrival_notice` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '通知单编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '通知单名称',
  `purchase_order_code` varchar(64) NULL DEFAULT NULL COMMENT '采购订单编号',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 MesMdVendorDO#getId()',
  `arrival_date` datetime NULL DEFAULT NULL COMMENT '到货日期',
  `contact_name` varchar(255) NULL DEFAULT NULL COMMENT '联系人',
  `contact_telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系电话',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_ARRIVAL_NOTICE_STATUS；枚举 MesWmArrivalNoticeStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 到货通知单 DO';

-- Table structure for mes_wm_arrival_notice_line
DROP TABLE IF EXISTS `mes_wm_arrival_notice_line`;
CREATE TABLE `mes_wm_arrival_notice_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `notice_id` bigint NULL DEFAULT NULL COMMENT '到货通知单编号；关联 MesWmArrivalNoticeDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `arrival_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '到货数量',
  `qualified_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '合格数量',
  `iqc_check_flag` bit(1) NULL DEFAULT NULL COMMENT '是否需要来料检验',
  `iqc_id` bigint NULL DEFAULT NULL COMMENT '来料检验单编号；关联 MesQcIqcDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 到货通知单行 DO';

-- Table structure for mes_wm_barcode
DROP TABLE IF EXISTS `mes_wm_barcode`;
CREATE TABLE `mes_wm_barcode` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `config_id` bigint NULL DEFAULT NULL COMMENT '条码配置编号；关联 MesWmBarcodeConfigDO#getId()',
  `format` int NULL DEFAULT NULL COMMENT '条码格式；字典 DictTypeConstants#MES_BARCODE_FORMAT；枚举 cn.iocoder.yudao.module.mes.enums.wm.BarcodeFormatEnum',
  `biz_type` int NULL DEFAULT NULL COMMENT '业务类型；字典 DictTypeConstants#MES_BARCODE_BIZ_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.wm.BarcodeBizTypeEnum',
  `content` text NULL COMMENT '条码内容（核心字段，前端根据此内容生成条码图片）',
  `biz_id` bigint NULL DEFAULT NULL COMMENT '业务编号',
  `biz_code` varchar(64) NULL DEFAULT NULL COMMENT '业务编码',
  `biz_name` varchar(255) NULL DEFAULT NULL COMMENT '业务名称',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 条码清单 DO';

-- Table structure for mes_wm_barcode_config
DROP TABLE IF EXISTS `mes_wm_barcode_config`;
CREATE TABLE `mes_wm_barcode_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `format` int NULL DEFAULT NULL COMMENT '条码格式；字典 DictTypeConstants#MES_BARCODE_FORMAT；枚举 cn.iocoder.yudao.module.mes.enums.wm.BarcodeFormatEnum',
  `biz_type` int NULL DEFAULT NULL COMMENT '业务类型；字典 DictTypeConstants#MES_BARCODE_BIZ_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.wm.BarcodeBizTypeEnum',
  `content_format` text NULL COMMENT '内容格式模板（支持 {BUSINESSCODE} 占位符）',
  `content_example` text NULL COMMENT '内容样例',
  `auto_generate_flag` bit(1) NULL DEFAULT NULL COMMENT '是否自动生成',
  `default_template` text NULL COMMENT '默认打印模板',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 条码配置 DO';

-- Table structure for mes_wm_batch
DROP TABLE IF EXISTS `mes_wm_batch`;
CREATE TABLE `mes_wm_batch` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '批次ID',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '批次编码',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料ID；关联 MesMdItemDO#getId()',
  `produce_date` datetime NULL DEFAULT NULL COMMENT '生产日期',
  `expire_date` datetime NULL DEFAULT NULL COMMENT '有效期',
  `receipt_date` datetime NULL DEFAULT NULL COMMENT '入库日期',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商ID；关联 MesMdVendorDO#getId()',
  `client_id` bigint NULL DEFAULT NULL COMMENT '客户ID；关联 MesMdClientDO#getId()',
  `sales_order_code` varchar(64) NULL DEFAULT NULL COMMENT '销售订单编号',
  `purchase_order_code` varchar(64) NULL DEFAULT NULL COMMENT '采购订单编号',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单ID；关联 MesProWorkOrderDO#getId()',
  `task_id` bigint NULL DEFAULT NULL COMMENT '生产任务ID；关联 MesProTaskDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站ID；关联 MesMdWorkstationDO#getId()',
  `tool_id` bigint NULL DEFAULT NULL COMMENT '工具ID；关联 MesTmToolDO#getId()',
  `mold_id` bigint NULL DEFAULT NULL COMMENT '模具 ID',
  `lot_number` varchar(255) NULL DEFAULT NULL COMMENT '生产批号',
  `quality_status` int NULL DEFAULT NULL COMMENT '质量状态',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='批次管理 DO';

-- Table structure for mes_wm_item_consume
DROP TABLE IF EXISTS `mes_wm_item_consume`;
CREATE TABLE `mes_wm_item_consume` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `task_id` bigint NULL DEFAULT NULL COMMENT '生产任务编号；关联 MesProTaskDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站编号；关联 MesMdWorkstationDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序编号；关联 MesProProcessDO#getId()',
  `feedback_id` bigint NULL DEFAULT NULL COMMENT '报工记录编号；关联 MesProFeedbackDO#getId()',
  `consume_date` datetime NULL DEFAULT NULL COMMENT '消耗日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_ITEM_CONSUME_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmItemConsumeStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 物料消耗记录 DO';

-- Table structure for mes_wm_item_consume_detail
DROP TABLE IF EXISTS `mes_wm_item_consume_detail`;
CREATE TABLE `mes_wm_item_consume_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `consume_id` bigint NULL DEFAULT NULL COMMENT '消耗记录编号；关联 MesWmItemConsumeDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '消耗记录行编号；关联 MesWmItemConsumeLineDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存台账编号；关联 MesWmMaterialStockDO#getId()；当线边库中无可用库存时为 null',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '消耗数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；冗余 MesWmBatchDO#getCode()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 物料消耗记录明细 DO；记录 line 级别的消耗按线边库 FIFO 分配到具体批次的明细。；一条 line 可能拆分为多条 detail（当一个批次库存不够，需要从下一个批次继续分配时）。';

-- Table structure for mes_wm_item_consume_line
DROP TABLE IF EXISTS `mes_wm_item_consume_line`;
CREATE TABLE `mes_wm_item_consume_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `consume_id` bigint NULL DEFAULT NULL COMMENT '消耗记录编号；关联 MesWmItemConsumeDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '消耗数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；关联 cn.iocoder.yudao.module.mes.dal.dataobject.wm.batch.MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；冗余 cn.iocoder.yudao.module.mes.dal.dataobject.wm.batch.MesWmBatchDO#getCode()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 物料消耗记录行 DO';

-- Table structure for mes_wm_item_receipt
DROP TABLE IF EXISTS `mes_wm_item_receipt`;
CREATE TABLE `mes_wm_item_receipt` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '入库单编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '入库单名称',
  `iqc_id` bigint NULL DEFAULT NULL COMMENT '来料检验单编号；关联 MesQcIqcDO#getId()',
  `notice_id` bigint NULL DEFAULT NULL COMMENT '到货通知单编号；关联 MesWmArrivalNoticeDO#getId()',
  `purchase_order_code` varchar(64) NULL DEFAULT NULL COMMENT '采购订单号；冗余自 MesWmArrivalNoticeDO#getPurchaseOrderCode()，也可以手动填写',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 MesMdVendorDO#getId()',
  `receipt_date` datetime NULL DEFAULT NULL COMMENT '入库日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_ITEM_RECEIPT_STATUS；枚举 MesWmItemReceiptStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 采购入库单 DO';

-- Table structure for mes_wm_item_receipt_detail
DROP TABLE IF EXISTS `mes_wm_item_receipt_detail`;
CREATE TABLE `mes_wm_item_receipt_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `line_id` bigint NULL DEFAULT NULL COMMENT '入库单行编号；关联 MesWmItemReceiptLineDO#getId()',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '入库单编号；关联 MesWmItemReceiptDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '上架数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 采购入库明细 DO';

-- Table structure for mes_wm_item_receipt_line
DROP TABLE IF EXISTS `mes_wm_item_receipt_line`;
CREATE TABLE `mes_wm_item_receipt_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '入库单编号；关联 MesWmItemReceiptDO#getId()',
  `arrival_notice_line_id` bigint NULL DEFAULT NULL COMMENT '到货通知单行编号；关联 MesWmArrivalNoticeLineDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `received_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '入库数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次编码；关联 MesWmBatchDO#getCode()',
  `production_date` datetime NULL DEFAULT NULL COMMENT '生产日期',
  `expire_date` datetime NULL DEFAULT NULL COMMENT '有效期',
  `lot_number` varchar(255) NULL DEFAULT NULL COMMENT '生产批号',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 采购入库单行 DO';

-- Table structure for mes_wm_material_stock
DROP TABLE IF EXISTS `mes_wm_material_stock`;
CREATE TABLE `mes_wm_material_stock` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `item_type_id` bigint NULL DEFAULT NULL COMMENT '物料分类编号；关联 MesMdItemTypeDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；关联 MesWmBatchDO#getCode()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 MesMdVendorDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '在库数量',
  `receipt_time` datetime NULL DEFAULT NULL COMMENT '入库时间',
  `frozen` bit(1) NULL DEFAULT NULL COMMENT '是否冻结',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 库存台账（仓库现有量）DO';

-- Table structure for mes_wm_misc_issue
DROP TABLE IF EXISTS `mes_wm_misc_issue`;
CREATE TABLE `mes_wm_misc_issue` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '出库单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '出库单名称',
  `type` int NULL DEFAULT NULL COMMENT '杂项类型；字典 DictTypeConstants#MES_WM_MISC_ISSUE_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmMiscIssueTypeEnum',
  `source_doc_type` varchar(255) NULL DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint NULL DEFAULT NULL COMMENT '来源单据 ID',
  `source_doc_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编号',
  `issue_date` datetime NULL DEFAULT NULL COMMENT '出库日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_MISC_ISSUE_STATUS；枚举 MesWmMiscIssueStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 杂项出库单 DO';

-- Table structure for mes_wm_misc_issue_detail
DROP TABLE IF EXISTS `mes_wm_misc_issue_detail`;
CREATE TABLE `mes_wm_misc_issue_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `issue_id` bigint NULL DEFAULT NULL COMMENT '出库单ID；关联 MesWmMiscIssueDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '行ID；关联 MesWmMiscIssueLineDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录ID；关联 MesWmMaterialStockDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '出库数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次ID',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位ID；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 杂项出库明细 DO';

-- Table structure for mes_wm_misc_issue_line
DROP TABLE IF EXISTS `mes_wm_misc_issue_line`;
CREATE TABLE `mes_wm_misc_issue_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `issue_id` bigint NULL DEFAULT NULL COMMENT '出库单编号；关联 MesWmMiscIssueDO#getId()',
  `source_doc_line_id` bigint NULL DEFAULT NULL COMMENT '来源单据行ID',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录ID',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '出库数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；挂你兰 MesWmBatchDO#getCode()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 杂项出库单行 DO';

-- Table structure for mes_wm_misc_receipt
DROP TABLE IF EXISTS `mes_wm_misc_receipt`;
CREATE TABLE `mes_wm_misc_receipt` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '入库单编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '入库单名称',
  `type` int NULL DEFAULT NULL COMMENT '杂项类型；字典 DictTypeConstants#MES_WM_MISC_RECEIPT_TYPE',
  `source_doc_type` varchar(255) NULL DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint NULL DEFAULT NULL COMMENT '来源单据 ID',
  `source_doc_code` varchar(64) NULL DEFAULT NULL COMMENT '来源单据编码',
  `receipt_date` datetime NULL DEFAULT NULL COMMENT '入库日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_MISC_RECEIPT_STATUS；枚举 MesWmMiscReceiptStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 杂项入库单 DO';

-- Table structure for mes_wm_misc_receipt_detail
DROP TABLE IF EXISTS `mes_wm_misc_receipt_detail`;
CREATE TABLE `mes_wm_misc_receipt_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '入库单ID；关联 MesWmMiscReceiptDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '行ID；关联 MesWmMiscReceiptLineDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '入库数量',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位ID；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 杂项入库明细 DO';

-- Table structure for mes_wm_misc_receipt_line
DROP TABLE IF EXISTS `mes_wm_misc_receipt_line`;
CREATE TABLE `mes_wm_misc_receipt_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '入库单编号；关联 MesWmMiscReceiptDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '入库数量',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 杂项入库单行 DO';

-- Table structure for mes_wm_outsource_issue
DROP TABLE IF EXISTS `mes_wm_outsource_issue`;
CREATE TABLE `mes_wm_outsource_issue` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '发料单ID',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '发料单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '发料单名称',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商ID；关联 MesMdVendorDO#getId()',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单ID；关联 MesProWorkOrderDO#getId()',
  `issue_date` datetime NULL DEFAULT NULL COMMENT '发料日期',
  `status` int NULL DEFAULT NULL COMMENT '单据状态；字典 DictTypeConstants#MES_WM_OUTSOURCE_ISSUE_STATUS；枚举 MesWmOutsourceIssueStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 外协发料单 DO';

-- Table structure for mes_wm_outsource_issue_detail
DROP TABLE IF EXISTS `mes_wm_outsource_issue_detail`;
CREATE TABLE `mes_wm_outsource_issue_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '明细ID',
  `line_id` bigint NULL DEFAULT NULL COMMENT '行ID；关联 MesWmOutsourceIssueLineDO#getId()',
  `issue_id` bigint NULL DEFAULT NULL COMMENT '发料单ID；关联 MesWmOutsourceIssueDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存ID；关联 MesWmMaterialStockDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次ID',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库位ID',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库区ID',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 外协发料单明细 DO';

-- Table structure for mes_wm_outsource_issue_line
DROP TABLE IF EXISTS `mes_wm_outsource_issue_line`;
CREATE TABLE `mes_wm_outsource_issue_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `issue_id` bigint NULL DEFAULT NULL COMMENT '发料单ID；关联 MesWmOutsourceIssueDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存ID',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '发料数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次ID',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 外协发料单行 DO';

-- Table structure for mes_wm_outsource_receipt
DROP TABLE IF EXISTS `mes_wm_outsource_receipt`;
CREATE TABLE `mes_wm_outsource_receipt` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '入库单编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '入库单名称',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '外协工单编号；关联 cn.iocoder.yudao.module.mes.dal.dataobject.pro.workorder.MesProWorkOrderDO#getId()',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 MesMdVendorDO#getId()',
  `receipt_date` datetime NULL DEFAULT NULL COMMENT '入库日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_OUTSOURCE_RECEIPT_STATUS；枚举 MesWmOutsourceReceiptStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 外协入库单 DO';

-- Table structure for mes_wm_outsource_receipt_detail
DROP TABLE IF EXISTS `mes_wm_outsource_receipt_detail`;
CREATE TABLE `mes_wm_outsource_receipt_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `line_id` bigint NULL DEFAULT NULL COMMENT '入库单行编号；关联 MesWmOutsourceReceiptLineDO#getId()',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '入库单编号；关联 MesWmOutsourceReceiptDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '上架数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；DONE @芋艿：保留。待 mes_wm_batch 模块迁移后补充 @link 关联（AI 未修复原因：标注为后续处理，需人工介入）',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 外协入库明细 DO';

-- Table structure for mes_wm_outsource_receipt_line
DROP TABLE IF EXISTS `mes_wm_outsource_receipt_line`;
CREATE TABLE `mes_wm_outsource_receipt_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '入库单编号；关联 MesWmOutsourceReceiptDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '入库数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；关联 MesWmBatchDO#getCode()',
  `production_date` datetime NULL DEFAULT NULL COMMENT '生产日期',
  `expire_date` datetime NULL DEFAULT NULL COMMENT '有效期',
  `lot_number` varchar(255) NULL DEFAULT NULL COMMENT '生产批号',
  `remark` text NULL COMMENT '备注',
  `iqc_id` bigint NULL DEFAULT NULL COMMENT '来料检验单编号；关联 MesQcIqcDO#getId()',
  `iqc_check_flag` bit(1) NULL DEFAULT NULL COMMENT '是否需要质检',
  `quality_status` int NULL DEFAULT NULL COMMENT '质量状态；字典 DictTypeConstants#MES_WM_QUALITY_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmQualityStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 外协入库单行 DO';

-- Table structure for mes_wm_package
DROP TABLE IF EXISTS `mes_wm_package`;
CREATE TABLE `mes_wm_package` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '装箱单编号',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父箱 ID',
  `package_date` datetime NULL DEFAULT NULL COMMENT '装箱日期',
  `sales_order_code` varchar(64) NULL DEFAULT NULL COMMENT '销售订单编号',
  `invoice_code` varchar(64) NULL DEFAULT NULL COMMENT '发票编号',
  `client_id` bigint NULL DEFAULT NULL COMMENT '客户 ID；关联 MesMdClientDO#getId()',
  `length` decimal(24,6) NULL DEFAULT NULL COMMENT '箱长度',
  `width` decimal(24,6) NULL DEFAULT NULL COMMENT '箱宽度',
  `height` decimal(24,6) NULL DEFAULT NULL COMMENT '箱高度',
  `size_unit_id` bigint NULL DEFAULT NULL COMMENT '尺寸单位 ID；关联 MesMdUnitMeasureDO#getId()',
  `net_weight` decimal(24,6) NULL DEFAULT NULL COMMENT '净重',
  `gross_weight` decimal(24,6) NULL DEFAULT NULL COMMENT '毛重',
  `weight_unit_id` bigint NULL DEFAULT NULL COMMENT '重量单位 ID；关联 MesMdUnitMeasureDO#getId()',
  `inspector_user_id` bigint NULL DEFAULT NULL COMMENT '检查员用户 ID；关联 AdminUserDO 的 id',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_PACKAGE_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmPackageStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 装箱单 DO';

-- Table structure for mes_wm_package_line
DROP TABLE IF EXISTS `mes_wm_package_line`;
CREATE TABLE `mes_wm_package_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `package_id` bigint NULL DEFAULT NULL COMMENT '装箱单 ID；关联 MesWmPackageDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录 ID',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '装箱数量',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单 ID；关联 MesProWorkOrderDO#getId()',
  `expire_date` datetime NULL DEFAULT NULL COMMENT '有效期',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 装箱明细 DO';

-- Table structure for mes_wm_product_issue
DROP TABLE IF EXISTS `mes_wm_product_issue`;
CREATE TABLE `mes_wm_product_issue` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '领料单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '领料单名称',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站 ID；关联 MesMdWorkstationDO#getId()',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单 ID；关联 MesProWorkOrderDO#getId()',
  `task_id` bigint NULL DEFAULT NULL COMMENT '生产任务 ID；关联 MesProTaskDO#getId()',
  `issue_date` datetime NULL DEFAULT NULL COMMENT '领料日期',
  `required_time` datetime NULL DEFAULT NULL COMMENT '需求时间',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_PRODUCT_ISSUE_STATUS；枚举 MesWmProductIssueStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 领料出库单 DO';

-- Table structure for mes_wm_product_issue_detail
DROP TABLE IF EXISTS `mes_wm_product_issue_detail`;
CREATE TABLE `mes_wm_product_issue_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `issue_id` bigint NULL DEFAULT NULL COMMENT '领料单ID；关联 MesWmProductIssueDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '行ID；关联 MesWmProductIssueLineDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录ID；关联 MesWmMaterialStockDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '领料数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次ID',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位ID；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 领料出库明细 DO';

-- Table structure for mes_wm_product_issue_line
DROP TABLE IF EXISTS `mes_wm_product_issue_line`;
CREATE TABLE `mes_wm_product_issue_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `issue_id` bigint NULL DEFAULT NULL COMMENT '领料单 ID；关联 MesWmProductIssueDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '领料数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 领料出库单行 DO';

-- Table structure for mes_wm_product_produce
DROP TABLE IF EXISTS `mes_wm_product_produce`;
CREATE TABLE `mes_wm_product_produce` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单 ID；关联 MesProWorkOrderDO#getId()',
  `feedback_id` bigint NULL DEFAULT NULL COMMENT '报工记录 ID；关联 MesProFeedbackDO#getId()',
  `task_id` bigint NULL DEFAULT NULL COMMENT '生产任务 ID；关联 MesProTaskDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站 ID；关联 MesMdWorkstationDO#getId()',
  `process_id` bigint NULL DEFAULT NULL COMMENT '工序 ID；关联 MesProProcessDO#getId()',
  `produce_date` datetime NULL DEFAULT NULL COMMENT '生产日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_PRODUCT_PRODUCE_STATUS；枚举 MesWmProductProduceStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产入库单 DO';

-- Table structure for mes_wm_product_produce_detail
DROP TABLE IF EXISTS `mes_wm_product_produce_detail`;
CREATE TABLE `mes_wm_product_produce_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `produce_id` bigint NULL DEFAULT NULL COMMENT '入库单 ID；关联 MesWmProductProduceDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '行 ID；关联 MesWmProductProduceLineDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '入库数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库 ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区 ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位 ID；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产入库明细 DO';

-- Table structure for mes_wm_product_produce_line
DROP TABLE IF EXISTS `mes_wm_product_produce_line`;
CREATE TABLE `mes_wm_product_produce_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `produce_id` bigint NULL DEFAULT NULL COMMENT '入库单 ID；关联 MesWmProductProduceDO#getId()',
  `feedback_id` bigint NULL DEFAULT NULL COMMENT '报工记录 ID；关联 MesProFeedbackDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '入库数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `expire_date` datetime NULL DEFAULT NULL COMMENT '过期日期',
  `lot_number` varchar(255) NULL DEFAULT NULL COMMENT '生产批号',
  `quality_status` int NULL DEFAULT NULL COMMENT '质量状态；字典 DictTypeConstants#MES_WM_QUALITY_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmQualityStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产入库单行 DO';

-- Table structure for mes_wm_product_receipt
DROP TABLE IF EXISTS `mes_wm_product_receipt`;
CREATE TABLE `mes_wm_product_receipt` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '收货单编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '收货单名称',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '产品物料编号；关联 MesMdItemDO#getId()',
  `receipt_date` datetime NULL DEFAULT NULL COMMENT '收货日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_PRODUCT_RECEIPT_STATUS；枚举 MesWmProductReceiptStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 产品收货（入库）单 DO';

-- Table structure for mes_wm_product_receipt_detail
DROP TABLE IF EXISTS `mes_wm_product_receipt_detail`;
CREATE TABLE `mes_wm_product_receipt_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `line_id` bigint NULL DEFAULT NULL COMMENT '收货单行编号；关联 MesWmProductReceiptLineDO#getId()',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '收货单编号；关联 MesWmProductReceiptDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '上架数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 产品收货（入库）单明细 DO';

-- Table structure for mes_wm_product_receipt_line
DROP TABLE IF EXISTS `mes_wm_product_receipt_line`;
CREATE TABLE `mes_wm_product_receipt_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `receipt_id` bigint NULL DEFAULT NULL COMMENT '收货单编号；关联 MesWmProductReceiptDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存物资记录编号；关联 cn.iocoder.yudao.module.mes.dal.dataobject.wm.materialstock.MesWmMaterialStockDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '收货数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；关联 MesWmBatchDO#getCode()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 产品收货（入库）单行 DO';

-- Table structure for mes_wm_product_sales
DROP TABLE IF EXISTS `mes_wm_product_sales`;
CREATE TABLE `mes_wm_product_sales` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '出库单号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '出库单名称',
  `client_id` bigint NULL DEFAULT NULL COMMENT '客户ID；关联 MesMdClientDO#getId()',
  `sales_order_code` varchar(64) NULL DEFAULT NULL COMMENT '销售订单号',
  `notice_id` bigint NULL DEFAULT NULL COMMENT '发货通知单 ID；关联 MesWmSalesNoticeDO#getId()',
  `sales_date` datetime NULL DEFAULT NULL COMMENT '出库日期',
  `contact_name` varchar(255) NULL DEFAULT NULL COMMENT '联系人',
  `contact_telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系电话',
  `contact_address` varchar(255) NULL DEFAULT NULL COMMENT '收货地址',
  `carrier` varchar(255) NULL DEFAULT NULL COMMENT '承运商',
  `shipping_number` varchar(255) NULL DEFAULT NULL COMMENT '运输单号',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_PRODUCT_SALES_STATUS；枚举 MesWmProductSalesStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 销售出库单 DO';

-- Table structure for mes_wm_product_sales_detail
DROP TABLE IF EXISTS `mes_wm_product_sales_detail`;
CREATE TABLE `mes_wm_product_sales_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `line_id` bigint NULL DEFAULT NULL COMMENT '出库单行ID；关联 MesWmProductSalesLineDO#getId()',
  `sales_id` bigint NULL DEFAULT NULL COMMENT '出库单ID；关联 MesWmProductSalesDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '拣货数量',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录ID；关联 MesWmMaterialStockDO#getId()',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；关联 MesWmBatchDO#getCode()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位ID；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 销售出库明细 DO';

-- Table structure for mes_wm_product_sales_line
DROP TABLE IF EXISTS `mes_wm_product_sales_line`;
CREATE TABLE `mes_wm_product_sales_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `sales_id` bigint NULL DEFAULT NULL COMMENT '出库单ID；关联 MesWmProductSalesDO#getId()',
  `notice_line_id` bigint NULL DEFAULT NULL COMMENT '发货通知单行ID；关联 MesWmSalesNoticeLineDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '出库数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；关联 MesWmBatchDO#getCode()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录ID；关联 MesWmMaterialStockDO#getId()',
  `oqc_check_flag` bit(1) NULL DEFAULT NULL COMMENT '是否出厂检验',
  `oqc_id` bigint NULL DEFAULT NULL COMMENT '出厂检验单 ID；关联 MesQcOqcDO#getId()',
  `quality_status` int NULL DEFAULT NULL COMMENT '质量状态；字典 DictTypeConstants#MES_WM_QUALITY_STATUS；枚举 MesWmQualityStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 销售出库单行 DO';

-- Table structure for mes_wm_return_issue
DROP TABLE IF EXISTS `mes_wm_return_issue`;
CREATE TABLE `mes_wm_return_issue` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '退料单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '退料单名称',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单 ID；关联 MesProWorkOrderDO#getId()',
  `workstation_id` bigint NULL DEFAULT NULL COMMENT '工作站 ID；关联 MesMdWorkstationDO#getId()',
  `type` int NULL DEFAULT NULL COMMENT '退料类型；字典 DictTypeConstants#MES_WM_RETURN_ISSUE_TYPE；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmReturnIssueTypeEnum',
  `return_date` datetime NULL DEFAULT NULL COMMENT '退料日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_RETURN_ISSUE_STATUS；枚举 MesWmReturnIssueStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产退料单 DO';

-- Table structure for mes_wm_return_issue_detail
DROP TABLE IF EXISTS `mes_wm_return_issue_detail`;
CREATE TABLE `mes_wm_return_issue_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `issue_id` bigint NULL DEFAULT NULL COMMENT '退料单 ID；关联 MesWmReturnIssueDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '行 ID；关联 MesWmReturnIssueLineDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录 ID；关联 MesWmMaterialStockDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '退料数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库 ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区 ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位 ID；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产退料明细 DO';

-- Table structure for mes_wm_return_issue_line
DROP TABLE IF EXISTS `mes_wm_return_issue_line`;
CREATE TABLE `mes_wm_return_issue_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `issue_id` bigint NULL DEFAULT NULL COMMENT '退料单 ID；关联 MesWmReturnIssueDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录 ID；关联 MesWmMaterialStockDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '退料数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次编码；关联 MesWmBatchDO#getCode()',
  `rqc_id` bigint NULL DEFAULT NULL COMMENT '退货检验单 ID；关联 MesQcRqcDO#getId()',
  `rqc_check_flag` bit(1) NULL DEFAULT NULL COMMENT '是否需要质检',
  `quality_status` int NULL DEFAULT NULL COMMENT '质量状态；字典 DictTypeConstants#MES_WM_QUALITY_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmQualityStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 生产退料单行 DO';

-- Table structure for mes_wm_return_sales
DROP TABLE IF EXISTS `mes_wm_return_sales`;
CREATE TABLE `mes_wm_return_sales` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '退货单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '退货单名称',
  `sales_order_code` varchar(64) NULL DEFAULT NULL COMMENT '销售订单编号',
  `client_id` bigint NULL DEFAULT NULL COMMENT '客户 ID；关联 MesMdClientDO#getId()',
  `return_date` datetime NULL DEFAULT NULL COMMENT '退货日期',
  `return_reason` varchar(255) NULL DEFAULT NULL COMMENT '退货原因',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_RETURN_SALES_STATUS；枚举 MesWmReturnSalesStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 销售退货单 DO';

-- Table structure for mes_wm_return_sales_detail
DROP TABLE IF EXISTS `mes_wm_return_sales_detail`;
CREATE TABLE `mes_wm_return_sales_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `return_id` bigint NULL DEFAULT NULL COMMENT '退货单 ID；关联 MesWmReturnSalesDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '行 ID；关联 MesWmReturnSalesLineDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库 ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区 ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位 ID；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 销售退货明细 DO';

-- Table structure for mes_wm_return_sales_line
DROP TABLE IF EXISTS `mes_wm_return_sales_line`;
CREATE TABLE `mes_wm_return_sales_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `return_id` bigint NULL DEFAULT NULL COMMENT '退货单 ID；关联 MesWmReturnSalesDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '退货数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `rqc_id` bigint NULL DEFAULT NULL COMMENT '退货检验单 ID',
  `rqc_check_flag` bit(1) NULL DEFAULT NULL COMMENT '是否需要质检',
  `quality_status` int NULL DEFAULT NULL COMMENT '质量状态；字典 DictTypeConstants#MES_WM_QUALITY_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmQualityStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 销售退货单行 DO';

-- Table structure for mes_wm_return_vendor
DROP TABLE IF EXISTS `mes_wm_return_vendor`;
CREATE TABLE `mes_wm_return_vendor` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '退货单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '退货单名称',
  `purchase_order_code` varchar(64) NULL DEFAULT NULL COMMENT '采购订单编号',
  `vendor_id` bigint NULL DEFAULT NULL COMMENT '供应商 ID；关联 MesMdVendorDO#getId()',
  `return_date` datetime NULL DEFAULT NULL COMMENT '退货日期',
  `return_reason` varchar(255) NULL DEFAULT NULL COMMENT '退货原因',
  `transport_code` varchar(64) NULL DEFAULT NULL COMMENT '物流单号',
  `transport_telephone` varchar(32) NULL DEFAULT NULL COMMENT '物流联系电话',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_RETURN_VENDOR_STATUS；枚举 MesWmReturnVendorStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 供应商退货单 DO';

-- Table structure for mes_wm_return_vendor_detail
DROP TABLE IF EXISTS `mes_wm_return_vendor_detail`;
CREATE TABLE `mes_wm_return_vendor_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `return_id` bigint NULL DEFAULT NULL COMMENT '退货单 ID；关联 MesWmReturnVendorDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '行 ID；关联 MesWmReturnVendorLineDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录 ID；关联 MesWmMaterialStockDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '退货数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库 ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区 ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位 ID；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 供应商退货明细 DO';

-- Table structure for mes_wm_return_vendor_line
DROP TABLE IF EXISTS `mes_wm_return_vendor_line`;
CREATE TABLE `mes_wm_return_vendor_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `return_id` bigint NULL DEFAULT NULL COMMENT '退货单 ID；关联 MesWmReturnVendorDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '退货数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；关联 MesWmBatchDO#getCode()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 供应商退货单行 DO';

-- Table structure for mes_wm_sales_notice
DROP TABLE IF EXISTS `mes_wm_sales_notice`;
CREATE TABLE `mes_wm_sales_notice` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '通知单编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '通知单名称',
  `sales_order_code` varchar(64) NULL DEFAULT NULL COMMENT '销售订单编号',
  `client_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 MesMdClientDO#getId()',
  `sales_date` datetime NULL DEFAULT NULL COMMENT '发货日期',
  `recipient_name` varchar(255) NULL DEFAULT NULL COMMENT '收货人',
  `recipient_telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系方式',
  `recipient_address` varchar(255) NULL DEFAULT NULL COMMENT '收货地址',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_SALES_NOTICE_STATUS；枚举 cn.iocoder.yudao.module.mes.enums.wm.MesWmSalesNoticeStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 发货通知单 DO';

-- Table structure for mes_wm_sales_notice_line
DROP TABLE IF EXISTS `mes_wm_sales_notice_line`;
CREATE TABLE `mes_wm_sales_notice_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `notice_id` bigint NULL DEFAULT NULL COMMENT '发货通知单编号；关联 MesWmSalesNoticeDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；关联 MesWmBatchDO#getCode()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '发货数量',
  `oqc_check_flag` bit(1) NULL DEFAULT NULL COMMENT '是否检验',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 发货通知单行 DO';

-- Table structure for mes_wm_sn
DROP TABLE IF EXISTS `mes_wm_sn`;
CREATE TABLE `mes_wm_sn` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `uuid` varchar(255) NULL DEFAULT NULL COMMENT '批次 UUID（用于标记同一批次生成的 SN 码）',
  `code` varchar(64) NULL DEFAULT NULL COMMENT 'SN 码（唯一）',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号',
  `work_order_id` bigint NULL DEFAULT NULL COMMENT '生产工单编号；关联 MesProWorkOrderDO#getId()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES SN 码 DO';

-- Table structure for mes_wm_stock_taking_plan
DROP TABLE IF EXISTS `mes_wm_stock_taking_plan`;
CREATE TABLE `mes_wm_stock_taking_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '方案编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '方案名称',
  `type` int NULL DEFAULT NULL COMMENT '盘点类型；字典 DictTypeConstants#MES_WM_STOCK_TAKING_TYPE；枚举 MesWmStockTakingTypeEnum',
  `start_time` datetime NULL DEFAULT NULL COMMENT '计划开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '计划结束时间',
  `blind_flag` bit(1) NULL DEFAULT NULL COMMENT '是否盲盘',
  `frozen` bit(1) NULL DEFAULT NULL COMMENT '是否冻结库存',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 盘点方案 DO';

-- Table structure for mes_wm_stock_taking_plan_param
DROP TABLE IF EXISTS `mes_wm_stock_taking_plan_param`;
CREATE TABLE `mes_wm_stock_taking_plan_param` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '盘点方案编号；关联 MesWmStockTakingPlanDO#getId()',
  `type` int NULL DEFAULT NULL COMMENT '参数值类型；字典 DictTypeConstants#MES_WM_STOCK_TAKING_PLAN_PARAM_TYPE；枚举 MesWmStockTakingPlanParamTypeEnum',
  `value_id` bigint NULL DEFAULT NULL COMMENT '参数值编号，例如仓库、库区、库位、物料、批次的主键 ID',
  `value_code` varchar(64) NULL DEFAULT NULL COMMENT '参数值编码，例如仓库编码、库区编码、库位编码、物料编码、批次编码',
  `value_name` varchar(255) NULL DEFAULT NULL COMMENT '参数值名称，例如仓库名称、库区名称、库位名称、物料名称、批次名称',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 盘点方案参数 DO';

-- Table structure for mes_wm_stock_taking_task
DROP TABLE IF EXISTS `mes_wm_stock_taking_task`;
CREATE TABLE `mes_wm_stock_taking_task` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '任务编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '任务名称',
  `taking_date` datetime NULL DEFAULT NULL COMMENT '盘点日期',
  `type` int NULL DEFAULT NULL COMMENT '盘点类型；字典 DictTypeConstants#MES_WM_STOCK_TAKING_TYPE；枚举 MesWmStockTakingTypeEnum',
  `user_id` bigint NULL DEFAULT NULL COMMENT '盘点人编号；关联 AdminUserDO 的 id 字段',
  `plan_id` bigint NULL DEFAULT NULL COMMENT '盘点计划编号；关联 MesWmStockTakingPlanDO#getId()',
  `blind_flag` bit(1) NULL DEFAULT NULL COMMENT '是否盲盘',
  `frozen` bit(1) NULL DEFAULT NULL COMMENT '是否冻结库存',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `status` int NULL DEFAULT NULL COMMENT '任务状态；字典 DictTypeConstants#MES_WM_STOCK_TAKING_TASK_STATUS；枚举 MesWmStockTakingTaskStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 盘点任务 DO';

-- Table structure for mes_wm_stock_taking_task_line
DROP TABLE IF EXISTS `mes_wm_stock_taking_task_line`;
CREATE TABLE `mes_wm_stock_taking_task_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `task_id` bigint NULL DEFAULT NULL COMMENT '盘点任务编号；关联 MesWmStockTakingTaskDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存编号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次编码',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '在库数量',
  `taking_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '盘点数量',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseLocationDO#getId()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 盘点任务行 DO';

-- Table structure for mes_wm_stock_taking_task_result
DROP TABLE IF EXISTS `mes_wm_stock_taking_task_result`;
CREATE TABLE `mes_wm_stock_taking_task_result` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `task_id` bigint NULL DEFAULT NULL COMMENT '盘点任务编号；关联 MesWmStockTakingTaskDO#getId()',
  `line_id` bigint NULL DEFAULT NULL COMMENT '盘点任务行编号；关联 MesWmStockTakingTaskLineDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存编号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次编码',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库位编号；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseAreaDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '在库数量',
  `taking_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '盘点数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 盘点结果 DO';

-- Table structure for mes_wm_transaction
DROP TABLE IF EXISTS `mes_wm_transaction`;
CREATE TABLE `mes_wm_transaction` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `type` int NULL DEFAULT NULL COMMENT '事务类型；字典 DictTypeConstants#MES_WM_TRANSACTION_TYPE；枚举 MesWmTransactionTypeEnum',
  `biz_type` int NULL DEFAULT NULL COMMENT '业务类型；对应 MesBizTypeConstants 中的常量',
  `biz_id` bigint NULL DEFAULT NULL COMMENT '来源业务主单 ID',
  `biz_code` varchar(64) NULL DEFAULT NULL COMMENT '来源业务单号',
  `biz_line_id` bigint NULL DEFAULT NULL COMMENT '来源业务行 ID',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录 ID；关联 MesWmMaterialStockDO#getId()',
  `related_transaction_id` bigint NULL DEFAULT NULL COMMENT '关联的事务 ID；关联 #getId()，用于调拨等成对流水关联',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料 ID；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '本次变动数量；正数=入库，负数=出库',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次 ID；关联 MesWmBatchDO#getId()',
  `batch_code` varchar(64) NULL DEFAULT NULL COMMENT '批次号；关联 MesWmBatchDO#getCode()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库 ID；关联 MesWmWarehouseDO#getId()',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区 ID；关联 MesWmWarehouseLocationDO#getId()',
  `area_id` bigint NULL DEFAULT NULL COMMENT '库位 ID；关联 MesWmWarehouseAreaDO#getId()',
  `transaction_time` datetime NULL DEFAULT NULL COMMENT '事务发生时间',
  `erp_time` datetime NULL DEFAULT NULL COMMENT 'ERP 账期',
  `receipt_time` datetime NULL DEFAULT NULL COMMENT '入库时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 库存事务流水 DO；记录每一笔库存增减事件，系统自动生成，只读查询，不允许人工维护。';

-- Table structure for mes_wm_transfer
DROP TABLE IF EXISTS `mes_wm_transfer`;
CREATE TABLE `mes_wm_transfer` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '转移单编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '转移单名称',
  `type` int NULL DEFAULT NULL COMMENT '转移单类型；字典 DictTypeConstants#MES_WM_TRANSFER_TYPE；枚举 MesWmTransferTypeEnum',
  `delivery_flag` bit(1) NULL DEFAULT NULL COMMENT '是否配送',
  `recipient_name` varchar(255) NULL DEFAULT NULL COMMENT '收货人',
  `recipient_telephone` varchar(32) NULL DEFAULT NULL COMMENT '联系方式',
  `destination_address` varchar(255) NULL DEFAULT NULL COMMENT '目的地',
  `carrier` varchar(255) NULL DEFAULT NULL COMMENT '承运商',
  `shipping_number` varchar(255) NULL DEFAULT NULL COMMENT '运输单号',
  `confirm_flag` bit(1) NULL DEFAULT NULL COMMENT '是否已确认',
  `transfer_date` datetime NULL DEFAULT NULL COMMENT '转移日期',
  `status` int NULL DEFAULT NULL COMMENT '状态；字典 DictTypeConstants#MES_WM_TRANSFER_STATUS；枚举 MesWmTransferStatusEnum',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 转移单 DO';

-- Table structure for mes_wm_transfer_detail
DROP TABLE IF EXISTS `mes_wm_transfer_detail`;
CREATE TABLE `mes_wm_transfer_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `line_id` bigint NULL DEFAULT NULL COMMENT '转移单行编号；关联 MesWmTransferLineDO#getId()',
  `transfer_id` bigint NULL DEFAULT NULL COMMENT '转移单编号；关联 MesWmTransferDO#getId()',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '上架数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号',
  `to_warehouse_id` bigint NULL DEFAULT NULL COMMENT '移入仓库编号；关联 MesWmWarehouseDO#getId()',
  `to_location_id` bigint NULL DEFAULT NULL COMMENT '移入库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `to_area_id` bigint NULL DEFAULT NULL COMMENT '移入库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 调拨明细 DO';

-- Table structure for mes_wm_transfer_line
DROP TABLE IF EXISTS `mes_wm_transfer_line`;
CREATE TABLE `mes_wm_transfer_line` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `transfer_id` bigint NULL DEFAULT NULL COMMENT '转移单编号；关联 MesWmTransferDO#getId()',
  `material_stock_id` bigint NULL DEFAULT NULL COMMENT '库存记录编号',
  `item_id` bigint NULL DEFAULT NULL COMMENT '物料编号；关联 MesMdItemDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '转移数量',
  `batch_id` bigint NULL DEFAULT NULL COMMENT '批次编号',
  `from_warehouse_id` bigint NULL DEFAULT NULL COMMENT '移出仓库编号；关联 MesWmWarehouseDO#getId()',
  `from_location_id` bigint NULL DEFAULT NULL COMMENT '移出库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `from_area_id` bigint NULL DEFAULT NULL COMMENT '移出库位编号；关联 MesWmWarehouseAreaDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 转移单行 DO';

-- Table structure for mes_wm_warehouse
DROP TABLE IF EXISTS `mes_wm_warehouse`;
CREATE TABLE `mes_wm_warehouse` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '仓库编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '仓库名称',
  `address` varchar(255) NULL DEFAULT NULL COMMENT '仓库地址',
  `area` decimal(24,6) NULL DEFAULT NULL COMMENT '面积',
  `charge_user_id` bigint NULL DEFAULT NULL COMMENT '负责人用户编号；关联 system_users 表的 id 字段',
  `frozen` bit(1) NULL DEFAULT NULL COMMENT '是否冻结',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 仓库 DO';

-- Table structure for mes_wm_warehouse_area
DROP TABLE IF EXISTS `mes_wm_warehouse_area`;
CREATE TABLE `mes_wm_warehouse_area` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '库位编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '库位名称',
  `location_id` bigint NULL DEFAULT NULL COMMENT '库区编号；关联 MesWmWarehouseLocationDO#getId()',
  `area` decimal(24,6) NULL DEFAULT NULL COMMENT '面积',
  `max_load` decimal(24,6) NULL DEFAULT NULL COMMENT '最大载重',
  `position_x` int NULL DEFAULT NULL COMMENT '位置 X',
  `position_y` int NULL DEFAULT NULL COMMENT '位置 Y',
  `position_z` int NULL DEFAULT NULL COMMENT '位置 Z',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 cn.iocoder.yudao.framework.common.enums.CommonStatusEnum',
  `frozen` bit(1) NULL DEFAULT NULL COMMENT '是否冻结',
  `allow_item_mixing` bit(1) NULL DEFAULT NULL COMMENT '是否允许物料混放',
  `allow_batch_mixing` bit(1) NULL DEFAULT NULL COMMENT '是否允许批次混放',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 库位 DO';

-- Table structure for mes_wm_warehouse_location
DROP TABLE IF EXISTS `mes_wm_warehouse_location`;
CREATE TABLE `mes_wm_warehouse_location` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '库区编码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '库区名称',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 MesWmWarehouseDO#getId()',
  `area` decimal(24,6) NULL DEFAULT NULL COMMENT '面积',
  `frozen` bit(1) NULL DEFAULT NULL COMMENT '是否冻结',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='MES 库区 DO';

-- ----------------------------
-- WMS yudao-module-wms
-- ----------------------------

-- Table structure for wms_check_order
DROP TABLE IF EXISTS `wms_check_order`;
CREATE TABLE `wms_check_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '盘库单号',
  `order_time` datetime NULL DEFAULT NULL COMMENT '单据日期',
  `status` int NULL DEFAULT NULL COMMENT '盘库状态；字典 DictTypeConstants#ORDER_STATUS',
  `remark` text NULL COMMENT '备注',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 WmsWarehouseDO#getId()',
  `total_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '盈亏数量（实盘数量 - 账面数量）',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总金额（账面数量 * 单价）',
  `actual_price` decimal(24,6) NULL DEFAULT NULL COMMENT '实际金额（实盘数量 * 单价）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 盘库单 DO';

-- Table structure for wms_check_order_detail
DROP TABLE IF EXISTS `wms_check_order_detail`;
CREATE TABLE `wms_check_order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `order_id` bigint NULL DEFAULT NULL COMMENT '盘库单编号；关联 WmsCheckOrderDO#getId()',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 WmsItemSkuDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 WmsWarehouseDO#getId()',
  `inventory_id` bigint NULL DEFAULT NULL COMMENT '库存编号；关联 WmsInventoryDO#getId()',
  `receipt_time` datetime NULL DEFAULT NULL COMMENT '入库时间',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '账面数量',
  `check_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '实盘数量',
  `price` decimal(24,6) NULL DEFAULT NULL COMMENT '单价',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 盘库单明细 DO';

-- Table structure for wms_inventory
DROP TABLE IF EXISTS `wms_inventory`;
CREATE TABLE `wms_inventory` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 WmsItemSkuDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 WmsWarehouseDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '库存数量',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 库存 DO';

-- Table structure for wms_inventory_history
DROP TABLE IF EXISTS `wms_inventory_history`;
CREATE TABLE `wms_inventory_history` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 WmsWarehouseDO#getId()',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 WmsItemSkuDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '库存变化数量',
  `before_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '变化前库存数量',
  `after_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '变化后库存数量',
  `price` decimal(24,6) NULL DEFAULT NULL COMMENT '单价',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '库存变化金额',
  `remark` text NULL COMMENT '备注',
  `order_id` bigint NULL DEFAULT NULL COMMENT '单据编号',
  `order_no` varchar(64) NULL DEFAULT NULL COMMENT '单据号',
  `order_type` int NULL DEFAULT NULL COMMENT '单据类型；枚举 WmsOrderTypeEnum#getType()',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 库存流水 DO';

-- Table structure for wms_item
DROP TABLE IF EXISTS `wms_item`;
CREATE TABLE `wms_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '商品编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '商品名称',
  `unit` varchar(255) NULL DEFAULT NULL COMMENT '单位',
  `category_id` bigint NULL DEFAULT NULL COMMENT '商品分类编号；关联 WmsItemCategoryDO#getId()',
  `brand_id` bigint NULL DEFAULT NULL COMMENT '商品品牌编号；关联 WmsItemBrandDO#getId()',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 商品 DO';

-- Table structure for wms_item_brand
DROP TABLE IF EXISTS `wms_item_brand`;
CREATE TABLE `wms_item_brand` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '品牌编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '品牌名称',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 商品品牌 DO';

-- Table structure for wms_item_category
DROP TABLE IF EXISTS `wms_item_category`;
CREATE TABLE `wms_item_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父级编号；关联 #id',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '分类编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '分类名称',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `status` int NULL DEFAULT NULL COMMENT '状态；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 商品分类 DO';

-- Table structure for wms_item_sku
DROP TABLE IF EXISTS `wms_item_sku`;
CREATE TABLE `wms_item_sku` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '规格名称',
  `item_id` bigint NULL DEFAULT NULL COMMENT '商品编号；关联 WmsItemDO#getId()',
  `bar_code` varchar(64) NULL DEFAULT NULL COMMENT '条码',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '规格编号',
  `length` decimal(24,6) NULL DEFAULT NULL COMMENT '长，单位 cm',
  `width` decimal(24,6) NULL DEFAULT NULL COMMENT '宽，单位 cm',
  `height` decimal(24,6) NULL DEFAULT NULL COMMENT '高，单位 cm',
  `gross_weight` decimal(24,6) NULL DEFAULT NULL COMMENT '毛重，单位 kg',
  `net_weight` decimal(24,6) NULL DEFAULT NULL COMMENT '净重，单位 kg',
  `cost_price` decimal(24,6) NULL DEFAULT NULL COMMENT '成本价，单位元',
  `selling_price` decimal(24,6) NULL DEFAULT NULL COMMENT '销售价，单位元',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 商品 SKU DO';

-- Table structure for wms_merchant
DROP TABLE IF EXISTS `wms_merchant`;
CREATE TABLE `wms_merchant` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '往来企业编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '往来企业名称',
  `type` int NULL DEFAULT NULL COMMENT '往来企业类型；枚举 WmsMerchantTypeEnum',
  `level` varchar(255) NULL DEFAULT NULL COMMENT '级别',
  `bank_name` varchar(255) NULL DEFAULT NULL COMMENT '开户行',
  `bank_account` varchar(255) NULL DEFAULT NULL COMMENT '银行账户',
  `address` varchar(255) NULL DEFAULT NULL COMMENT '地址',
  `mobile` varchar(32) NULL DEFAULT NULL COMMENT '手机号',
  `telephone` varchar(32) NULL DEFAULT NULL COMMENT '座机号',
  `contact` varchar(255) NULL DEFAULT NULL COMMENT '联系人',
  `email` varchar(128) NULL DEFAULT NULL COMMENT 'Email',
  `remark` text NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 往来企业 DO';

-- Table structure for wms_movement_order
DROP TABLE IF EXISTS `wms_movement_order`;
CREATE TABLE `wms_movement_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '移库单号',
  `order_time` datetime NULL DEFAULT NULL COMMENT '单据日期',
  `status` int NULL DEFAULT NULL COMMENT '移库状态；字典 DictTypeConstants#ORDER_STATUS',
  `remark` text NULL COMMENT '备注',
  `source_warehouse_id` bigint NULL DEFAULT NULL COMMENT '来源仓库编号；关联 WmsWarehouseDO#getId()',
  `target_warehouse_id` bigint NULL DEFAULT NULL COMMENT '目标仓库编号；关联 WmsWarehouseDO#getId()',
  `total_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '总数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总金额',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 移库单 DO';

-- Table structure for wms_movement_order_detail
DROP TABLE IF EXISTS `wms_movement_order_detail`;
CREATE TABLE `wms_movement_order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `order_id` bigint NULL DEFAULT NULL COMMENT '移库单编号；关联 WmsMovementOrderDO#getId()',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 WmsItemSkuDO#getId()',
  `source_warehouse_id` bigint NULL DEFAULT NULL COMMENT '来源仓库编号；关联 WmsWarehouseDO#getId()',
  `target_warehouse_id` bigint NULL DEFAULT NULL COMMENT '目标仓库编号；关联 WmsWarehouseDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '移库数量',
  `price` decimal(24,6) NULL DEFAULT NULL COMMENT '单价',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '行金额（数量 * 单价）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 移库单明细 DO';

-- Table structure for wms_receipt_order
DROP TABLE IF EXISTS `wms_receipt_order`;
CREATE TABLE `wms_receipt_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '入库单号',
  `type` int NULL DEFAULT NULL COMMENT '入库类型；枚举 WmsReceiptOrderTypeEnum；字典 DictTypeConstants#RECEIPT_ORDER_TYPE',
  `order_time` datetime NULL DEFAULT NULL COMMENT '单据日期',
  `status` int NULL DEFAULT NULL COMMENT '入库状态；字典 DictTypeConstants#ORDER_STATUS',
  `biz_order_no` varchar(64) NULL DEFAULT NULL COMMENT '业务订单号',
  `merchant_id` bigint NULL DEFAULT NULL COMMENT '供应商编号；关联 WmsMerchantDO#getId()',
  `remark` text NULL COMMENT '备注',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 WmsWarehouseDO#getId()',
  `total_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '总数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总金额',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 入库单 DO';

-- Table structure for wms_receipt_order_detail
DROP TABLE IF EXISTS `wms_receipt_order_detail`;
CREATE TABLE `wms_receipt_order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `order_id` bigint NULL DEFAULT NULL COMMENT '入库单编号；关联 WmsReceiptOrderDO#getId()',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 WmsItemSkuDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 WmsWarehouseDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '入库数量',
  `price` decimal(24,6) NULL DEFAULT NULL COMMENT '单价',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '行金额（数量 * 单价）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 入库单明细 DO';

-- Table structure for wms_shipment_order
DROP TABLE IF EXISTS `wms_shipment_order`;
CREATE TABLE `wms_shipment_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `no` varchar(64) NULL DEFAULT NULL COMMENT '出库单号',
  `type` int NULL DEFAULT NULL COMMENT '出库类型；枚举 WmsShipmentOrderTypeEnum；字典 DictTypeConstants#SHIPMENT_ORDER_TYPE',
  `order_time` datetime NULL DEFAULT NULL COMMENT '单据日期',
  `status` int NULL DEFAULT NULL COMMENT '出库状态；字典 DictTypeConstants#ORDER_STATUS',
  `biz_order_no` varchar(64) NULL DEFAULT NULL COMMENT '业务订单号',
  `merchant_id` bigint NULL DEFAULT NULL COMMENT '客户编号；关联 WmsMerchantDO#getId()',
  `remark` text NULL COMMENT '备注',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 WmsWarehouseDO#getId()',
  `total_quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '总数量',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '总金额',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 出库单 DO';

-- Table structure for wms_shipment_order_detail
DROP TABLE IF EXISTS `wms_shipment_order_detail`;
CREATE TABLE `wms_shipment_order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `order_id` bigint NULL DEFAULT NULL COMMENT '出库单编号；关联 WmsShipmentOrderDO#getId()',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品 SKU 编号；关联 WmsItemSkuDO#getId()',
  `warehouse_id` bigint NULL DEFAULT NULL COMMENT '仓库编号；关联 WmsWarehouseDO#getId()',
  `quantity` decimal(24,6) NULL DEFAULT NULL COMMENT '出库数量',
  `price` decimal(24,6) NULL DEFAULT NULL COMMENT '单价',
  `total_price` decimal(24,6) NULL DEFAULT NULL COMMENT '行金额（数量 * 单价）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 出库单明细 DO';

-- Table structure for wms_warehouse
DROP TABLE IF EXISTS `wms_warehouse`;
CREATE TABLE `wms_warehouse` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '仓库编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '名称',
  `remark` text NULL COMMENT '备注',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='WMS 仓库 DO';

-- ----------------------------
-- IM 即时通讯 yudao-module-im
-- ----------------------------

-- Table structure for im_channel
DROP TABLE IF EXISTS `im_channel`;
CREATE TABLE `im_channel` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) NULL DEFAULT NULL COMMENT '频道业务码',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '频道名称',
  `avatar` varchar(512) NULL DEFAULT NULL COMMENT '频道头像',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `status` int NULL DEFAULT NULL COMMENT '状态；；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 频道 DO；；业务语义：；- 频道是运营单向推送的主体；C 端用户不能向频道发消息；- #code 是业务码（API / 字典外露），id 是数字主键给前端会话 targetId 用';

-- Table structure for im_channel_material
DROP TABLE IF EXISTS `im_channel_material`;
CREATE TABLE `im_channel_material` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `channel_id` bigint NULL DEFAULT NULL COMMENT '频道编号；；关联 ImChannelDO#getId()',
  `type` int NULL DEFAULT NULL COMMENT '素材内容类型；；枚举 ImChannelMaterialTypeEnum',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '标题',
  `cover_url` varchar(512) NULL DEFAULT NULL COMMENT '封面图',
  `summary` varchar(255) NULL DEFAULT NULL COMMENT '摘要',
  `content` text NULL COMMENT '富文本 HTML；在 ImChannelMaterialTypeEnum#CONTENT 使用',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '跳转链接；在 ImChannelMaterialTypeEnum#LINK 使用',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 频道素材 DO；；业务语义：；- 运营素材库，可被反复推送；- 一条素材 1:N 关联多条 ImChannelMessageDO；- #content 富文本仅在素材详情接口按需返回，推送 payload 不带，避免压爆 WebSocket 通道';

-- Table structure for im_channel_message
DROP TABLE IF EXISTS `im_channel_message`;
CREATE TABLE `im_channel_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `channel_id` bigint NULL DEFAULT NULL COMMENT '频道编号；；关联 ImChannelDO#getId()；冗余便于按频道检索',
  `material_id` bigint NULL DEFAULT NULL COMMENT '关联素材编号；；关联 ImChannelMaterialDO#getId()',
  `type` int NULL DEFAULT NULL COMMENT '消息类型；；枚举 ImContentTypeEnum',
  `content` text NULL COMMENT '消息内容；推送时 payload 的 JSON 快照',
  `receiver_user_ids` json NULL COMMENT '接收人编号列表；为空表示全员',
  `send_time` datetime NULL DEFAULT NULL COMMENT '发送时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 频道消息 DO；；业务语义：；- 一次推送 1 行；#receiverUserIds 为空表示全员；- #channelId 冗余 ImChannelMaterialDO#getChannelId() 便于按频道检索；- #content 存推送时 payload 的 JSON 快照（title / coverUrl / summary / url）；不含富文本正文';

-- Table structure for im_conversation_read
DROP TABLE IF EXISTS `im_conversation_read`;
CREATE TABLE `im_conversation_read` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；关联 AdminUserDO 的 id 字段',
  `conversation_type` int NULL DEFAULT NULL COMMENT '会话类型；；枚举 ImConversationTypeEnum',
  `target_id` bigint NULL DEFAULT NULL COMMENT '目标编号；；私聊关联 AdminUserDO 的 id；群聊关联 ImGroupDO#getId()；频道关联 ImChannelDO#getId()',
  `message_id` bigint NULL DEFAULT NULL COMMENT '最大已读消息编号；；关联 ImPrivateMessageDO#getId()、ImGroupMessageDO#getId()、ImChannelMessageDO#getId()',
  `read_time` datetime NULL DEFAULT NULL COMMENT '最近已读时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 会话读位置 DO；；只表达「用户在某个会话的最大已读位置」，私聊 / 群聊 / 频道统一落这张表，是读位置的唯一权威。';

-- Table structure for im_face_pack
DROP TABLE IF EXISTS `im_face_pack`;
CREATE TABLE `im_face_pack` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '表情包名称',
  `icon` varchar(512) NULL DEFAULT NULL COMMENT '表情包图标；；面板底部 tab 栏显示',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `status` int NULL DEFAULT NULL COMMENT '状态；；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 表情包 DO（运营配置的系统表情包元数据）';

-- Table structure for im_face_pack_item
DROP TABLE IF EXISTS `im_face_pack_item`;
CREATE TABLE `im_face_pack_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `pack_id` bigint NULL DEFAULT NULL COMMENT '所属表情包编号',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '表情图 URL',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '表情名（可选；如「狗头」「捂脸」）',
  `width` int NULL DEFAULT NULL COMMENT '渲染宽度（像素）',
  `height` int NULL DEFAULT NULL COMMENT '渲染高度（像素）',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `status` int NULL DEFAULT NULL COMMENT '状态；；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 表情包项 DO（系统表情包内的单张表情图）';

-- Table structure for im_face_user_item
DROP TABLE IF EXISTS `im_face_user_item`;
CREATE TABLE `im_face_user_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '所属用户编号；；关联 AdminUserDO 的 id 编号',
  `url` varchar(512) NULL DEFAULT NULL COMMENT '表情图 URL',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '表情名（可选）；；用户私有表情通常不带名字，留字段以备将来「重命名」交互',
  `width` int NULL DEFAULT NULL COMMENT '渲染宽度（像素）',
  `height` int NULL DEFAULT NULL COMMENT '渲染高度（像素）',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 用户私有表情 DO（个人表情包，对照微信「我的表情」）';

-- Table structure for im_friend
DROP TABLE IF EXISTS `im_friend`;
CREATE TABLE `im_friend` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；；关联 AdminUserDO 的 id 字段',
  `friend_user_id` bigint NULL DEFAULT NULL COMMENT '好友用户编号；；关联 AdminUserDO 的 id 字段',
  `silent` bit(1) NULL DEFAULT NULL COMMENT '是否免打扰',
  `display_name` varchar(255) NULL DEFAULT NULL COMMENT '好友展示备注',
  `add_source` int NULL DEFAULT NULL COMMENT '添加来源；；枚举 cn.iocoder.yudao.module.im.enums.friend.ImFriendAddSourceEnum',
  `pinned` bit(1) NULL DEFAULT NULL COMMENT '是否置顶联系人',
  `blocked` bit(1) NULL DEFAULT NULL COMMENT '是否拉黑（弱关联 friend，单边屏蔽对方私聊消息）',
  `status` int NULL DEFAULT NULL COMMENT '好友状态；；枚举 CommonStatusEnum',
  `add_time` datetime NULL DEFAULT NULL COMMENT '添加好友时间',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除好友时间；；不为 null 时表示已删除',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 好友关系 DO；；业务语义：；- 双向关系：A-B 互为好友会存 2 条记录（userId=A, friendUserId=B 和 userId=B, friendUserId=A）；- 状态管理：#status 使用 CommonStatusEnum，ENABLE=正常，DISABLE=已删除；- 免打扰：#silent 控制是否屏蔽来自该好友的通知；- 联系人置顶：#pinned 单边，影响联系人 / 会话排序；- 黑名单：#blocked 弱关联 friend，单';

-- Table structure for im_friend_request
DROP TABLE IF EXISTS `im_friend_request`;
CREATE TABLE `im_friend_request` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `from_user_id` bigint NULL DEFAULT NULL COMMENT '发起方用户编号；；关联 AdminUserDO 的 id 字段',
  `to_user_id` bigint NULL DEFAULT NULL COMMENT '接收方用户编号；；关联 AdminUserDO 的 id 字段',
  `apply_content` text NULL COMMENT '申请理由',
  `display_name` varchar(255) NULL DEFAULT NULL COMMENT '发起方对接收方的备注；；同意后写入 A 侧 ImFriendDO#getDisplayName()；B 侧不动',
  `add_source` int NULL DEFAULT NULL COMMENT '添加来源；；枚举 ImFriendAddSourceEnum',
  `handle_result` int NULL DEFAULT NULL COMMENT '处理结果；；枚举 ImFriendRequestHandleResultEnum',
  `handle_content` text NULL COMMENT '处理理由（接收方拒绝时可选填）',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 好友申请记录 DO；；配合「申请 - 审批」流程：；- 发起方调 apply 接口落库（handleResult=UNHANDLED）；- 接收方调 agree / refuse 处理（更新 handleResult / handleTime / handleContent）；- 申请通过后，displayName / addSource 同步写入 ImFriendDO';

-- Table structure for im_group
DROP TABLE IF EXISTS `im_group`;
CREATE TABLE `im_group` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) NULL DEFAULT NULL COMMENT '群名称',
  `owner_user_id` bigint NULL DEFAULT NULL COMMENT '群主用户编号；；关联 AdminUserDO 的 id 字段',
  `avatar` varchar(512) NULL DEFAULT NULL COMMENT '群头像',
  `notice` varchar(255) NULL DEFAULT NULL COMMENT '群公告',
  `join_approval` bit(1) NULL DEFAULT NULL COMMENT '进群是否需群主 / 管理员审批；；false 自由进群（默认）；true 需审批，所有「申请」「邀请」路径都需群主 / 管理员同意',
  `banned` bit(1) NULL DEFAULT NULL COMMENT '是否封禁',
  `banned_reason` varchar(255) NULL DEFAULT NULL COMMENT '封禁原因',
  `banned_time` datetime NULL DEFAULT NULL COMMENT '封禁时间',
  `status` int NULL DEFAULT NULL COMMENT '群状态；；枚举 CommonStatusEnum；ENABLE = 正常，DISABLE = 已解散',
  `dissolved_time` datetime NULL DEFAULT NULL COMMENT '解散时间',
  `muted_all` bit(1) NULL DEFAULT NULL COMMENT '是否全群禁言',
  `pinned_message_ids` json NULL COMMENT '群置顶消息编号列表；；仅存 messageId，操作人 / 置顶时间从对应 PIN 事件的消息记录里反查',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 群信息 DO';

-- Table structure for im_group_member
DROP TABLE IF EXISTS `im_group_member`;
CREATE TABLE `im_group_member` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `group_id` bigint NULL DEFAULT NULL COMMENT '群编号；；关联 ImGroupDO#getId()',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户编号；；关联 AdminUserDO 的 id 字段',
  `display_user_name` varchar(255) NULL DEFAULT NULL COMMENT '组内显示名',
  `group_remark` text NULL COMMENT '群备注',
  `silent` bit(1) NULL DEFAULT NULL COMMENT '是否免打扰',
  `status` int NULL DEFAULT NULL COMMENT '成员状态；；枚举 CommonStatusEnum',
  `role` int NULL DEFAULT NULL COMMENT '成员角色；；枚举 ImGroupMemberRoleEnum',
  `join_time` datetime NULL DEFAULT NULL COMMENT '入群时间',
  `add_source` int NULL DEFAULT NULL COMMENT '加入来源；；枚举 ImGroupAddSourceEnum',
  `inviter_user_id` bigint NULL DEFAULT NULL COMMENT '邀请人用户编号；；关联 AdminUserDO 的 id 字段；用户主动申请进群时为 NULL',
  `quit_time` datetime NULL DEFAULT NULL COMMENT '退群时间',
  `mute_end_time` datetime NULL DEFAULT NULL COMMENT '禁言到期时间；；null 表示未禁言；非 null 且在未来表示禁言中；',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 群成员 DO';

-- Table structure for im_group_message
DROP TABLE IF EXISTS `im_group_message`;
CREATE TABLE `im_group_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `client_message_id` varchar(255) NULL DEFAULT NULL COMMENT '客户端消息编号，用于发送幂等',
  `sender_id` bigint NULL DEFAULT NULL COMMENT '发送人编号；关联 AdminUserDO 的 id 字段',
  `group_id` bigint NULL DEFAULT NULL COMMENT '群编号；关联 ImGroupDO#getId()',
  `type` int NULL DEFAULT NULL COMMENT '消息类型；；枚举 ImContentTypeEnum',
  `content` text NULL COMMENT '消息内容，JSON 格式；参考 content 包下的 TextMessage、ImageMessage 等结构化模型',
  `status` int NULL DEFAULT NULL COMMENT '消息状态；；枚举 ImMessageStatusEnum',
  `send_time` datetime NULL DEFAULT NULL COMMENT '发送时间',
  `receiver_user_ids` json NULL COMMENT '定向接收用户编号列表，以逗号分隔；；为空表示全员可见；关联 AdminUserDO 的 id 字段',
  `at_user_ids` json NULL COMMENT '关联 AdminUserDO 的 id 字段',
  `receipt_status` int NULL DEFAULT NULL COMMENT '回执状态；；枚举 ImMessageReceiptStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 群聊消息 DO';

-- Table structure for im_group_request
DROP TABLE IF EXISTS `im_group_request`;
CREATE TABLE `im_group_request` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `group_id` bigint NULL DEFAULT NULL COMMENT '群编号；；关联 ImGroupDO#getId()',
  `user_id` bigint NULL DEFAULT NULL COMMENT '申请人 / 被邀请人用户编号；；关联 AdminUserDO 的 id 字段',
  `inviter_user_id` bigint NULL DEFAULT NULL COMMENT '邀请人用户编号；；NULL 表示用户主动申请进群；非 NULL 表示由群成员邀请、待群主 / 管理员审批',
  `apply_content` text NULL COMMENT '申请理由',
  `add_source` int NULL DEFAULT NULL COMMENT '加入来源；；枚举 ImGroupAddSourceEnum；同意时同步写入 ImGroupMemberDO#getAddSource()',
  `handle_result` int NULL DEFAULT NULL COMMENT '处理结果；；枚举 ImGroupRequestHandleResultEnum',
  `handle_user_id` bigint NULL DEFAULT NULL COMMENT '处理人用户编号（群主或管理员）',
  `handle_content` text NULL COMMENT '处理理由（拒绝时可选填）',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 加群申请记录 DO；；配合「申请 - 审批」流程：；；用户主动申请：调 apply 接口落库（inviterUserId=null，handleResult=UNHANDLED），群主 / 管理员审批；普通成员邀请：群 joinType=APPLY_AND_NORMAL_INVITE 时落库（inviterUserId=操作人），群主 / 管理员审批；处理：群主 / 管理员调 agree / refuse 推进状态机；同意时把 addSource / inviterUs';

-- Table structure for im_private_message
DROP TABLE IF EXISTS `im_private_message`;
CREATE TABLE `im_private_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `client_message_id` varchar(255) NULL DEFAULT NULL COMMENT '客户端消息编号，用于发送幂等',
  `sender_id` bigint NULL DEFAULT NULL COMMENT '发送人编号；关联 AdminUserDO 的 id 字段',
  `receiver_id` bigint NULL DEFAULT NULL COMMENT '接收人编号；关联 AdminUserDO 的 id 字段',
  `type` int NULL DEFAULT NULL COMMENT '消息类型；；枚举 ImContentTypeEnum',
  `content` text NULL COMMENT '消息内容，JSON 格式；参考 content 包下的 TextMessage、ImageMessage 等结构化模型',
  `status` int NULL DEFAULT NULL COMMENT '消息状态；；枚举 ImMessageStatusEnum',
  `receipt_status` int NULL DEFAULT NULL COMMENT '回执状态；；枚举 ImMessageReceiptStatusEnum',
  `send_time` datetime NULL DEFAULT NULL COMMENT '发送时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 私聊消息 DO';

-- Table structure for im_rtc_call
DROP TABLE IF EXISTS `im_rtc_call`;
CREATE TABLE `im_rtc_call` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `room` varchar(255) NULL DEFAULT NULL COMMENT '业务通话编号（UUID，同时作为 LiveKit 房间名）；唯一',
  `conversation_type` int NULL DEFAULT NULL COMMENT '会话类型；枚举 ImConversationTypeEnum',
  `media_type` int NULL DEFAULT NULL COMMENT '媒体类型；枚举 ImRtcCallMediaTypeEnum',
  `inviter_user_id` bigint NULL DEFAULT NULL COMMENT '发起人用户编号；；关联 AdminUserDO 的 id 字段',
  `group_id` bigint NULL DEFAULT NULL COMMENT '群编号；私聊为 NULL；；关联 ImGroupDO#getId()',
  `status` int NULL DEFAULT NULL COMMENT '通话状态；枚举 ImRtcCallStatusEnum',
  `end_reason` int NULL DEFAULT NULL COMMENT '结束原因；通话未结束时为 NULL；枚举 ImRtcCallEndReasonEnum',
  `start_time` datetime NULL DEFAULT NULL COMMENT '发起时间',
  `accept_time` datetime NULL DEFAULT NULL COMMENT '接通时间；首个非发起人加入时写入；未接通保持 NULL',
  `end_time` datetime NULL DEFAULT NULL COMMENT '通话结束时间',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 通话记录 DO（房间级 / 主表）；；一通通话一行；状态机 CREATED → RUNNING → ENDED；和明细表 ImRtcParticipantDO 通过 #room 关联';

-- Table structure for im_rtc_participant
DROP TABLE IF EXISTS `im_rtc_participant`;
CREATE TABLE `im_rtc_participant` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `call_id` bigint NULL DEFAULT NULL COMMENT '通话编号；；关联 ImRtcCallDO#getId()',
  `room` varchar(255) NULL DEFAULT NULL COMMENT '业务通话编号；；关联 ImRtcCallDO#getRoom()',
  `user_id` bigint NULL DEFAULT NULL COMMENT '参与者用户编号；；关联 AdminUserDO 的 id 字段',
  `role` int NULL DEFAULT NULL COMMENT '参与角色；枚举 ImRtcParticipantRoleEnum',
  `status` int NULL DEFAULT NULL COMMENT '参与状态；枚举 ImRtcParticipantStatusEnum',
  `invite_time` datetime NULL DEFAULT NULL COMMENT '被邀请时间；发起人取通话 startTime',
  `accept_time` datetime NULL DEFAULT NULL COMMENT '接听时间；未接听 NULL',
  `leave_time` datetime NULL DEFAULT NULL COMMENT '离开时间；未加入 NULL',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 通话参与者 DO（用户级 / 明细表）；；一通通话每个参与者一行；通过 #room 关联主表 ImRtcCallDO；；终态闭合：通话 ENDED 时所有明细 status 必属 {LEFT / REJECTED / NO_ANSWER} 之一';

-- Table structure for im_sensitive_word
DROP TABLE IF EXISTS `im_sensitive_word`;
CREATE TABLE `im_sensitive_word` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `word` varchar(255) NULL DEFAULT NULL COMMENT '敏感词',
  `status` int NULL DEFAULT NULL COMMENT '状态；；枚举 CommonStatusEnum',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IM 敏感词 DO';

SET FOREIGN_KEY_CHECKS = 1;
