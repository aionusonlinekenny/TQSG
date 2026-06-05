

CG_MARKET_QUERY = {
  {"page", 1, "int"},   --哪一页，从1开始
  {"keyword", 1 , "string"},  --关键字，模糊搜索,默认为""
  {"config_pos", 1, "int"}, --市场左边栏目的下标，从1开始，填0表示所有栏目
  {"sort", 1, "int"},  --排序类型，1,2是按物品颜色，3,4是按照总价，5,6是按照剩余时间,先降序序再升序
}

MarketData = {
  {"market_uuid", 1 , "string"},
  {"yuanbao", 1, "int"}, --所需元宝
  {"left_time", 1, "int"},  --下架的剩余时间
  {"grid", 1, require("bag.Proto").ItemData},
  {"isMine", 1, "int"}, --是否是自己的
}


GC_MARKET_QUERY = {
  {"page", 1, "int"},--当前页
  {"page_total", 1, "int"},   --共有多少东西在市场上
  {"market_data", 7, MarketData}
}


CG_MARKET_QUERY_ME = { --查询自己售卖的，我要寄售界面
  {"sort", 1, "int"}, 
}

GC_MARKET_QUERY_ME = { --自己寄售的商品
  {"market_data", 20, MarketData}
}

CG_MARKET_PICK = { --购买，下架
  {"market_uuid", 1, "string"}
}

CG_MARKET_SELL = {--出售道具
  {"bagPos", 1, "int"}, --背包位置
  {"yuanbao", 1, "int"}, --元宝
  {"cnt", 1, "int"}, --数量
}

GC_MARKET_STATUS = {
  {"status", 1, "int"}, --1寄售成功，2寄售失败,3下架成功,4购买成功
}