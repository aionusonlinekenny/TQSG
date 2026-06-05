local MiddleLogic = require("middle.MiddleLogic")
function CG_MIDDLE_ENTER(human,msg)
	MiddleLogic.enter(human, msg.actID, msg.copyID)
end

function CG_MIDDLE_LEAVE(human,msg)
	MiddleLogic.leave(human)
end

