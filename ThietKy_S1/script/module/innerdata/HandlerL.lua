local InnerDataManagerFL = require("innerdata.InnerDataManagerFL")

function WL_INNER_DATA(oHuman, oMsg)
    InnerDataManagerFL.ProcessLCB(oHuman, oMsg.type, oMsg.data)
end
