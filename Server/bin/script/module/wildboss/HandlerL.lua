local InnerDataManagerFL = require("innerdata.InnerDataManagerFL")
local InnerDataDefine = require("innerdata.Define")
--local Util = require("common.Util")
local WildBossLogicL = require("wildboss.WildBossLogicL")

function W2LProcess(human, type, nData)
    if nData.type == 1 then --活动开始
        WildBossLogicL.onCreateBoss(nData)
    elseif nData.type == 2 then --活动结束
        WildBossLogicL.onClose(nData)
    end
end

InnerDataManagerFL.Register(InnerDataDefine.INNERDATA_TYPE_WILDBOSS, W2LProcess)
