local QiliaoLogic = require("qiliao.QiliaoLogic")


function CG_CHANGE_YAOSHU_STATUS(human, msg)
  QiliaoLogic.changeStatus(human, msg.id)
end

function CG_UPGRADE_YAOSHU_SKILL(human, msg)
  QiliaoLogic.upgradeYaoshu(human, msg.id)
end

function CG_JIHUO_YAOSHU_SKILL(human, msg)
  QiliaoLogic.jihuoYaoshu(human, msg.id)
end

function CG_JIHUO_QILIAO_SKILL(human, msg)
  QiliaoLogic.jihuoQiliao(human)
end

function CG_UPGRADE_QILIAO_SKILL(human, msg)
  QiliaoLogic.upgradeQiliao(human)
end