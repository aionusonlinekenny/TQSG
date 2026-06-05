local OfficialLogic = require("official.OfficialLogic")



function CG_GET_OFFICIAL_REWARD(human)
  OfficialLogic.getReward(human)
end


function CG_OFFICIAL_UPGRADE(human)
  OfficialLogic.upgrade(human)
end


function CG_GET_OFFICIAL_INFO(human)
  OfficialLogic.sendOfficialList(human)
  OfficialLogic.sendOfficialInfo(human)
end