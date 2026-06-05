-- sendTaskDailyStatus 下发角色日常任务状态
local Msg = require("core.Msg")
local TaskGroup = require("task.TaskGroup")

--下发角色日常任务状态
function sendTaskDailyStatus(human)
	if human.db.lv < 30 then return end	
	local msg = Msg.gc.GC_TASK_DAILY_STATUS
	msg.cur = human.db.taskGroupCnt
	msg.max = TaskGroup.taskMaxGroupCnt(human)
	Msg.send(msg, human.fd)
end