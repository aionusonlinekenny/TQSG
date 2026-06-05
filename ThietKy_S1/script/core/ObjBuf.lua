local Obj = require("core.Obj")
local CombatCalc = require("skill.CombatCalc")

function create()
	if tmp then
		return tmp
	end
	tmp = {}
	Obj.create(tmp, Obj.TYPE_BUF)
	CombatCalc.initAttr(tmp)
	return tmp
end

function getAttr()
	return 0
end