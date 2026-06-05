
OPEN_OFFLINE_PK_LV    =    35

OFFLINE_PK_LOG_MAX    =    10

OFFLINE_PK_COOLDOWN   =  600 -- 冷确时间



PK_RANK_DOWN   = 0
PK_RANK_KEEP   = 1
PK_RANK_UP     = 2

body = {1006, 1056,1158,1031,1143}

function getMasterViewInfo(rank)
    local index = rank%5
    return body[index+1]
end
