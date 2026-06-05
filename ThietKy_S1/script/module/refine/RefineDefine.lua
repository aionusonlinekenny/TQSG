
local Msg = require("core.Msg")


REFINE_QIANGHUA_SUCCESS = 1   --强化成功
REFINE_QIANGHUA_FAIL = 2      --强化失败 
REFINE_TIPIN_SUCCESS = 3      --提品成功
REFINE_TIPIN_FAIL = 4         --提品失败
REFINE_SHENGJIE_SUCCESS = 5   --升阶成功
REFINE_HECHENG_SUCCESS = 6    --合成成功

function sendStatus(human, status)
  local sendMsg = Msg.gc.GC_REFINE_ERR
  sendMsg.status = status
  Msg.send(sendMsg, human.fd)
end


