
--活动类型
ACT_TYPE_SHUANGBEI                                  = 1  -- 双倍爽翻天
ACT_TYPE_WORLDBOSS                                  = 2  -- 世界boss
ACT_TYPE_DAILY_GIFT_ACT                             = 3  -- 开服豪礼
ACT_TYPE_LV_RANK_ACT                                = 4  -- 等级争霸
ACT_TYPE_HORSE_RANK_ACT                             = 5  -- 铁骑争霸
ACT_TYPE_SB_RANK_ACT                                = 6  -- 神兵争霸
ACT_TYPE_POWER_RANK_ACT                             = 7  -- 战力争霸
ACT_TYPE_PET_RANK_ACT                               = 8  -- 神将争霸
ACT_TYPE_KING_RANK_ACT                              = 9  -- 王者争霸
ACT_TYPE_LIMIT_BUY_ACT                              = 10 -- 珍品抢购
ACT_TYPE_DRAW_ACT                                   = 11 -- 至尊抽奖
ACT_TYPE_WILDBOSS                                   = 12 -- 野外BOSS
ACT_TYPE_WSSL_ACT                                   = 13 -- 武圣试炼场
ACT_TYPE_JZWAR_ACT                                  = 14 -- 荆州争夺战
ACT_TYPE_DATI_ACT                                   = 15 -- 智斗群雄
ACT_TYPE_ARMY_RIOT                                  = 16 -- 叛军暴动
ACT_TYPE_GMTX_ACT                                   = 17 -- 古墓探险
ACT_TYPE_HORSE_FIGHT_ACT                            = 18 -- 铁骑争锋
ACT_TYPE_DHFIGHT_ACT                                = 19 -- 大汉格斗场
ACT_TYPE_CCJJ                                       = 20 -- 草船借箭 

OPERATEACT_TYPE_CHONGZHIREBATE                      = 1  -- 充值返利
OPERATEACT_TYPE_CHONGZHIDRAW                        = 2  -- 充值抽奖
OPERATEACT_TYPE_CHONGZHIRANK                        = 3  -- 充值排行
OPERATEACT_TYPE_LIMITBUY                            = 4  -- 珍品抢购
OPERATEACT_TYPE_SHENBING                            = 5  -- 神兵强化
OPERATEACT_TYPE_PET                                 = 6  -- 神将培养
OPERATEACT_TYPE_HORSE                               = 7  -- 铁骑升级
OPERATEACT_TYPE_BAOWU                               = 8  -- 宝物升级
OPERATEACT_TYPE_EQUIPSTAGE                          = 9  -- 装备升阶
OPERATEACT_TYPE_EQUIPQUALITY                        = 10 -- 装备提品
OPERATEACT_TYPE_EQUIPPOWER                          = 11 -- 装备战力
OPERATEACT_TYPE_QPOINT                              = 12 -- Q点彩票
OPERATEACT_TYPE_CRITDRAW                            = 13 -- 暴击轮盘
OPERATEACT_TYPE_COPYFAST                            = 14 -- 副本速成
OPERATEACT_TYPE_ACTIVITYPLAY                        = 15 -- 活动畅玩
OPERATEACT_TYPE_PATARANK                            = 16 -- 过关斩将
OPERATEACT_TYPE_LVRANK                              = 17 -- 等级排名
OPERATEACT_TYPE_GOODPK                              = 18 -- 爽快竞技
OPERATEACT_TYPE_BOUNTYDOUBLE                        = 19 -- 悬赏翻倍
OPERATEACT_TYPE_DUOBAODOUBLE                        = 20 -- 夺宝翻倍
OPERATEACT_TYPE_PAYDRAW                             = 21 -- 消费抽奖
OPERATEACT_TYPE_HOLIDAYGIFT                         = 22 -- 节日礼包
OPERATEACT_TYPE_CHONGZHIXBACKY                      = 23 -- 充X返Y

--活动状态
ACT_STATE_READY                                     =   0   --准备开放中
ACT_STATE_BEFORESTART                               =   1   --预告状态
ACT_STATE_RUNNING                                   =   2   --进行中
ACT_STATE_ENDED                                     =   3   --结束

--活动参与条件类型
ACT_CONDITION_MORETHAN_LV                           =   1   --等级
ACT_CONDITION_MORETHAN_YUANBAO                      =   2   --元宝

--活动参数类型
ACT_ARGS_MAPID                                      =   1   --地图ID
ACT_ARGS_MONSTERID                                  =   2   --怪物ID
ACT_ARGS_MONSTERBODYID                              =   3   --怪物形象ID
ACT_ARGS_MONSTER_NAMEICON                           =   4   --怪物名字ID
ACT_ARGS_MONSTER_POSX                               =   5   --怪物X坐标
ACT_ARGS_MONSTER_POSY                               =   6   --怪物Y坐标
ACT_ARGS_MONSTER_COPYID                             =   7   --copyID


--开服活动类型（逻辑用）
DAILY_GIFT_ACT = 1  --开服豪礼
LV_RANK_ACT = 2     --等级争霸
HORSE_RANK_ACT = 3  --铁骑争霸
SB_RANK_ACT = 4     --神兵争霸
POWER_RANK_ACT = 5  --战力争霸
PET_RANK_ACT = 6    --神将争霸
KING_RANK_ACT = 7   --王者争霸
LIMIT_BUY_ACT = 8   --珍品抢购
DRAW_ACT = 9        --至尊抽奖

--王者争霸奖励幻化坐骑id
KING_RANK_REWARD_HORSE_ID = 32
--奖励
REWARD_NOT_CAN_GET = 0          --不可以领取
REWARD_CAN_GET = 1              --可领取
REWARD_ALREADY_GET = 2          --已领取
