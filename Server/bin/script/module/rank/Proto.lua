
sbRankInfo = {
  {"name", 1, "string"}, --名字
  {"uuid", 1, "string"}, --uuid
  {"sbPower", 1, "int"}, --神兵战力
  {"sbName", 1, "string"}, --神兵名字
  {"blue", 1, "string"}, --蓝钻信息
  {"args", 1, "int"}, --其他信息
}
powerRankInfo = {
  {"name", 1, "string"}, --名字
  {"uuid", 1, "string"}, --uuid
  {"familyName", 1, "string"}, --军团名称
  {"power", 1, "int"},
  {"blue", 1, "string"}, --蓝钻信息
  {"args", 1, "int"}, --其他信息
}
horseRankInfo = {
  {"name", 1, "string"}, --名字
  {"uuid", 1, "string"}, --uuid
  {"horseLv", 1, "int"}, --坐骑等级
  {"horsePower", 1, "int"}, --坐骑战力
  {"horseName", 1, "string"}, --神兵名字  
  {"blue", 1, "string"}, --蓝钻信息
  {"args", 1, "int"}, --其他信息
}
lvRankInfo = {
  {"name", 1, "string"}, --名字
  {"uuid", 1, "string"}, --uuid
  {"lv", 1, "int"}, --等级
  {"familyName", 1, "string"}, --军团名称
  {"sex", 1, "int"},--性别
  {"blue", 1, "string"}, --蓝钻信息
  {"args", 1, "int"}, --其他信息
}

petRankInfo = {
  {"name", 1, "string"}, --名字
  {"uuid", 1, "string"}, --uuid
  {"petName", 1, "string"}, --神将名字
  {"petStage", 1, "int"}, --神将等阶
  {"petPower", 1, "int"}, --军团名称
  {"blue", 1, "string"}, --蓝钻信息
  {"args", 1, "int"}, --其他信息
}

baowuRankInfo = {
  {"name", 1, "string"}, --名字
  {"uuid", 1, "string"}, --uuid
  {"baowuName", 1, "string"}, --宝物名字
  {"baowuStar", 1, "int"}, --宝物星级
  {"baowuPower", 1, "int"}, --军团名称
  {"blue", 1, "string"}, --蓝钻信息
  {"args", 1, "int"}, --其他信息
}

GC_COMMON_RANK_LIST = { --返回单个榜数据
  {"myRank", 1, "int"}, --个人排行榜第几名
  {"sblist", 50, sbRankInfo},
  {"powerlist", 50, powerRankInfo},
  {"horselist", 50, horseRankInfo},
  {"lvlist", 50, lvRankInfo},
  {"petlist", 50, petRankInfo},
  {"baowulist", 50, baowuRankInfo}
}

GC_FIRST_RANK_LIST = { --返回总览
  {"sblist", 2, sbRankInfo},
  {"powerlist", 2, powerRankInfo},
  {"horselist", 2, horseRankInfo},
  {"lvlist", 2, lvRankInfo},
  {"petlist", 2, petRankInfo},
  {"baowulist", 2, baowuRankInfo}
}

CG_GET_FIRST_RANK = { --请求总览
}

CG_GET_COMMON_RANK_INFO = { --得到普通排行榜数据
  {"type", 1, "int"}, --榜单类型， 1等级,2战力,3神兵,4铁骑
}

CG_RANK_WORSHIP = { --膜拜
  {"uuid", 1, "string"}, --膜拜的人的uuid
  {"type", 1, "int"}, --排行榜类型
}

GC_RANK_CHECK_OTHER = {
  {"worshipTimes", 1, "int"}, --被膜拜次数
  {"viewInfo",  1,  require("scene.Proto").ViewInfo}, --人物信息
  {"familyName", 1, "string"}, --军团名字
}
CG_RANK_CHECK_OTHER = { --查看别人
  {"uuid", 1, "string"},
  {"rankDefine", 1, "int"}, --排行榜类型
}

LW_CHECK_RANK_CHANGE = {--战力变更
  {"type", 1, "int"}, --类型，按照define的类型来区分
  {"otherInfo", 1, "int"}, --类型，按照define的类型来区分
}

CG_GET_PATA_RANK = { --请求过关斩将排行榜
}
pataRankInfo ={
  {"name", 1, "string"}, --名字
  {"uuid", 1, "string"}, --uuid
  {"sex", 1, "int"}, --性别
  {"pata_max", 1, "int"}, --最大爬塔层数
  {"blue", 1, "string"}, --蓝钻信息
}
GC_GET_PATA_RANK = {
  {"myRank", 1, "int"}, --我的排名
  {"patalist", 50, pataRankInfo}
}
CG_PATA_FIRST_RANK = {  
}
GC_PATA_FIRST_RANK = {
  {"first", 2, pataRankInfo}
}