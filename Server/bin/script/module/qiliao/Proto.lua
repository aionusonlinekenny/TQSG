
--要术信息
YaoShuInfo = {
  {"id", 1, "int"}, --要术id
  {"power", 1, "int"}, --战斗力
  {"nextPower", 1, "int"}, --战斗力
  {"desc", 2, "string"}, --技能描述
  {"needItem", 4, require("bag.Proto").ItemData}, --激活或者升级所需道具
  {"needYinliang", 1, "int"}, --激活或者升级所需道具
  {"lv", 1, "int"}, --buf等级
  {"name", 1, "string"}, --buf名字
  {"needLv", 1, "int"}, --需要的气疗技能等级
  {"status", 1, "int"}, --0未激活，1已激活，未佩戴，2已佩戴
  {"image", 1, "int"}, --buff图标
}
--发送要术列表
GC_YAOSHU_LIST = {
  {"info", 20, YaoShuInfo},
  {"skillPower", 1, "int"},  --技能加成总战力
  {"skill", 1, require("skill.Proto").SkillData},  -- 主技能信息
  {"skillItem", 5, require("bag.Proto").ItemData}, --升级技能所需道具
}
--更新要术
GC_UPDATE_YAOSHU = {
  {"info", 1, YaoShuInfo},
  {"skillPower", 1, "int"}, --技能加成总战力
  {"skill", 1, require("skill.Proto").SkillData},  -- 主技能信息
  {"skillItem", 5, require("bag.Proto").ItemData}, --升级技能所需道具
}
--升级要术
CG_UPGRADE_YAOSHU_SKILL = {
  {"id", 1, "int"}, --要术id
}
--激活要术
CG_JIHUO_YAOSHU_SKILL = {
  {"id", 1, "int"}, --要术id
} 
--要术状态更改
CG_CHANGE_YAOSHU_STATUS = {
  {"id", 1, "int"}, --要术id
}
--激活气疗技能
CG_JIHUO_QILIAO_SKILL = {
}
CG_UPGRADE_QILIAO_SKILL = {
}
