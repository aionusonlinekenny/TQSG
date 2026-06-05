local bag = require("bag.Proto")



CG_VIP_OPEN_WINDOW = { --打开vip面板
}

vipDetail = { --vip奖励描述
  {"times", 1, "double"},     --描述所对应的次数
  {"showPos", 1, "bit", 8}, --显示位置
}

vipDetailInfo = {
  {"detail", 18, vipDetail},
  {"reward", 7, bag.ItemData}, --可领取的道具
  {"isValue", 7, "bit", 3},    --是否超值,0不超值，1超值
  {"isGet", 1, "int"},        --是否已领取
  {"chongzhi", 1, "int"},     --需充值多少才可领取
  {"image", 7, "int"}, --图片
  {"effect", 1, "int"}, --特效
  {"source", 1, "int"}, --内观
}

GC_VIP_LV_INFO = { --vip描述所对应的次数
  {"list", 14, vipDetailInfo},
}

CG_VIP_GET_REWARD = { --领取vip奖励
  {"vipLv", 1, "int"}
}
--vip文字描述
CG_GET_VIP_DETAIL = { --获取detail  
}
vipString = {
  {"showPos", 1, "bit", 8}, --显示位置
  {"detail", 1, "string"}, --文字描述
}
GC_VIP_DETAIL = {
  {"info", 30, vipString} 
}

CG_MONTH_CARD_OPEN = { --打开月卡界面
}

monthInfo = {
  {"reward", 6, bag.ItemData}, --可领取的道具
  {"needYuanbao", 1, "int"}, --所需元宝
  {"remainTime", 1, "int"}, --剩余时间，秒
  {"isGet", 1, "int"}, --今日奖励是否领取, 0是不可以领取，1是可领取，2是已领取
}

GC_MONTH_CARD_OPEN = {
  {"list", 2, monthInfo}, --第一个是黄金，第二个是至尊
}

CG_MONTH_CARD_JIHUO = { --激活月卡
  {"index", 1, "int"}, --第一个是黄金，第二个是至尊
  {"cnt", 1, "int"},  --购买数量
}

CG_MONTH_CARD_REWARD_GET = { --领取奖励
  {"index", 1, "int"}, --第一个是黄金，第二个是至尊
}

CG_MONTH_CARD_SEE_SPEC = { --查看特权，只有至尊才有
}

GC_MONTH_CARD_SEE_SPEC = {
  {"info", 1, "string", 256},
}








