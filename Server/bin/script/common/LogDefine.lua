--类型 偏移值
TYPE = {
    item		= 10000,			-- 道具
    yuanbao		= 20000,			-- 元宝
    yinliang	= 30000,			-- 铜币
    bind_yuanbao		= 40000,-- 绑定元宝
    zhangong  = 50000, --战功
    honor       =       60000,  --荣誉
    prestige    =       70000,  --威望
}

--操作定义 注意 这里的定义的value上线以后只能从后面增加 原来的value不能改变
DEFINE = {
    item_use	                = 1,		-- 道具双击使用
    mail			            = 2,		-- 邮件附件
    pickup			            = 4,		-- 拾取
    sit				            = 5,		-- 打坐
    relive			            = 6,		-- 用铜币复活
    gm				            = 7,		-- gm
    enter_copy		            = 8,		-- 进入副本
    collect			            = 9,		-- 采集
    discard                     = 10,       -- 丢弃
    add_cap                     = 11,       -- 扩展背包
    shop_buy_item               = 12,       -- 商店购买
    npc_sell                    = 13,       -- 商店出售
    npc_rebuy                   = 14,       -- 从商店回购
    task_reward                 = 15,       -- 任务奖励
    xilian                      = 16,       -- 洗练
    hecheng                     = 17,       -- 合成
    qianghua                    = 18,       -- 强化
    shengjie                    = 19,       -- 升阶
    tipin                       = 20,       -- 提品
    xiangqiang                  = 21,       -- 镶嵌
    shenbing_deng               = 22,       -- 神兵强化点灯
    shenbing_star               = 23,       -- 神兵升星

    horse                       = 24,       -- 坐骑
    family_create               = 25,       -- 创建军团
    refresh_bounty              = 26,       -- 刷新悬赏任务
    complete_bounty             = 27,       -- 立即完成悬赏任务
    grid_over_time              = 28,       -- 超过有效期
    shenbing_active             = 29,       -- 神兵激活
    skill_upgrade               = 30,       -- 技能升级
    task_fly                    = 31,       -- 任务飞
    item_libao                  = 32,       -- 礼包使用
    task_daily                  = 33,       -- 立即完成日常任务
    item_relive                 = 34,       -- 立即复活
    family_store                = 35,       -- 军团仓库
    fulidating                  = 36,       -- 福利大厅
    rmbSmelt                    = 37,       -- 元宝熔炼
    actvalue                    = 38,       -- 活跃度
    monthCard                   = 39,       -- 月卡
    vip                         = 40,       -- vip
    pata                        = 41,       -- 爬塔
    task_daily_add              = 42,       -- 增加日常任务
    task_bounty_add             = 43,       -- 增加悬赏任务
    familyContribution          = 44,       -- 军团捐献
    flushcontributionshop       = 45,       -- 军团贡献限购商店刷新
    family_contributionshop_buy = 46,       -- 军团贡献商店购买
    copy_add                    = 47,       -- 增加副本次数
    pet                         = 48,       -- 神将
    mysteryshopFlush            = 49,       -- 珍宝商店刷新
    mysteryshopBuy              = 50,       -- 珍宝商店购买
    pay                         = 52,       -- 充值礼包
    shenbing_feed               = 53,       -- 神兵培养
    system                      = 54,       -- 系统开启
    kaifuAct                    = 55,       -- 开服活动
    market                      = 56,       -- 寄售
    chat                        = 57,       -- 聊天扣喇叭
    copy_process_reward         = 58,       -- 副本目标获得奖励
    jingzhou_copy               = 59,       -- 荆州争夺战
    shenbing_jueji              = 60,       -- 神兵绝技
    market_reback               = 61,       -- 寄售回收
    offlinepk                   = 62,       -- 离线竞技
    kaifu_qianggou              = 63,       -- 开服珍品抢购
	jzwarforageadd			    = 64, 		-- 荆州争夺战粮草采集
    jzwarforagedel              = 65,       -- 荆州争夺战粮草交献
    familyonhook                = 66,       -- 军团挂机时间购买
    yellow                      = 67,       -- 黄钻
    jzwarbackblood              = 68,       -- 锦州争夺战回血 
    baowu                       = 69,       -- 宝物
    family_copy                 = 70,       -- 军团副本
    monsterCorpse               = 71,       -- 挖怪物尸体
    yunyingAcvity               = 72,       -- 运营活动
    tgp							= 73,       -- TGP礼包
    findRes                     = 74,       -- 资源找回
    familywarbackblood          = 75,       -- 军团战场回血 
    chongzhipresent				= 76,       -- 充值壕礼
    blue                        = 77,       -- 蓝钻
    dateactholidaygift          = 78,       -- 定时活动
    complexactholidaygift       = 79,       -- 合服活动 
    horse_feed                  = 80,       -- 坐骑培养
    dateactchongzhixbacky       = 81,       -- 充值X返Y
    daily_gift                  = 82,       -- 每日壕礼
    armouractive                = 83,       -- 战甲激活
    armourupdate                = 84,       -- 战甲升级
    qiliao                      = 85,       -- 气疗系统
    level3366                   = 86,       -- 3366每日礼包
    familytaoyuan               = 87,       -- 军团桃园结义供奉
    armourstarupdate            = 89,       -- 战甲升星
    official                    = 90,       -- 军衔
    armourfeed                  = 90,       -- 战甲培养
}

HUMAN_LOST =
{
    ENTRANCE = 0,				-- 入口请求
    CREATE_ROLE_FINISH = 1,     -- 完成创建角色
    FINISH_FIRST_TASK = 2,      -- 完成首个任务 播放开场动画
    FINISH_SECOND_TASK = 3,     -- 完成第二个任务
}

TASK_ACTION =
{
    ACCEPT = 0,					-- 接受任务
    FINISH = 1,					-- 完成任务
    ABANDON = 2,				-- 放弃任务
}

STORE_ACTION =
{
    INPUT_TO_STORE = 1,			-- 放入仓库
    OUTPUT_FROM_STORE = 2,		-- 从仓库取出
}

FAMILY_ENTER_ACTION = {
    ETNER = 1,					-- 进入
    EXIT = 2,					-- 退出
}

FAMILY_CONTRIBUTION_ACTION = {
    GET_CONTRIBUTE = 1,			--通过捐献获得
    GET_COMBAT = 2,				--通过军团战获得
    USE_BUY = 3,				--用于军团商店
    USE_SKILL = 4,				--用于军团技能升级
}

TEAM = {
    ENTER = 1,					--进入
    EXIT = 2,					--退出
}

FRIEND  = {
    ADD = 1,					--加好友
    DEL = 2,					--删好友
}

COPY_ACTION = {
    BEGIN = 1,					--开始
    EXIT = 2,					--退出
}

MIDDLE_ACTION = {
  SET_MIDDLE_FLAG_0 = 0,      -- 设置跨服标志为nil
  SET_MIDDLE_FLAG_1 = 1,      -- 设置跨服标志为1
  SET_MIDDLE_FLAG_0_TIMEOUT = 2,  -- 设置跨服标志为nil 登录跨服超时
  SET_MIDDLE_FLAG_0_ADMIN = 3,  -- 设置跨服标志为nil 后台设置
}
