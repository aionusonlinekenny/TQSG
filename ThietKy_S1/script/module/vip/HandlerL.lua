local VipLogic = require("vip.VipLogic")
local MonthCardLogic = require("vip.MonthCardLogic")


function CG_VIP_OPEN_WINDOW(human)
  VipLogic.openWindow(human)
end

function CG_VIP_GET_REWARD(human, msg)
  VipLogic.getReward(human, msg.vipLv)
end

function CG_GET_VIP_DETAIL(human)
  VipLogic.setDetail(human)
end


function CG_MONTH_CARD_OPEN(human)
  MonthCardLogic.openWindow(human)
end

function CG_MONTH_CARD_JIHUO(human, msg)
  MonthCardLogic.jihuo(human, msg.index, msg.cnt)
end

function CG_MONTH_CARD_REWARD_GET(human, msg)
  MonthCardLogic.getReward(human, msg.index)
end

function CG_MONTH_CARD_SEE_SPEC(human)
  MonthCardLogic.seeSpec(human)
end

