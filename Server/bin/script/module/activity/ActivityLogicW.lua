--local Notify  = require("activity.Notify")
local DailyActFW = require("activity.DailyActFW")
local OpenServerActFW = require("activity.OpenServerActFW")
local WildBossLogicW = require("wildboss.WildBossLogicW")
local OperateActFW = require("activity.OperateActFW")
local ComplexSrvActFW = require("activity.ComplexSrvActFW")
local DateActFW = require("activity.DateActFW")


function onActCheck()
    --检查日常活动
    DailyActFW.onActCheck()

    --检查开服活动
    OpenServerActFW.onActCheck()

    --检查野外BOSS活动
    WildBossLogicW.onActCheck()

    --检查运营活动
    OperateActFW.onActCheck()

    --检查合服活动
    ComplexSrvActFW.onActCheck()

    --检查定时活动
    DateActFW.onActCheck()
end
