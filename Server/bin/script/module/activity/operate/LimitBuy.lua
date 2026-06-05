local Msg = require("core.Msg")
local LimitBuyExcel = require("excel.OperateActivity").limitBuy
local Grid = require("bag.Grid")
local ObjHuman = require("core.ObjHuman")
local BagLogic = require("bag.BagLogic")
local Broadcast = require("broadcast.Broadcast")
local Lang = require("common.Lang")
local OperateActFL = require("activity.OperateActFL")
local HtmlUtil = require("common.HtmlUtil")
local Log = require("common.Log")
local ShopHelp = require("shop.ShopHelp")

function open(human, id, type, num, type1)
  local sendMsg = Msg.gc.GC_YUNYING_LIMIT_BUY
  local activityNum
  if type == 2 then
    activityNum = OperateActFL.onGetTomorrowActRuleID(id)
  else
    activityNum = OperateActFL.onGetCurActRuleID(id)    
  end
  local activity = LimitBuyExcel[activityNum]
  if not activity then
    return
  end
  sendMsg.info[0] = #activity.isShow
  local cache = {}
  for i=1,#activity.isShow do
    sendMsg.info[i].isShow = activity.isShow[i]
    sendMsg.info[i].limitCnt = activity.limitCnt[i]
    Grid.create(cache, activity.reward[i][1], activity.reward[i][2])
    Grid.makeItem(cache, sendMsg.info[i].reward, 0, human)
    sendMsg.info[i].buyCnt = human.db.YYLimitBuyTimes[i - 1]
    sendMsg.info[i].oldPrice = activity.oldPrice[i]
    sendMsg.info[i].newPrice = activity.newPrice[i]
    sendMsg.info[i].activityId = activity.activityId[i] or 0
    sendMsg.info[i].isWorth = activity.isWorth[i]
    sendMsg.info[i].salesCnt = 0
  end  
  sendMsg.type = type or type1 or 1
  Msg.send(sendMsg, human.fd)
end

function dabiaoOpen(human, id, type)
  local sendMsg = Msg.gc.GC_YUNYING_DABIAO_LIMIT_BUY
  local activityNum = 999999  
  local activity = LimitBuyExcel[activityNum]
  if not activity then
    return
  end
  sendMsg.info[0] = #activity.isShow
  local cache = {}
  for i=1,#activity.isShow do
    sendMsg.info[i].isShow = activity.isShow[i]
    sendMsg.info[i].limitCnt = activity.limitCnt[i]
    Grid.create(cache, activity.reward[i][1], activity.reward[i][2])
    Grid.makeItem(cache, sendMsg.info[i].reward, 0, human)
    sendMsg.info[i].buyCnt = human.db.YYLimitBuyTimes[20 + i - 1]
    sendMsg.info[i].oldPrice = activity.oldPrice[i]
    sendMsg.info[i].newPrice = activity.newPrice[i]
    sendMsg.info[i].activityId = activity.activityId[i] or 0
    sendMsg.info[i].isWorth = activity.isWorth[i]
    sendMsg.info[i].salesCnt = 0
  end  
  sendMsg.type = type or 1
  Msg.send(sendMsg, human.fd)
end


function getReward(human, id, index, relateId)
  local activityNum 
  if relateId and relateId ~= 0 then
    activityNum = 999999
  else
    activityNum = OperateActFL.onGetCurActRuleID(id)
  end
  local activity = LimitBuyExcel[activityNum]
  if not activity then
    return
  end
  if activity.limitCnt[index] - human.db.YYLimitBuyTimes[index-1] <= 0 then
    return
  end
  
  if ObjHuman.getYuanbao(human) < activity.newPrice[index] then    
    return ShopHelp.onNoRMB(human)
  end
  
  if not BagLogic.checkCanAddItem(human, activity.reward[index][1], 1, activity.reward[index][2]) then
    return Broadcast.sendBroadcast(human, Lang.DOWN, Lang.YUNYING_BAG_NOT_ENOUGH)
  end
  ObjHuman.decYuanbao(human, activity.newPrice[index], "yunyingAcvity")
  BagLogic.addItem(human, activity.reward[index][1], 1, activity.reward[index][2], "yunyingAcvity")
  if relateId and relateId ~= 0 then  
    human.db.YYLimitBuyTimes[20 + index-1] = human.db.YYLimitBuyTimes[20 + index-1] + 1
  else
    human.db.YYLimitBuyTimes[index-1] = human.db.YYLimitBuyTimes[index-1] + 1
  end
  if relateId and relateId ~= 0 then
    dabiaoOpen(human, id)
  else
    open(human, id)
  end
  local cache = {}
  Grid.create(cache, activity.reward[index][1], activity.reward[index][2])
  local str = string.format(Lang.YUNYING_LIMIT_BUY_BRO, HtmlUtil.fontName(human.name, human._id), HtmlUtil.fontItem(cache), human._id)
  Broadcast.sendBroadcast2World(Lang.UP + Lang.GROSSIP, str)
  Log.write(Log.LOGID_OSS_YUNYING_LIMIT_BUY, human._id, human.account, human.name,human.db.lv, activity.reward[index][1], activity.reward[index][2])
end