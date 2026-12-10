--
-- 数据库： `game`
--

-- --------------------------------------------------------

--
-- 表的结构 `acc`
--
--DROP TABLE IF EXISTS public.admin
CREATE TABLE IF NOT EXISTS public.admin (
  id serial NOT NULL
  username varchar(30) NOT NULL,
  password varchar(50) NOT NULL,
  role_id smallint,
  user_token json,
  wx_id  varchar(20) NOT NULL,
  memo   varchar(10) NOT NULL,
  email  varchar(30) NOT NULL,
  CONSTRAINT acc_pkey PRIMARY KEY (id)
);

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.admin 
  OWNER to postgres;


COMMENT ON TABLE public.admin
    IS '账号列表';

-- --------------------------------------------------------

--
-- 表的结构 `action`
--
-- DROP TABLE IF EXISTS public.action
CREATE TABLE IF NOT EXISTS public.action (
  id serial NOT NULL,
  title varchar(20) NOT NULL,
  pid int(11) UNSIGNED NOT NULL,
  `act` varchar(100) NOT NULL COMMENT '动作',
  `icon` varchar(50) NOT NULL,
  `is_menu` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0:不是菜单 1：是菜单',
  `idx` int(11) NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='后台操作';

-- --------------------------------------------------------

--
-- 表的结构 `admaster`
--

CREATE TABLE `admaster` (
  `id` int(11) UNSIGNED NOT NULL,
  `clienid` varchar(30) NOT NULL,
  `cliensecret` varchar(50) NOT NULL,
  `access_token` text NOT NULL,
  `refresh_token` text NOT NULL,
  `corp` varchar(30) NOT NULL,
  `accounid` varchar(20) NOT NULL COMMENT '广告金储备账户',
  `organization_id` varchar(20) NOT NULL COMMENT '业务单元ID',
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `expire` int(11) NOT NULL,
  `expire_r` int(11) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0:不可用 1：可用',
  `appid` varchar(50) NOT NULL COMMENT '储备账户绑定的游戏ID',
  `adfund_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0:不提取广告金 1：提取广告金',
  `fund_type` varchar(50) NOT NULL DEFAULT 'FUND_TYPE_FLOW_SOURCE_AD_FUND' COMMENT '广告金类型'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告主';

-- --------------------------------------------------------

--
-- 表的结构 `ad_account`
--

CREATE TABLE `ad_account` (
  `id` int(11) UNSIGNED NOT NULL,
  `accounid` varchar(20) NOT NULL COMMENT '账号ID',
  `corporation_name` varchar(50) NOT NULL COMMENT '企业名称',
  `system_status` varchar(30) NOT NULL,
  `business_alias` varchar(30) NOT NULL,
  `memo` varchar(50) NOT NULL,
  `organization_id` varchar(20) NOT NULL COMMENT '业务单元ID',
  `corp` varchar(10) NOT NULL,
  `trader` varchar(10) NOT NULL,
  `agency_id` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告主子账号';

-- --------------------------------------------------------

--
-- 表的结构 `ad_channel`
--

CREATE TABLE `ad_channel` (
  `id` int(11) UNSIGNED NOT NULL,
  `code` varchar(5) NOT NULL,
  `memo` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='注册渠道';

-- --------------------------------------------------------

--
-- 表的结构 `ad_creative_template`
--

CREATE TABLE `ad_creative_template` (
  `id` int(11) UNSIGNED NOT NULL,
  `code` varchar(10) NOT NULL,
  `memo` varchar(30) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告创意';

-- --------------------------------------------------------

--
-- 表的结构 `ad_fund`
--

CREATE TABLE `ad_fund` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(40) NOT NULL,
  `period` varchar(10) NOT NULL,
  `amount` int(11) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='广告金提取记录';

-- --------------------------------------------------------

--
-- 表的结构 `ad_log`
--

CREATE TABLE `ad_log` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(20) NOT NULL,
  `openid` varchar(28) NOT NULL,
  `level` int(11) NOT NULL,
  `adid` varchar(30) NOT NULL,
  `adtype` tinyint(1) DEFAULT NULL COMMENT '广告类型',
  `stat` tinyint(1) NOT NULL DEFAULT '0' COMMENT ' 0：未完整观看 1：已完整观看 2:未拉取到视频',
  `seconds` int(11) NOT NULL,
  `scene` int(11) NOT NULL COMMENT '游戏场景值',
  `reason` text NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告日志模板，不要删除';

-- --------------------------------------------------------

--
-- 表的结构 `ad_placemengroup`
--

CREATE TABLE `ad_placemengroup` (
  `id` int(11) UNSIGNED NOT NULL,
  `code` varchar(5) NOT NULL,
  `memo` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告版位';

-- --------------------------------------------------------

--
-- 表的结构 `ad_platform_type`
--

CREATE TABLE `ad_platform_type` (
  `id` int(11) UNSIGNED NOT NULL,
  `code` varchar(6) NOT NULL,
  `memo` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告投放平台类型';

-- --------------------------------------------------------

--
-- 表的结构 `ad_pos_publish`
--

CREATE TABLE `ad_pos_publish` (
  `id` int(11) UNSIGNED NOT NULL,
  `code` varchar(30) NOT NULL,
  `memo` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='变现广告位';

-- --------------------------------------------------------

--
-- 表的结构 `ad_pos_type`
--

CREATE TABLE `ad_pos_type` (
  `id` int(11) UNSIGNED NOT NULL,
  `code` varchar(6) NOT NULL,
  `memo` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='买量广告位';

-- --------------------------------------------------------

--
-- 表的结构 `ad_scene`
--

CREATE TABLE `ad_scene` (
  `id` int(11) UNSIGNED NOT NULL,
  `openid` varchar(50) NOT NULL,
  `sessid` varchar(50) NOT NULL,
  `level` int(11) NOT NULL,
  `adid` varchar(30) NOT NULL,
  `adtype` tinyint(1) DEFAULT NULL COMMENT '广告类型',
  `stat` tinyint(1) NOT NULL DEFAULT '0' COMMENT ' 0：未完整观看 1：已完整观看 2:未拉取到视频',
  `seconds` int(11) NOT NULL,
  `scene` int(11) NOT NULL COMMENT '游戏场景值',
  `reason` text NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告日志';

-- --------------------------------------------------------

--
-- 表的结构 `ad_schedule`
--

CREATE TABLE `ad_schedule` (
  `id` int(11) UNSIGNED NOT NULL,
  `accounid` varchar(20) NOT NULL COMMENT '账号ID',
  `adgroup_id` varchar(20) NOT NULL COMMENT '广告ID',
  `adgroup_name` varchar(100) NOT NULL,
  `auto_acquisition_enabled` tinyint(1) NOT NULL COMMENT '0：关闭 1：开启',
  `auto_acquisition_budget` int(11) NOT NULL COMMENT '一键起量预算单位元',
  `auto_acquisition_runtime` datetime NOT NULL COMMENT '开启时间',
  `cost` decimal(10,2) NOT NULL,
  `roi` decimal(10,4) NOT NULL,
  `status` tinyint(1) NOT NULL COMMENT '0:未处理 1：已处理',
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告预约设置';

-- --------------------------------------------------------

--
-- 表的结构 `ad_summary`
--

CREATE TABLE `ad_summary` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(32) NOT NULL,
  `period` varchar(10) NOT NULL,
  `req_succ_count` int(11) NOT NULL,
  `exposure_count` int(11) NOT NULL,
  `exposure_rate` decimal(20,10) NOT NULL,
  `click_count` int(11) NOT NULL,
  `click_rate` decimal(20,10) NOT NULL,
  `income` decimal(20,2) NOT NULL,
  `ecpm` decimal(20,4) DEFAULT NULL,
  `list` text,
  `users_within_thirty_days` int(11) NOT NULL,
  `users_beyond_thirty_days` int(11) NOT NULL,
  `active_users` int(11) NOT NULL,
  `amwithin_thirty_days` decimal(10,2) NOT NULL,
  `ambeyond_thirty_days` decimal(10,2) NOT NULL,
  `ad_fund` decimal(10,2) NOT NULL,
  `outer_ad_fund` decimal(10,2) NOT NULL,
  `ams_ad_fund` decimal(10,2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='每日广告汇总';

-- --------------------------------------------------------

--
-- 表的结构 `ad_tmp`
--

CREATE TABLE `ad_tmp` (
  `id` int(11) UNSIGNED NOT NULL,
  `openid` varchar(50) NOT NULL,
  `level` int(11) NOT NULL,
  `adid` varchar(30) NOT NULL,
  `adtype` tinyint(1) DEFAULT NULL COMMENT '广告类型',
  `stat` tinyint(1) NOT NULL DEFAULT '0' COMMENT ' 0：未完整观看 1：已完整观看 2:未拉取到视频',
  `seconds` int(11) NOT NULL,
  `scene` int(11) NOT NULL COMMENT '游戏场景值',
  `reason` text NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告日志模板，不要删除';

-- --------------------------------------------------------

--
-- 表的结构 `ad_type`
--

CREATE TABLE `ad_type` (
  `id` int(11) NOT NULL,
  `memo` varchar(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告类型';

-- --------------------------------------------------------

--
-- 表的结构 `ad_user_type`
--

CREATE TABLE `ad_user_type` (
  `id` int(11) UNSIGNED NOT NULL,
  `code` int(11) NOT NULL,
  `memo` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户类型';

-- --------------------------------------------------------


--
-- 表的结构 `agency`
--

CREATE TABLE `agency` (
  `id` int(11) UNSIGNED NOT NULL,
  `agency_id` varchar(20) NOT NULL,
  `agency_name` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='代理商列表';

-- --------------------------------------------------------

--
-- 表的结构 `ai_task`
--

CREATE TABLE `ai_task` (
  `id` int(11) UNSIGNED NOT NULL,
  `plat` varchar(20) NOT NULL,
  `content` text NOT NULL,
  `task_id` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL,
  `video` text NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user` varchar(20) NOT NULL,
  `update_at` datetime NOT NULL,
  `usages` varchar(200) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='图生视频任务列表';

-- --------------------------------------------------------

--
-- 表的结构 `app`
--

CREATE TABLE `app` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `secret` varchar(50) NOT NULL,
  `gh` varchar(50) NOT NULL COMMENT '原始ID',
  `name` varchar(30) NOT NULL,
  `plat` varchar(10) NOT NULL COMMENT '平台',
  `logo` text NOT NULL COMMENT '图标',
  `version` varchar(50) NOT NULL,
  `corp` varchar(10) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `ver` varchar(100) NOT NULL COMMENT '线上版本号',
  `category` varchar(10) NOT NULL,
  `interstitial` int(11) NOT NULL DEFAULT '-1' COMMENT '插屏开启关卡 -1 表示 不开启',
  `spacing` int(11) UNSIGNED NOT NULL DEFAULT '3' COMMENT '插屏间隔',
  `sta` int(11) UNSIGNED NOT NULL DEFAULT '15' COMMENT '体力值',
  `help_cnt` int(11) UNSIGNED NOT NULL DEFAULT '0' COMMENT '默认帮助数',
  `hb_indert` int(11) NOT NULL DEFAULT '0' COMMENT '前置红包',
  `hb_indertip` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否显示前置红包提示',
  `inter_exclus` varchar(200) NOT NULL COMMENT '插屏排除时间',
  `login_award` int(11) UNSIGNED NOT NULL DEFAULT '0' COMMENT '每日登录奖励',
  `media_id` varchar(100) NOT NULL,
  `mchid` varchar(12) NOT NULL,
  `mistouch` varchar(6) NOT NULL DEFAULT '000' COMMENT '误触：是否开启，是否开启正常礼包，是否强制测试',
  `allowed` varchar(100) NOT NULL COMMENT '允许的场景值'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='游戏列表';

-- --------------------------------------------------------

--
-- 表的结构 `app_scene`
--

CREATE TABLE `app_scene` (
  `id` int(11) UNSIGNED NOT NULL,
  `code` int(11) NOT NULL,
  `memo` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='游戏场景';

-- --------------------------------------------------------

--
-- 表的结构 `app_subscribe`
--

CREATE TABLE `app_subscribe` (
  `id` int(11) UNSIGNED NOT NULL,
  `gh` varchar(30) NOT NULL,
  `openid` varchar(50) NOT NULL,
  `template_id` varchar(50) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户订阅消息';

-- --------------------------------------------------------

--
-- 表的结构 `app_templatemsg`
--

CREATE TABLE `app_templatemsg` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(30) NOT NULL,
  `title` varchar(50) NOT NULL,
  `template_id` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='模板消息配置';

-- --------------------------------------------------------

--
-- 表的结构 `audien`
--

CREATE TABLE `audien` (
  `id` int(11) UNSIGNED NOT NULL,
  `adgroup_id` varchar(20) NOT NULL,
  `appid` varchar(32) NOT NULL,
  `period` varchar(10) NOT NULL,
  `type` varchar(20) NOT NULL,
  `type_id` varchar(20) NOT NULL,
  `cost` decimal(10,2) NOT NULL,
  `roi` decimal(10,4) NOT NULL,
  `view_count` int(11) NOT NULL,
  `view_user_count` int(11) NOT NULL,
  `avg_view_per_user` decimal(10,2) NOT NULL,
  `click_user_count` int(11) NOT NULL,
  `conversions_cost` decimal(10,2) NOT NULL,
  `conversions_count` int(11) NOT NULL,
  `conversions_rate` decimal(10,4) NOT NULL,
  `acquisition_cost` decimal(10,2) NOT NULL,
  `mini_game_register_cost` decimal(10,2) NOT NULL,
  `mini_game_register_users` int(11) NOT NULL,
  `thousand_display_price` decimal(10,2) NOT NULL,
  `valid_click_count` int(11) NOT NULL,
  `firsday_ad_monetization_amount` decimal(10,2) NOT NULL COMMENT '注册首日广告变现金额',
  `income_pv_1d_pla` int(11) NOT NULL COMMENT '注册首日广告变现次数',
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='受众分析';

-- --------------------------------------------------------

--
-- 表的结构 `auto_cfg`
--

CREATE TABLE `auto_cfg` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(24) NOT NULL,
  `rule_1` text NOT NULL,
  `rule_2` text NOT NULL,
  `rule_3` text NOT NULL,
  `rule_4` text NOT NULL,
  `begin_date` varchar(10) NOT NULL,
  `end_date` varchar(10) NOT NULL,
  `auto_acquisition_budget` int(11) NOT NULL DEFAULT '1000',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `corps` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- 表的结构 `chat`
--

CREATE TABLE `chat` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `openid` varchar(50) NOT NULL,
  `msg` text NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `reply` text NOT NULL,
  `replytime` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户消息应答';

-- --------------------------------------------------------

--
-- 表的结构 `coping`
--

CREATE TABLE `coping` (
  `id` int(11) UNSIGNED NOT NULL,
  `content` varchar(100) NOT NULL,
  `tag` varchar(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='文案列表';

-- --------------------------------------------------------

--
-- 表的结构 `log`
--

CREATE TABLE `log` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(20) NOT NULL,
  `openid` varchar(28) NOT NULL COMMENT '用户的OPENID',
  `seconds` int(11) NOT NULL DEFAULT '0' COMMENT '累计秒数',
  `level` int(11) NOT NULL DEFAULT '0' COMMENT '关卡ID',
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='游戏日志';

-- --------------------------------------------------------



--
-- 表的结构 `log_tmp`
--

CREATE TABLE `log_tmp` (
  `id` int(11) UNSIGNED NOT NULL,
  `openid` varchar(50) NOT NULL COMMENT '用户的OPENID',
  `seconds` int(11) NOT NULL DEFAULT '0' COMMENT '累计秒数',
  `level` int(11) NOT NULL DEFAULT '0' COMMENT '关卡ID',
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='游戏日志';

-- --------------------------------------------------------


--
-- 表的结构 `media`
--

CREATE TABLE `media` (
  `id` int(11) UNSIGNED NOT NULL,
  `media_id` varchar(15) NOT NULL,
  `type` varchar(5) NOT NULL,
  `preview_url` text NOT NULL,
  `cover_url` text NOT NULL,
  `width` int(11) NOT NULL,
  `height` int(11) NOT NULL,
  `aspecratio` varchar(10) NOT NULL,
  `duration` varchar(8) NOT NULL,
  `created_time` int(11) NOT NULL,
  `source_type` varchar(32) NOT NULL,
  `status` varchar(20) NOT NULL COMMENT 'ADSTATUS_NORMAL:正常 ADSTATUS_DELETED：已删除',
  `description` varchar(50) NOT NULL,
  `label_id` varchar(200) NOT NULL COMMENT '素材标签ID',
  `organization_id` int(11) NOT NULL,
  `cover_id` varchar(15) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='图片或视频列表';

-- --------------------------------------------------------

--
-- 表的结构 `media_tag`
--

CREATE TABLE `media_tag` (
  `id` int(11) UNSIGNED NOT NULL,
  `label_id` int(11) UNSIGNED NOT NULL,
  `label_name` varchar(30) NOT NULL,
  `organization_id` int(11) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='素材标签表';

-- --------------------------------------------------------

--
-- 表的结构 `merchants`
--

CREATE TABLE `merchants` (
  `id` int(11) UNSIGNED NOT NULL,
  `mchid` varchar(12) NOT NULL COMMENT '商户ID',
  `serial` varchar(50) NOT NULL COMMENT '商户证书序列号',
  `wxpay` varchar(50) NOT NULL COMMENT '平台证书或微信支付证书',
  `v3key` varchar(50) NOT NULL COMMENT 'v3支付密钥',
  `memo` varchar(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='微信商户信息';

-- --------------------------------------------------------

--
-- 表的结构 `monetize`
--

CREATE TABLE `monetize` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `day_delta` int(11) NOT NULL,
  `ad_arpu` decimal(10,2) NOT NULL,
  `ad_permeability` decimal(10,4) NOT NULL,
  `avg_ad_view_times` decimal(10,2) NOT NULL,
  `avg_duration` decimal(10,2) NOT NULL,
  `avg_startimes` decimal(10,2) NOT NULL,
  `ecpm` decimal(10,2) DEFAULT NULL,
  `user_retention_cnt` int(11) NOT NULL,
  `user_retention_ratio` decimal(10,4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告变现分析';

-- --------------------------------------------------------

--
-- 表的结构 `monetize_bak`
--

CREATE TABLE `monetize_bak` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `pos_type` varchar(5) NOT NULL,
  `publisher_ad_pos` varchar(10) NOT NULL,
  `ad_platform_type` varchar(10) NOT NULL,
  `placemengroup_id` varchar(10) NOT NULL,
  `creative_template_id` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `day_delta` int(11) NOT NULL,
  `ad_arpu` decimal(10,2) NOT NULL,
  `ad_permeability` decimal(10,4) NOT NULL,
  `avg_ad_view_times` decimal(10,2) NOT NULL,
  `avg_duration` decimal(10,2) NOT NULL,
  `avg_startimes` decimal(10,2) NOT NULL,
  `ecpm` decimal(10,2) DEFAULT NULL,
  `user_retention_cnt` int(11) NOT NULL,
  `user_retention_ratio` decimal(10,4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告变现分析';

-- --------------------------------------------------------

--
-- 表的结构 `monitor`
--

CREATE TABLE `monitor` (
  `id` int(11) UNSIGNED NOT NULL,
  `accounid` varchar(8) NOT NULL,
  `cost` decimal(10,2) NOT NULL,
  `roi` decimal(10,3) NOT NULL,
  `user` varchar(20) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- 表的结构 `normal_cfg`
--

CREATE TABLE `normal_cfg` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(24) NOT NULL,
  `rule_1` text NOT NULL,
  `rule_2` text NOT NULL,
  `rule_3` text NOT NULL,
  `rule_4` text NOT NULL,
  `begin_date` varchar(10) NOT NULL,
  `end_date` varchar(10) NOT NULL,
  `auto_acquisition_budget` int(11) NOT NULL DEFAULT '1000',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `corps` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- 表的结构 `other_cfg`
--

CREATE TABLE `other_cfg` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(24) NOT NULL,
  `rule_1` text NOT NULL,
  `rule_2` text NOT NULL,
  `rule_3` text NOT NULL,
  `rule_4` text NOT NULL,
  `begin_date` varchar(10) NOT NULL,
  `end_date` varchar(10) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `corps` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- 表的结构 `pay`
--

CREATE TABLE `pay` (
  `id` int(11) NOT NULL,
  `appid` varchar(50) NOT NULL,
  `openid` varchar(50) NOT NULL,
  `amount` int(11) NOT NULL DEFAULT '0',
  `batch_id` varchar(50) NOT NULL,
  `oubill_no` varchar(32) NOT NULL,
  `state` varchar(30) NOT NULL,
  `memo` varchar(20) NOT NULL,
  `ext` text NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `penalty`
--

CREATE TABLE `penalty` (
  `id` int(11) UNSIGNED NOT NULL,
  `to_user_name` varchar(32) NOT NULL,
  `from_user_name` varchar(50) NOT NULL,
  `create_time` int(11) NOT NULL,
  `punish_id` varchar(20) NOT NULL,
  `appid` varchar(20) NOT NULL,
  `punish_time` int(11) NOT NULL,
  `illegal_reason` text NOT NULL,
  `illegal_content` text NOT NULL,
  `detail` text NOT NULL,
  `rule_url` text NOT NULL,
  `rule_name` text NOT NULL,
  `adjusguide_url` text NOT NULL,
  `eventype` int(11) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='MP平台违规处罚通知';

-- --------------------------------------------------------

--
-- 表的结构 `permission`
--

CREATE TABLE `permission` (
  `id` int(11) UNSIGNED NOT NULL,
  `ruid` int(11) UNSIGNED NOT NULL COMMENT 'scope=user时 ruid=uid，scope=role时ruid=role_id',
  `scope` varchar(4) NOT NULL COMMENT '控制范围 role 或 user',
  `action_id` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- 表的结构 `plat`
--

CREATE TABLE `plat` (
  `id` int(11) UNSIGNED NOT NULL,
  `plat` varchar(20) NOT NULL,
  `memo` varchar(30) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='游戏平台';

-- --------------------------------------------------------

--
-- 表的结构 `profit`
--

CREATE TABLE `profit` (
  `id` int(11) UNSIGNED NOT NULL,
  `period` varchar(10) NOT NULL,
  `appid` varchar(40) NOT NULL,
  `trader` varchar(12) NOT NULL,
  `cost` decimal(10,2) NOT NULL,
  `roi` decimal(10,4) NOT NULL,
  `income` decimal(10,2) NOT NULL,
  `ad_fund` decimal(10,2) NOT NULL,
  `profit` decimal(10,2) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='投手利润统计';

-- --------------------------------------------------------

--
-- 表的结构 `punish`
--

CREATE TABLE `punish` (
  `id` int(11) UNSIGNED NOT NULL,
  `order_id` varchar(30) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='已读处罚列表';

-- --------------------------------------------------------

--
-- 表的结构 `retention`
--

CREATE TABLE `retention` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `day_delta` int(11) NOT NULL,
  `ad_cost` decimal(10,6) NOT NULL,
  `total_income` decimal(10,6) NOT NULL,
  `total_roi` decimal(10,10) NOT NULL,
  `user_retention_cnt` int(11) NOT NULL,
  `user_retention_ratio` decimal(10,6) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户留存跟踪';

-- --------------------------------------------------------

--
-- 表的结构 `retention_2025`
--

CREATE TABLE `retention_2025` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `day_delta` int(11) NOT NULL,
  `ad_cost` decimal(10,6) NOT NULL,
  `total_income` decimal(10,6) NOT NULL,
  `total_roi` decimal(10,10) NOT NULL,
  `user_retention_cnt` int(11) NOT NULL,
  `user_retention_ratio` decimal(10,6) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户留存跟踪';

-- --------------------------------------------------------

--
-- 表的结构 `retention_2026`
--

CREATE TABLE `retention_2026` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `day_delta` int(11) NOT NULL,
  `ad_cost` decimal(10,6) NOT NULL,
  `total_income` decimal(10,6) NOT NULL,
  `total_roi` decimal(10,10) NOT NULL,
  `user_retention_cnt` int(11) NOT NULL,
  `user_retention_ratio` decimal(10,6) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户留存跟踪';

-- --------------------------------------------------------

--
-- 表的结构 `retention_2027`
--

CREATE TABLE `retention_2027` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `day_delta` int(11) NOT NULL,
  `ad_cost` decimal(10,6) NOT NULL,
  `total_income` decimal(10,6) NOT NULL,
  `total_roi` decimal(10,10) NOT NULL,
  `user_retention_cnt` int(11) NOT NULL,
  `user_retention_ratio` decimal(10,6) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户留存跟踪';

-- --------------------------------------------------------

--
-- 表的结构 `retention_bak`
--

CREATE TABLE `retention_bak` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `pos_type` varchar(5) NOT NULL,
  `publisher_ad_pos` varchar(10) NOT NULL,
  `ad_platform_type` varchar(10) NOT NULL,
  `placemengroup_id` varchar(10) NOT NULL,
  `creative_template_id` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `day_delta` int(11) NOT NULL,
  `ad_cost` decimal(10,6) NOT NULL,
  `total_income` decimal(10,6) NOT NULL,
  `total_roi` decimal(10,10) NOT NULL,
  `user_retention_cnt` int(11) NOT NULL,
  `user_retention_ratio` decimal(10,6) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户留存跟踪';

-- --------------------------------------------------------

--
-- 表的结构 `reward`
--

CREATE TABLE `reward` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `openid` varchar(50) NOT NULL,
  `rewardid` varchar(30) NOT NULL,
  `bizno` text NOT NULL,
  `amount` int(11) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='奖励明细';

-- --------------------------------------------------------

--
-- 表的结构 `roifirstday`
--

CREATE TABLE `roifirstday` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `data_ds` varchar(10) NOT NULL,
  `ad_arpu` decimal(10,2) NOT NULL,
  `ad_cost` decimal(10,2) NOT NULL,
  `ad_income` decimal(10,3) NOT NULL,
  `ad_monetize_uv` int(11) NOT NULL,
  `ecpm` decimal(10,2) DEFAULT NULL,
  `iap_income` decimal(10,2) NOT NULL,
  `iap_monetize_uv` int(11) NOT NULL,
  `iap_permeability` decimal(10,2) NOT NULL,
  `income` decimal(10,3) NOT NULL,
  `reg_paid` decimal(10,2) NOT NULL,
  `share_clk_uv` int(11) NOT NULL,
  `share_uv` int(11) NOT NULL,
  `user_reg_cnt` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告变现分析';

-- --------------------------------------------------------

--
-- 表的结构 `roifirstday_bak`
--

CREATE TABLE `roifirstday_bak` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `pos_type` varchar(5) NOT NULL,
  `publisher_ad_pos` varchar(10) NOT NULL,
  `ad_platform_type` varchar(10) NOT NULL,
  `placemengroup_id` varchar(10) NOT NULL,
  `creative_template_id` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `data_ds` varchar(10) NOT NULL,
  `ad_arpu` decimal(10,2) NOT NULL,
  `ad_cost` decimal(10,2) NOT NULL,
  `ad_income` decimal(10,3) NOT NULL,
  `ad_monetize_uv` int(11) NOT NULL,
  `ecpm` decimal(10,2) DEFAULT NULL,
  `iap_income` decimal(10,2) NOT NULL,
  `iap_monetize_uv` int(11) NOT NULL,
  `iap_permeability` decimal(10,2) NOT NULL,
  `income` decimal(10,3) NOT NULL,
  `reg_paid` decimal(10,2) NOT NULL,
  `share_clk_uv` int(11) NOT NULL,
  `share_uv` int(11) NOT NULL,
  `user_reg_cnt` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告变现分析';

-- --------------------------------------------------------

--
-- 表的结构 `roitrace`
--

CREATE TABLE `roitrace` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `user_reg_cnt` int(11) NOT NULL,
  `ad_cost` decimal(11,3) NOT NULL,
  `total_income_0` decimal(11,3) NOT NULL,
  `total_roi_0` decimal(10,6) NOT NULL,
  `user_retention_cn0` int(11) NOT NULL,
  `user_retention_ratio_0` decimal(10,6) NOT NULL,
  `total_income_1` decimal(11,3) NOT NULL,
  `total_roi_1` decimal(10,6) NOT NULL,
  `user_retention_cn1` int(11) NOT NULL,
  `user_retention_ratio_1` decimal(10,6) NOT NULL,
  `total_income_2` decimal(11,3) NOT NULL,
  `total_roi_2` decimal(10,6) NOT NULL,
  `user_retention_cn2` int(11) NOT NULL,
  `user_retention_ratio_2` decimal(10,6) NOT NULL,
  `total_income_6` decimal(11,3) NOT NULL,
  `total_roi_6` decimal(10,6) NOT NULL,
  `user_retention_cn6` int(11) NOT NULL,
  `user_retention_ratio_6` decimal(10,6) NOT NULL,
  `total_income_13` decimal(11,3) NOT NULL,
  `total_roi_13` decimal(10,6) NOT NULL,
  `user_retention_cn13` int(11) NOT NULL,
  `user_retention_ratio_13` decimal(10,6) NOT NULL,
  `total_income_29` decimal(11,3) NOT NULL,
  `total_roi_29` decimal(10,6) NOT NULL,
  `user_retention_cn29` int(11) NOT NULL,
  `user_retention_ratio_29` decimal(10,6) NOT NULL,
  `total_income_59` decimal(11,3) NOT NULL,
  `total_roi_59` decimal(10,6) NOT NULL,
  `user_retention_cn59` int(11) NOT NULL,
  `user_retention_ratio_59` decimal(10,6) NOT NULL,
  `total_income_89` decimal(11,3) NOT NULL,
  `total_roi_89` decimal(10,6) NOT NULL,
  `user_retention_cn89` int(11) NOT NULL,
  `user_retention_ratio_89` decimal(10,6) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告变现分析';

-- --------------------------------------------------------

--
-- 表的结构 `roitrace_bak`
--

CREATE TABLE `roitrace_bak` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `channel` varchar(10) NOT NULL,
  `pos_type` varchar(5) NOT NULL,
  `publisher_ad_pos` varchar(10) NOT NULL,
  `ad_platform_type` varchar(10) NOT NULL,
  `placemengroup_id` varchar(10) NOT NULL,
  `creative_template_id` varchar(10) NOT NULL,
  `og_user_type` tinyint(1) NOT NULL,
  `reg_ds` varchar(10) NOT NULL,
  `user_reg_cnt` int(11) NOT NULL,
  `ad_cost` decimal(11,3) NOT NULL,
  `total_income_0` decimal(11,3) NOT NULL,
  `total_roi_0` decimal(10,6) NOT NULL,
  `user_retention_cn0` int(11) NOT NULL,
  `user_retention_ratio_0` decimal(10,6) NOT NULL,
  `total_income_1` decimal(11,3) NOT NULL,
  `total_roi_1` decimal(10,6) NOT NULL,
  `user_retention_cn1` int(11) NOT NULL,
  `user_retention_ratio_1` decimal(10,6) NOT NULL,
  `total_income_2` decimal(11,3) NOT NULL,
  `total_roi_2` decimal(10,6) NOT NULL,
  `user_retention_cn2` int(11) NOT NULL,
  `user_retention_ratio_2` decimal(10,6) NOT NULL,
  `total_income_6` decimal(11,3) NOT NULL,
  `total_roi_6` decimal(10,6) NOT NULL,
  `user_retention_cn6` int(11) NOT NULL,
  `user_retention_ratio_6` decimal(10,6) NOT NULL,
  `total_income_13` decimal(11,3) NOT NULL,
  `total_roi_13` decimal(10,6) NOT NULL,
  `user_retention_cn13` int(11) NOT NULL,
  `user_retention_ratio_13` decimal(10,6) NOT NULL,
  `total_income_29` decimal(11,3) NOT NULL,
  `total_roi_29` decimal(10,6) NOT NULL,
  `user_retention_cn29` int(11) NOT NULL,
  `user_retention_ratio_29` decimal(10,6) NOT NULL,
  `total_income_59` decimal(11,3) NOT NULL,
  `total_roi_59` decimal(10,6) NOT NULL,
  `user_retention_cn59` int(11) NOT NULL,
  `user_retention_ratio_59` decimal(10,6) NOT NULL,
  `total_income_89` decimal(11,3) NOT NULL,
  `total_roi_89` decimal(10,6) NOT NULL,
  `user_retention_cn89` int(11) NOT NULL,
  `user_retention_ratio_89` decimal(10,6) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='广告变现分析';

-- --------------------------------------------------------

--
-- 表的结构 `role`
--

CREATE TABLE `role` (
  `id` int(11) UNSIGNED NOT NULL,
  `role` varchar(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='后台角色';

-- --------------------------------------------------------

--
-- 表的结构 `rule`
--

CREATE TABLE `rule` (
  `id` int(11) UNSIGNED NOT NULL,
  `name` varchar(20) NOT NULL,
  `rule` text NOT NULL,
  `type` varchar(10) NOT NULL DEFAULT 'smart'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='智投广告投放规则';

-- --------------------------------------------------------

--
-- 表的结构 `safety`
--

CREATE TABLE `safety` (
  `adgroup_id` varchar(20) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- 表的结构 `smarcfg`
--

CREATE TABLE `smarcfg` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(24) NOT NULL,
  `rule_1` text NOT NULL,
  `rule_2` text NOT NULL,
  `rule_3` text NOT NULL,
  `rule_4` text NOT NULL,
  `begin_date` varchar(10) NOT NULL,
  `end_date` varchar(10) NOT NULL,
  `auto_acquisition_budget` int(11) NOT NULL DEFAULT '1000',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `corps` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- 表的结构 `statis`
--

CREATE TABLE `statis` (
  `id` int(11) UNSIGNED NOT NULL,
  `appid` varchar(50) NOT NULL,
  `period` varchar(10) NOT NULL,
  `dau` int(11) NOT NULL COMMENT '日活跃用户',
  `dnu` int(11) NOT NULL COMMENT '日新增用户',
  `reten1` int(11) NOT NULL COMMENT '次日留存',
  `reten1_rate` decimal(10,3) NOT NULL COMMENT '次日留存率',
  `reten7` int(11) NOT NULL COMMENT '7日留存',
  `reten7_rate` decimal(10,3) NOT NULL COMMENT '7日留存率',
  `reten15` int(11) NOT NULL COMMENT '15日留存',
  `reten15_rate` decimal(10,3) NOT NULL COMMENT '15日留存率',
  `reten30` int(11) NOT NULL COMMENT '30日留存',
  `reten30_rate` decimal(10,3) NOT NULL COMMENT '30日留存率',
  `ad_per` int(11) NOT NULL COMMENT '打开广告人数',
  `ad_cnt` int(11) NOT NULL COMMENT '打开广告次数',
  `ad_cnvalid` int(11) NOT NULL COMMENT '有效广告次数',
  `avg_dur` decimal(10,2) NOT NULL COMMENT '平均单次时长 秒',
  `avg_dur_per` decimal(10,2) NOT NULL COMMENT '人均时长 秒',
  `avg_cnt` decimal(10,2) NOT NULL COMMENT '人均次数',
  `avg_level` decimal(10,2) NOT NULL COMMENT '人均关卡数',
  `avg_ad_cnt` decimal(10,2) NOT NULL COMMENT '人均打开广告次数',
  `avg_ad_valid` decimal(10,2) NOT NULL COMMENT '人均有效打开次数',
  `level_person` text NOT NULL COMMENT '关卡人数',
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='数据统计';

-- --------------------------------------------------------

--
-- 表的结构 `uinfo`
--

CREATE TABLE `uinfo` (
  `id` int(11) UNSIGNED NOT NULL,
  `nickname` varchar(30) DEFAULT NULL COMMENT '昵称',
  `avatar` text COMMENT '头像',
  `gender` varchar(1) DEFAULT NULL COMMENT 'M:男 F:女',
  `country` varchar(30) DEFAULT NULL COMMENT '国家',
  `city` varchar(30) DEFAULT NULL COMMENT '城市',
  `age` int(11) DEFAULT NULL COMMENT '年龄',
  `unionid` varchar(50) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='用户列表';

-- --------------------------------------------------------

--
-- 表的结构 `user_tmp`
--

CREATE TABLE `user_tmp` (
  `id` int(11) UNSIGNED NOT NULL,
  `openid` varchar(50) NOT NULL,
  `os` varchar(10) NOT NULL COMMENT 'ios 或 android',
  `brand` varchar(20) NOT NULL COMMENT '手机品牌',
  `model` varchar(20) NOT NULL COMMENT '手机型号',
  `platform` varchar(20) NOT NULL COMMENT '宿主APP',
  `clickid` varchar(50) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- 表的结构 `videos`
--

CREATE TABLE `videos` (
  `id` int(11) UNSIGNED NOT NULL,
  `video_id` varchar(20) NOT NULL,
  `cover_id` varchar(20) NOT NULL,
  `intime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='视频表';

-- --------------------------------------------------------

--
-- 表的结构 `white`
--

CREATE TABLE `white` (
  `id` int(11) UNSIGNED NOT NULL,
  `openid` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='白名单';

--
-- 转储表的索引
--

--
-- 表的索引 `acc`
--
ALTER TABLE `acc`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`memo`);

--
-- 表的索引 `action`
--
ALTER TABLE `action`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`act`);

--
-- 表的索引 `admaster`
--
ALTER TABLE `admaster`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_account`
--
ALTER TABLE `ad_account`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`accounid`);

--
-- 表的索引 `ad_channel`
--
ALTER TABLE `ad_channel`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_creative_template`
--
ALTER TABLE `ad_creative_template`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_fund`
--
ALTER TABLE `ad_fund`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`period`);

--
-- 表的索引 `ad_log`
--
ALTER TABLE `ad_log`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_placemengroup`
--
ALTER TABLE `ad_placemengroup`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_platform_type`
--
ALTER TABLE `ad_platform_type`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_pos_publish`
--
ALTER TABLE `ad_pos_publish`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_pos_type`
--
ALTER TABLE `ad_pos_type`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_scene`
--
ALTER TABLE `ad_scene`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_schedule`
--
ALTER TABLE `ad_schedule`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`accounid`,`adgroup_id`) USING BTREE;

--
-- 表的索引 `ad_summary`
--
ALTER TABLE `ad_summary`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`period`);

--
-- 表的索引 `ad_tmp`
--
ALTER TABLE `ad_tmp`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `ad_user_type`
--
ALTER TABLE `ad_user_type`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `agency`
--
ALTER TABLE `agency`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD UNIQUE KEY `unikey` (`agency_id`);

--
-- 表的索引 `ai_task`
--
ALTER TABLE `ai_task`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`task_id`);

--
-- 表的索引 `app`
--
ALTER TABLE `app`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `app_scene`
--
ALTER TABLE `app_scene`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `app_subscribe`
--
ALTER TABLE `app_subscribe`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`gh`,`openid`,`template_id`) USING BTREE;

--
-- 表的索引 `app_templatemsg`
--
ALTER TABLE `app_templatemsg`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`template_id`);

--
-- 表的索引 `audien`
--
ALTER TABLE `audien`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `auto_cfg`
--
ALTER TABLE `auto_cfg`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`);

--
-- 表的索引 `chat`
--
ALTER TABLE `chat`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `coping`
--
ALTER TABLE `coping`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`content`);

--
-- 表的索引 `log`
--
ALTER TABLE `log`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `log_tmp`
--
ALTER TABLE `log_tmp`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`media_id`),
  ADD KEY `index` (`organization_id`);

--
-- 表的索引 `media_tag`
--
ALTER TABLE `media_tag`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `merchants`
--
ALTER TABLE `merchants`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `monetize`
--
ALTER TABLE `monetize`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`channel`,`og_user_type`,`reg_ds`,`day_delta`) USING BTREE;

--
-- 表的索引 `monetize_bak`
--
ALTER TABLE `monetize_bak`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`channel`,`pos_type`,`publisher_ad_pos`,`ad_platform_type`,`placemengroup_id`,`creative_template_id`,`og_user_type`,`reg_ds`,`day_delta`) USING BTREE;

--
-- 表的索引 `monitor`
--
ALTER TABLE `monitor`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`accounid`);

--
-- 表的索引 `normal_cfg`
--
ALTER TABLE `normal_cfg`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`);

--
-- 表的索引 `other_cfg`
--
ALTER TABLE `other_cfg`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`);

--
-- 表的索引 `pay`
--
ALTER TABLE `pay`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `penalty`
--
ALTER TABLE `penalty`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `permission`
--
ALTER TABLE `permission`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `plat`
--
ALTER TABLE `plat`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `profit`
--
ALTER TABLE `profit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`period`,`appid`,`trader`);

--
-- 表的索引 `punish`
--
ALTER TABLE `punish`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `retention`
--
ALTER TABLE `retention`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`channel`,`og_user_type`,`reg_ds`,`day_delta`) USING BTREE;

--
-- 表的索引 `retention_2025`
--
ALTER TABLE `retention_2025`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `retention_2026`
--
ALTER TABLE `retention_2026`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`channel`,`og_user_type`,`reg_ds`,`day_delta`) USING BTREE;

--
-- 表的索引 `retention_2027`
--
ALTER TABLE `retention_2027`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`channel`,`og_user_type`,`reg_ds`,`day_delta`) USING BTREE;

--
-- 表的索引 `retention_bak`
--
ALTER TABLE `retention_bak`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`channel`,`pos_type`,`publisher_ad_pos`,`ad_platform_type`,`placemengroup_id`,`creative_template_id`,`og_user_type`,`reg_ds`,`day_delta`) USING BTREE;

--
-- 表的索引 `reward`
--
ALTER TABLE `reward`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `roifirstday`
--
ALTER TABLE `roifirstday`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`og_user_type`,`data_ds`) USING BTREE;

--
-- 表的索引 `roifirstday_bak`
--
ALTER TABLE `roifirstday_bak`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`channel`,`pos_type`,`publisher_ad_pos`,`ad_platform_type`,`placemengroup_id`,`creative_template_id`,`og_user_type`,`data_ds`) USING BTREE;

--
-- 表的索引 `roitrace`
--
ALTER TABLE `roitrace`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`og_user_type`,`reg_ds`) USING BTREE;

--
-- 表的索引 `roitrace_bak`
--
ALTER TABLE `roitrace_bak`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`channel`,`pos_type`,`publisher_ad_pos`,`ad_platform_type`,`placemengroup_id`,`creative_template_id`,`og_user_type`,`reg_ds`) USING BTREE;

--
-- 表的索引 `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `rule`
--
ALTER TABLE `rule`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `safety`
--
ALTER TABLE `safety`
  ADD UNIQUE KEY `unikey` (`adgroup_id`);

--
-- 表的索引 `smarcfg`
--
ALTER TABLE `smarcfg`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`);

--
-- 表的索引 `statis`
--
ALTER TABLE `statis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`appid`,`period`);

--
-- 表的索引 `uinfo`
--
ALTER TABLE `uinfo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`unionid`);

--
-- 表的索引 `user_tmp`
--
ALTER TABLE `user_tmp`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`openid`);

--
-- 表的索引 `videos`
--
ALTER TABLE `videos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`video_id`);

--
-- 表的索引 `white`
--
ALTER TABLE `white`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unikey` (`openid`);

--
-- 在导出的表使用AUTO_INCREMENT
--

--
-- 使用表AUTO_INCREMENT `acc`
--
ALTER TABLE `acc`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `admaster`
--
ALTER TABLE `admaster`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_account`
--
ALTER TABLE `ad_account`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_channel`
--
ALTER TABLE `ad_channel`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_creative_template`
--
ALTER TABLE `ad_creative_template`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_fund`
--
ALTER TABLE `ad_fund`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_log`
--
ALTER TABLE `ad_log`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_placemengroup`
--
ALTER TABLE `ad_placemengroup`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_platform_type`
--
ALTER TABLE `ad_platform_type`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_pos_publish`
--
ALTER TABLE `ad_pos_publish`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_pos_type`
--
ALTER TABLE `ad_pos_type`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_scene`
--
ALTER TABLE `ad_scene`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_schedule`
--
ALTER TABLE `ad_schedule`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_summary`
--
ALTER TABLE `ad_summary`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_tmp`
--
ALTER TABLE `ad_tmp`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ad_user_type`
--
ALTER TABLE `ad_user_type`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `agency`
--
ALTER TABLE `agency`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ai_task`
--
ALTER TABLE `ai_task`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `app`
--
ALTER TABLE `app`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `app_scene`
--
ALTER TABLE `app_scene`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `app_subscribe`
--
ALTER TABLE `app_subscribe`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `app_templatemsg`
--
ALTER TABLE `app_templatemsg`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `audien`
--
ALTER TABLE `audien`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `auto_cfg`
--
ALTER TABLE `auto_cfg`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `chat`
--
ALTER TABLE `chat`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `coping`
--
ALTER TABLE `coping`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `log`
--
ALTER TABLE `log`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `log_tmp`
--
ALTER TABLE `log_tmp`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `media`
--
ALTER TABLE `media`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `media_tag`
--
ALTER TABLE `media_tag`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `merchants`
--
ALTER TABLE `merchants`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `monetize`
--
ALTER TABLE `monetize`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `monetize_bak`
--
ALTER TABLE `monetize_bak`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `monitor`
--
ALTER TABLE `monitor`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `normal_cfg`
--
ALTER TABLE `normal_cfg`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `other_cfg`
--
ALTER TABLE `other_cfg`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `pay`
--
ALTER TABLE `pay`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `penalty`
--
ALTER TABLE `penalty`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `permission`
--
ALTER TABLE `permission`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `plat`
--
ALTER TABLE `plat`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `profit`
--
ALTER TABLE `profit`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `punish`
--
ALTER TABLE `punish`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `retention`
--
ALTER TABLE `retention`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `retention_2025`
--
ALTER TABLE `retention_2025`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `retention_2026`
--
ALTER TABLE `retention_2026`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `retention_2027`
--
ALTER TABLE `retention_2027`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `retention_bak`
--
ALTER TABLE `retention_bak`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `reward`
--
ALTER TABLE `reward`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `roifirstday`
--
ALTER TABLE `roifirstday`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `roifirstday_bak`
--
ALTER TABLE `roifirstday_bak`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `roitrace`
--
ALTER TABLE `roitrace`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `roitrace_bak`
--
ALTER TABLE `roitrace_bak`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `rule`
--
ALTER TABLE `rule`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `smarcfg`
--
ALTER TABLE `smarcfg`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `statis`
--
ALTER TABLE `statis`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `uinfo`
--
ALTER TABLE `uinfo`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `user_tmp`
--
ALTER TABLE `user_tmp`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `videos`
--
ALTER TABLE `videos`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `white`
--
ALTER TABLE `white`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;
