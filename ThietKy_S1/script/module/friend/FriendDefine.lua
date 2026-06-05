
FRIEND = 1												-- 好友
BLACK = 2												-- 黑名单
ENEMY = 3												-- 仇人

ADD_FRIEND = 1											-- 加好友
ADD_BLACK = 2											-- 加黑名单

DEL_FRIEND = 1											-- 删除好友
DEL_BLACK = 2											-- 删除名单
DEL_ENEMY = 3											-- 删除仇人	

ADD_FRIEND_REFUSE = 0									-- 拒绝添加
ADD_FRIEND_AGREE = 1									-- 同意添加

-- 好友动态
FRIEND_ACTIVITY_ADD_FRIEND = 1							-- 加好友 friend
FRIEND_ACTIVITY_GET_ITEM = 2							-- 获得物品 item
FRIEND_ACTIVITY_STRING = 3								-- 签名 string
FRIEND_ACTIVITY_LV = 4									-- 升级
FRIEND_ACTIVITY_RANK = 5								-- 活动名次
FRIEND_ACTIVITY_EQUIP_STRENGTHEN = 6					-- 装备强化
FRIEND_ACTIVITY_JINGJIE = 7								-- 境界

FRIEND_ACTIVITY_CNT_LIMIT = {10,10,10,10,10,10,10}		--动态 cnt limit

FRIEND_COUNT = 100										-- 好友最多50个
BLACK_COUNT  = 100										-- 黑名单最多20个
RECENT_COUNT = 20										-- 最近联系人最多20个
ENEMY_COUNT = 20										-- 仇人最多20人
COMMONT_COUNT = 15										-- 评论数量15个
COMMONT_WORLD_CNT = 90									-- 每条评论字数限制
FRIEND_CHAT_LV_LIMIT = 35								-- 私聊等级限制

ADD_FRIEND_OK = 1										-- 加好友成功
ADD_FRIEND_ERR_CAN_NOT_ADD_SELF = 2						-- 不能加自己
ADD_FRIEND_ERR_IS_FRIEND = 3							-- 已经是好友
ADD_FRIEND_ERR_FRIEND_LIST_FULL = 4						-- 好友列表满了
ADD_FRIEND_ERR_UUID_INVALID = 5							-- uuid非法
ADD_FRIEND_ERR_IN_TARGET_BLACK_LIST= 6					-- 你在对方的黑名单

ADD_BLACK_OK = 1										-- 加黑名单OK

DEL_FRIEND_OK = 1										-- 删除好友成功
DEL_BLACK_OK = 2										-- 删除黑名单成功


