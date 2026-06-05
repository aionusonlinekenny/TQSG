ConditionFun = ConditionFun or {}

ConditionFun[1] = function(human, value)
    if human.db.lv < value then
        return false
    end
    return true
end

function onCheckCondition(actCondition, human)
    for k, v in pairs(actCondition) do
        if ConditionFun[k](human, v) == false then
            return false
        end
    end
    return true
end
