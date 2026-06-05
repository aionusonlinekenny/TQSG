local ItemDefine = require("bag.ItemDefine")
local math = _G.math

function create(item, id)
    local cntLimit = ItemDefine.getValue(id, "cntLimit")
    if cntLimit > 0 then
        item.cntIndex = math.random(1, cntLimit)
        item.cntLimit = cntLimit
    else
        item.cntIndex = 0
        item.cntLimit = 0
    end
    return item
end


function copy(dst, src)
    dst.cntLimit = src.cntLimit
    dst.cntIndex  = src.cntIndex
end
