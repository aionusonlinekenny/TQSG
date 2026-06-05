local InnerDataManagerFW = require("innerdata.InnerDataManagerFW")
local InnerDataDefine = require("innerdata.Define")
local WildBossLogicW = require("wildboss.WildBossLogicW")
--local Util = require("common.Util")

function L2WProcess(human, type, nData)
    if nData.type == 1 then
        WildBossLogicW.onBossDie(nData.data)
    --elseif nData.type == 2 then
    --    WildBossLogicW.onDie(human.name)
    end
end

InnerDataManagerFW.Register(InnerDataDefine.INNERDATA_TYPE_WILDBOSS, L2WProcess)
