local sbLogic = require("shenbing.ShenbingLogic")

--查看神兵
function CG_SHENBING_QUERY(human)
    sbLogic.sendShenbingList(human)
end

--新手选择神兵
function CG_SHENBING_CHOOSE(human, msg)
  sbLogic.chooseShenbing(human, msg.id)
end
--装备神兵
function CG_SHENBING_PUT_ON(human, msg)
  sbLogic.putOnSb(human, msg.id)
end
--激活
function CG_SHENBING_ACTIVE(human, msg)
  sbLogic.active(human, msg.id)
end
--点灯
function CG_LEVELUP_SHENBING(human, msg)
  sbLogic.levelUp(human, msg.id)
end

--升星神兵
function CG_STAR_SHENBING(human, msg)
  sbLogic.upStar(human, msg.id)
end

--神兵进化
function CG_SHENBING_JINHUA(human, msg)
  sbLogic.jinhua(human, msg.id)
end

--神兵培养查询
function CG_SHENBING_FEED_QUERY(human, msg)
  sbLogic.feedQuery(human, msg.id)
end
--神兵培养
function CG_SHENBING_FEED(human, msg)
  sbLogic.feed(human, msg.id)
end
--神兵批量培养
function CG_SHENBING_MULTI_FEED(human, msg)
  sbLogic.feedMulti(human, msg.id, msg.cnt)
end

--绝技激活查询
function CG_SHENBING_JUEJI_QUERY(human)
  sbLogic.juejiQuery(human)
end
--绝技激活
function CG_SHENBING_JUEJI_ACTIVE(human, msg)
  sbLogic.juejiActive(human, msg.id)
end