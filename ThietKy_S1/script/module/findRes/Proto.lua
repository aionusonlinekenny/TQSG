

FindResource = {
  {"id", 1, "int"}, --副本或者活动id
  {"reward", 2, require("bag.Proto").ItemData}, --奖励,1是免费奖励，2是元宝奖励
  {"freeCnt", 1, "bit", 8},     --免费找回次数
  {"yuanbaoCnt", 1, "bit", 8},   --元宝找回次数
  {"needYuanbao", 1, "int"}, --单次所需元宝
  {"image", 3, "int"}, --活动图片,1是文字，2是图片
  {"canFindDay", 1, "bit", 3}, --可找回天数
}
--副本找回
GC_COPY_FIND_INFO = {
  {"info", 15, FindResource},
  {"isFirstLogin", 1, "bit", 3}, --是否是首次登陆，0 不是，1 是
}
--活动找回
GC_ACT_FIND_INFO = {
  {"info", 15, FindResource},
  {"isFirstLogin", 1, "bit", 3}, --是否是首次登陆，0 不是，1 是
}
--找回资源
CG_FIND_RES = {
  {"type", 1, "int"}, --类型，1是副本找回，2是活动找回，3,经验找回
  {"isFree", 1, "int"}, --是否免费，0免费，1不免费
  {"id", 1, "int"}, --副本或者活动id， 999999代表全部找回
}

GC_EXP_FIND_INFO = {
  {"exp", 1, "int"}, --可找回经验
  {"hour", 1, "bit", 8}, --可找回的小时
  {"needYuanbao", 1, "int"}, --双倍找回所需元宝
}
