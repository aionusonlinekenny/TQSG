



-- 人物attr

LEVEL = 501							--等级
HP_MAX = 502						--生命值
MP_MAX = 503						--气力值
EXP = 504							  --经验值
EXP_MAX = 505						--经验最大值
YINLIANG = 506					--铜币
YUANBAO = 508						--元宝
BIND_YUANBAO = 509			--绑定元宝
ZHANDOULI = 510					--战斗力
ZHANGONG  = 511         --战功值
AWAKE_VALUE = 512       --觉醒值
WUSHUANG    = 513       --无双值
ZHANGONG_MAX = 514      --最大战功值
ZHANGONG_HISTORY = 515  --历史战功值
MAX_AWAKE_VALUE = 516   --人物最大决觉醒值
JUMP_VALUE = 517        --跳跃值
JUMP_VALUE_MAX = 518    --最大跳跃值
TOTAL_EQUIP_POWER = 519 --所有装备战力
HISTORY_CHONGZHI = 520  --累计充值
VIP_LEVEL       =521    --vip等级
SHENBING_ID     =522    --当前神兵ID
PRESTIGE            =   523     --威望
PRESTIGE_MAX        =   524     --威望最大值
PRESTIGE_HISTORY    =   525     --累计威望值
RONGYU              =   526     --荣誉值
DAILY_CHONGZHI      =   527     --每日累计充值
DAILY_COST_YUANBAO  =   528     --每日消费

ATK = 1								--攻击力
DEF = 2								--防御力
HP = 3								--生命值
MP = 4								--气力值
HP_RECOVER = 5        --生命回复
MP_RECOVER = 6			  --气力回复
HIT = 7								--命中值
SHANBI = 8						--闪避值
BAOJI = 9							--暴击值
RENXING = 10					--韧性值
GEDANG_RATE = 11			--格挡几率
GEDANG = 12						--格挡值
BAOJI_UP = 13					--暴击伤害
BAOJI_DOWN = 14						--暴伤减免
ATK_YAZHI = 15						--攻击压制
DEF_YAZHI = 16						--防御压制
HUJIA_CT  = 17						--护甲穿透
DIKANG_CT = 18						--抵抗穿透
MONSTER_KX = 19						--怪物免伤
MENGJIANG_KX = 20					--猛将免伤
SHENMOU_KX   = 21					--神谋免伤
XUNYING_KX = 22						--疾风免伤
GIDDY      = 23           --眩晕值
GIDDY_KX   = 24           --抗晕值
LUOMA      = 25           --落马值
QISHU      = 26           --骑术值
SPEED_RATE = 27						--移动速度
HP_RATE = 28						  --治疗效果

EQUIP_BASE_ATTR_UP = 29				--基础属性

ATK_RATE = 30						--攻击
DEF_RATE = 31						--防御
HP_MAX_RATE = 32					--生命
KILL_MONSTER_EXP_ADD = 33			--杀怪经验
PUT_ON_LEVEL_DOWN = 34				--穿戴等级降低
SKILL_LEVEL_UP = 35					--所有技能等级
SKILL_COOL_DOWN = 36				--技能冷却降低
SKILL_HURT_UP = 37					--技能伤害提升
SPEED = 38							    --移动速度
KILL_MONSTER_EXP_ADD_RATE = 39		--杀怪经验
MAKE_SHANGHAI_RATE = 40				--伤害加深
RECV_SHANGHAI_RATE = 41				--伤害减免
ATTR_DODGE_RATE     = 42     --闪避几率
ATTR_HIT_RATE     = 43       --命中几率
ATTR_BAO_JI_RATE    = 44     --暴击几率
ATTR_DEF_REN_XING_RATE  = 45 --抗暴几率 

HUIXIN_RATE         = 46     --会心一击
ZHUOYUE_RATE        = 47     --卓越一击
MULTI_BAOJI_RATE    = 48     --双倍暴击
FENG_ATK           = 49     --风属性攻击
FENG_KX             = 50     --风属性抗性
FIRE_ATK           = 51     --火属性攻击
FIRE_KX             = 52     --火属性抗性
WATER_ATK          = 53     --水属性攻击
WATER_KX            = 54     --水属性抗性
LEI_ATK            = 55     --雷属性攻击
LEI_KX              = 56     --雷属性抗性
ALL_ATTR_ATK        = 57     --全属性攻击
ALL_ATTR_KX        = 58     --全属性抗性
ALL_GEM_ATTR       = 59     --宝石属性

HORSE_LEVEL_ATTR_UP_RATE = 122		--坐骑等级属性
HORSE_SPEED_RATE = 123				    --坐骑移动速度
PICK_YINLIANG_ADD = 124				--拾取铜币数量

PET_DAMANGE_RATE = 125				--神将造成伤害百分比加成

--技能等级相关
SKILL_ATTR_1    = 201       --淬火怒击技能等级
SKILL_ATTR_2    = 202       --铁骑狂奔技能等级
SKILL_ATTR_3    = 203       --横扫千军技能等级
SKILL_ATTR_4    = 204       --全军突击技能等级
SKILL_ATTR_5    = 211       --暗焰狂风技能等级
SKILL_ATTR_6    = 212       --天妒噬焰技能等级
SKILL_ATTR_7    = 213       --魔羽鬼行技能等级
SKILL_ATTR_8    = 214       --遗计定天技能等级
SKILL_ATTR_9    = 221       --迅影疾风技能等级
SKILL_ATTR_10   = 222       --神亭酣战技能等级
SKILL_ATTR_11   = 223       --笃烈天义技能等级
SKILL_ATTR_12   = 224       --狂歌幻武技能等级
SKILL_ATTR_13   = 231       --龙胆狂击技能等级
SKILL_ATTR_14   = 232       --猛龙穿刺技能等级
SKILL_ATTR_15   = 233       --见龙卸甲技能等级
SKILL_ATTR_16   = 234       --霸龙天枪技能等级
SKILL_ATTR_17   = 241       --丽彩流光技能等级
SKILL_ATTR_18   = 242       --闭月羞花技能等级
SKILL_ATTR_19   = 243       --离魂突袭技能等级
SKILL_ATTR_20   = 244       --虹天裂锤技能等级

 
-- 人物其他属性（注意：无法从attr属性里获取以下属性,因为战斗公式需要计算双方属性）
SHANG_HAI_JIA_SHEN = 1001				--伤害加深率
HIT_RATE = 1002							    --命中几率
BAO_JI_RATE = 1003						  --暴击几率
BAO_JI_RATE_ADDITION = 1004				--暴击百分比加成
SHANG_HAI_JIAN_MIAN = 1005				--伤害减免率
DODGE_RATE = 1006						--闪避几率
DEF_REN_XING_RATE = 1007				--抗暴几率
MONSTER_KANG_XING_JIAN_SHANG = 1008		--怪物免伤减伤率
MENGJIANG_KANG_XING_JIAN_SHANG = 1009		--猛将免伤减伤率
SHENMOU_KANG_XING_JIAN_SHANG = 1010	    --神谋免伤减伤率
XUNYING_KANG_XING_JIAN_SHANG = 1011		  --讯影免伤减伤率
GIDDY_RATE = 1012           --眩晕几率
GIDDY_KX_RATE = 1013        --抗晕几率
LUOMA_RATE = 1014           --落马几率
QISHU_RATE = 1015           --抗落马几率



KEY_ADD_RATE = {
	[GEDANG_RATE] = true,
	[BAOJI_UP] = true,
	[BAOJI_DOWN] = true,
	[HUJIA_CT] = true,
	[DIKANG_CT] = true,
	[SPEED_RATE] = true,
	[HP_RATE] = true,
	[EQUIP_BASE_ATTR_UP] = true,
	[ATK_RATE] = true,
	[DEF_RATE] = true,
	[HP_MAX_RATE] = true,
	[SKILL_HURT_UP] = true,
	[KILL_MONSTER_EXP_ADD_RATE] = true,
	[SHANG_HAI_JIA_SHEN] = true,
	[HIT_RATE] = true,
	[BAO_JI_RATE]= true,
	[BAO_JI_RATE_ADDITION] = true,
	[SHANG_HAI_JIAN_MIAN] = true,
	[DODGE_RATE] = true,
	[DEF_REN_XING_RATE] = true,
	[MONSTER_KANG_XING_JIAN_SHANG] = true,
	[MENGJIANG_KANG_XING_JIAN_SHANG] = true,
	[SHENMOU_KANG_XING_JIAN_SHANG] = true,
	[XUNYING_KANG_XING_JIAN_SHANG] = true, 
	[ATTR_DODGE_RATE] = true,
	[ATTR_HIT_RATE] = true,
	[ATTR_BAO_JI_RATE] = true,
	[ATTR_DEF_REN_XING_RATE] = true,
	[HORSE_LEVEL_ATTR_UP_RATE] = true,
	[HORSE_SPEED_RATE] = true,	
	[PET_DAMANGE_RATE] = true,
	[GIDDY_RATE] = true,
  [GIDDY_KX_RATE] = true,
  [LUOMA_RATE] = true,
  [QISHU_RATE] = true,
  [MAKE_SHANGHAI_RATE] = true,
  [RECV_SHANGHAI_RATE] = true,
  [HUIXIN_RATE] = true,
  [ZHUOYUE_RATE] = true,
  [MULTI_BAOJI_RATE] = true,
  [ALL_GEM_ATTR] = true,
}
