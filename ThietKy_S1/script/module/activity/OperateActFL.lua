local ActDefine = require("activity.Define")
local Util = require("common.Util")
local Config = require("Config")
local Banshu = require("common.Banshu")

RunningActList = RunningActList or {_today = {}, _tomorrow = {}}
CallBackList = CallBackList or {}

function onProcessActState(nData)
    if nData.type == 1 then
        RunningActList._today[nData.actConfigID] = nData 
        onCallBack(nData.actConfigID, nData.status, nData.actArgs)
    elseif nData.type == 2 then
        RunningActList._tomorrow[nData.actConfigID] = nData 
    end
end

function onCallBack(actConfigID, status, actArgs)
    local nCallBackData = CallBackList[actConfigID]
    if nCallBackData and nCallBackData[status] then
        nCallBackData[status](actArgs, nCallBackData.args)
    end
end

function onCheckActStatus(actConfigID)
    return RunningActList._today[actConfigID] and RunningActList._today[actConfigID].status or ActDefine.ACT_STATE_READY 
end

function onCheckActCanJoin(human, actConfigID)
    if onCheckActStatus(actConfigID) ~= ActDefine.ACT_STATE_RUNNING then
        return false
    end
    return true 
end

function onCheckActIsRunning(actConfigID)
    if onCheckActStatus(actConfigID) ~= ActDefine.ACT_STATE_RUNNING then
        return false
    end
    return true
end

function onGetActData(actConfigID, type)
    if type == 1 then
        if not RunningActList._today[actConfigID] then
            return nil
        end

        return RunningActList._today[actConfigID]
    elseif type == 2 then
        if not RunningActList._tomorrow[actConfigID] then
            return nil
        end

        return RunningActList._tomorrow[actConfigID]
    end
end

function onGetCurActRuleID(actConfigID)
    if onCheckActIsRunning(actConfigID) then
        local nActData = onGetActData(actConfigID, 1)
        if nActData then
            return nActData.actArgs.ruleid
        end
    end
    return -1
end

function onGetTomorrowActRuleID(actConfigID)
    local nActData = onGetActData(actConfigID, 2)
    if nActData then
        return nActData.actArgs.ruleid
    end
end

function onGetCurActVersion(actConfigID)
    local nActData = onGetActData(actConfigID, 1)
    if nActData then
        return nActData.actArgs.version or 0
    end
end

function canShow()
    if Banshu.IS_BANSHU then
      return
    end
    if Config.IS_MIDDLE then
        return
    end
    for k, v in pairs(RunningActList._today) do
        return true 
    end
    for k, v in pairs(RunningActList._tomorrow) do
        return true 
    end
    return false
end

function onRegisterCallBack(actConfigID, onBeginBefore, onRunning, onEnd, actArgs)
    CallBackList[actConfigID] = {[ActDefine.ACT_STATE_BEFORESTART] = onBeginBefore, [ActDefine.ACT_STATE_RUNNING] = onRunning, [ActDefine.ACT_STATE_ENDED] = onEnd, args = actArgs}
end
