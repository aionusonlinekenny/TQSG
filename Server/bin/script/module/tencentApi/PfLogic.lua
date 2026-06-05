local Config = require("Config")
local RoleFFI = require("role.RoleFFI")
--QQ:
-- 199991 -- 199999 --测试服
-- 100001 -- 109999 --开平普通服
-- 110001 -- 119999 --开平跨服
-- 120001 -- 129999 --联盟服
-- 130001 -- 139999 --联盟服跨服
-- 140001 -- 149999 -- 黄钻服
-- 8090:
-- 200001 -- 209999 -- 普通服
-- 210001 -- 219999 -- 跨服
-- 其它代理（最高位递增)
-- 
-- QQ平台
function isAgentTencent()
	return Config.SVR_INDEX < 200000
end

--联运
function isAgentOther()
  return Config.SVR_INDEX>= 200000
end


--是否显示蓝钻
function isBlueShow(human)
  local pf = RoleFFI.ffi_string(human.db.pf) 
  if isAgentTencent() and( pf == "qqgame" or pf == "3366" ) then
      return true
  end
end

function is3366Show(human)
  local pf = RoleFFI.ffi_string(human.db.pf) 
  if isAgentTencent() and pf == "3366" then
      return true
  end
end

--是否显示黄钻
function isYellowShow(human)
  local pf = RoleFFI.ffi_string(human.db.pf)
  if isAgentTencent() and  pf ~= "qqgame" and pf ~= "3366" then
      return true
  end
end

function isWebsite(human)
  local pf = RoleFFI.ffi_string(human.db.pf) 
  if isAgentTencent() and pf == "website" then
      return true
  end
end