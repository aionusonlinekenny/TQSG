
G2M_HELLO = 1					-- 初次连接hello包 
-- svrIndex int 
G2M_DISCONNECT = 2				-- 连接断开
G2M_HEARTBEAT = 3				-- 心跳
-- openDay		int
-- avgZhandouli int
G2M_LOGIN_MIDDLE = 4			-- 游戏服向跨服服跳转请求
-- svrIndex int
-- db		table
-- actID	int
M2G_LOGIN_MIDDLE_RET = 5		-- 游戏服向跨服服跳转请求返回
-- svrIndex int
-- retCode	int
-- uuid	string
G2M_LOGIN_MIDDLE_DATA = 6		-- 游戏服向跨服服跳转前发送数据
-- svrIndex int
-- db		table
-- familyName string
-- familyLv int
M2G_LOGOUT_MIDDLE = 7			-- 跨服服向游戏服跳转请求
-- svrIndex int
-- db		table
G2M_LOGOUT_MIDDLE_RET = 8		-- 跨服服向游戏服跳转请求返回
-- svrIndex int
-- retCode	int
-- uuid	string
M2G_LOGOUT_MIDDLE_DATA = 9       -- 跨服服向游戏服跳转前发送数据
-- svrIndex int
-- db		table

G2M_LOGOUT_MIDDLE_DATA_RET = 10  -- 游戏服向跨服服发送数据确认
-- uuid string


M2G_LOGIN_MIDDLE_TIMEOUT = 11	-- 跨服服向游戏服发送登录超时
-- uuid string

G2M_LOGIN_MIDDLE_GM = 12 -- 游戏服向跨服发送GM指令
-- gm cmd string
-- gm arg string

M2G_SEND_MAIL = 13 -- 发邮件奖励
--uuid string
--title string
--content string
--gridlist table

G2M_COPY_SIGN = 14 -- 跨服报名
--copyID int
--list table

M2G_COPY_SIGN_LIST = 15 --跨服报名index
--copyID int
--list table
G2M_COPY_SIGN_EXIT = 16 --跨服退出报名
--copyID int
--uuid string
M2G_COPY_SIGN_EXIT_RET = 17 --跨服退出报名结果
--copyID int
--uuid string
--exitType  int
G2M_COPY_SIGN_READY = 18  --开始副本
--copyID int
--uuid string
M2G_COPY_SIGN_READY = 19  --队长已准备
--copyID int
--uuid   string
--leaderUuid string

M2G_COPY_SIGN_ERR = 20 -- 错误提示
--uuid  string
--type  int
--err   string
M2G_COPY_SIGN_ROOM_OK = 21 -- 申请成功
--uuid string
--copyID int
--roomID int

G2M_MIDDLE_CHAT = 22 --跨服广播
--svrIndex int
--type int
--roleName string
--content string

M2G_MIDDLE_CHAT = 23 --跨服广播
--svrIndex int
--type int
--roleName string
--content string

G2M_FAMILY_WAR_SIGN = 24 --跨服军团报名
--svrIndex int
--familyUuid string
--familyName string
--uuid string
M2G_FAMILY_WAR_SIGN = 25 --报名结果
--familyUuid string
--uuid string
G2M_FAMILY_WAR_LIST = 26 --跨服军团战数据查询
M2G_FAMILY_WAR_LIST = 27 --数据同步
--status int
--signData table
--warData  table
M2G_FAMILY_WAR_NOTIFY = 28 --通知参战家庭
--type   int 
--round  int
--familyUuid1 string
--familyUuid2 string
G2M_FAMILY_DATA = 29 --同步军团数据
--familyUuid string
--zhandouli int
--leaderUuid string
--leaderName string
--leaderFuUuid string
--leaderFuName string
M2G_PAY = 30 --跨服充值，返回本服
--uuid string
--rmb  int
--yb   int