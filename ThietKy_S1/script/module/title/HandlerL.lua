local TitleLogic = require("title.TitleLogic")
function CG_TITLE_QUERY(human, msg)
   TitleLogic.sendTitleList(human)
end

function CG_TITLE_PUT_ON(human, msg)
   TitleLogic.putOn(human, msg.id)
end

function CG_TITLE_PUT_OFF(human, msg)
   TitleLogic.putOff(human)
end