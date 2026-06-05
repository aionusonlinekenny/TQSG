local InnerDataManagerFW = require("innerdata.InnerDataManagerFW")

function LW_INNER_DATA(oHuman, oMsg)
    InnerDataManagerFW.ProcessWCB(oHuman, oMsg.type, oMsg.data)
end
