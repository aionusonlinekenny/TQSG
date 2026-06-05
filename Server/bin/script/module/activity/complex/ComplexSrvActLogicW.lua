local ComplexSrvActChongzhiRank = require("activity.complex.ChongzhiRank")
local ComplexSrvActHolidayGift = require("activity.complex.HolidayGift")

function onGetChongzhiRankData(human, type)
    ComplexSrvActChongzhiRank.onProecss(human, human._id)
end

function onChongzhiCalc()
    ComplexSrvActChongzhiRank.onCalc()
end


function onGetHolidayGiftData(human)
    ComplexSrvActHolidayGift.onProecss(human)
end

function onGetHolidayGiftReward(human)
    ComplexSrvActHolidayGift.onGetReward(human)
end

function onHolidayGiftReset()
    ComplexSrvActHolidayGift.onActReset()
end
