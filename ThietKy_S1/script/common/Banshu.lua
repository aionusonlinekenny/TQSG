IS_BANSHU = false 

IS_CHONGZHI = true

local ActDefine = require("activity.Define")
function isbstmAct(actID)
    if IS_BANSHU == true and (actID == ActDefine.OPERATEACT_TYPE_CHONGZHIDRAW
        or actID == ActDefine.OPERATEACT_TYPE_CHONGZHIRANK
        or actID == ActDefine.OPERATEACT_TYPE_QPOINT
        or actID == ActDefine.OPERATEACT_TYPE_CRITDRAW
        or actID == ActDefine.OPERATEACT_TYPE_PAYDRAW
        or actID == ActDefine.OPERATEACT_TYPE_CHONGZHIXBACKY) then
        return true
    end
end
