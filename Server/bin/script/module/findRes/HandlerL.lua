local FindResDefine = require("findRes.FindResDefine")
local FindResLogic = require("findRes.FindResLogic")



function CG_FIND_RES(human, msg)
  if msg.type == FindResDefine.COPY_FIND then
    FindResLogic.copyFind(human, msg.isFree, msg.id)
  elseif msg.type == FindResDefine.ACT_FIND then
    FindResLogic.actFind(human, msg.isFree, msg.id)
  else
    FindResLogic.expFind(human, msg.isFree)
  end
end