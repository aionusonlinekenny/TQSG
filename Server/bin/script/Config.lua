IS_LITTLE_MEM = true 
IS_USE_GM_CMD = false
if _G then
	IS_WINDOWS = _G.os.getenv("OS") == "Windows_NT"
end

Q_CAP_LOG_LOGIC = IS_LITTLE_MEM and 9999 or 99999999

Q_CAP_MSG_DISCONNECT = IS_LITTLE_MEM and 512 or 8192 * 8
Q_CAP_MSG_RECV = IS_LITTLE_MEM and 128 or 65536 * 8	 		-- 接受消息队列size
Q_CAP_MSG_SEND = IS_LITTLE_MEM and 512 or 65536 * 8	-- 发送消息队列size
Q_CAP_MSG_INNER = IS_LITTLE_MEM and 512 or 65535 * 8		--world与logic交流消息size


if _G and not IS_WINDOWS and not IS_USE_GM_CMD then
	_G.print = function()end
end
LOGIC_THREAD_CNT    = 4

MIN_WORLD_CG_PROT   = 1025        --world处理的cg协议开始
PROTO_ID_GC_ZZ_HUMAN_INFO    = 1  --连接后客户端收到的第一个包ID
PROTO_ID_GC_EXCEPTS          = {[0]=3,2,3,4}  --客户端在收到第一个包的外，其它包

IP_HTTP = "127.0.0.1"   --HTTP请求IP
PORT_HTTP = 80               --HTTP请求端口

PORT_CLIENT = 8192			-- 客户端连接端口
PORT_ADMIN = 10002			-- 管理后台连接端口

DB_IP = "127.0.0.1"
DB_NAME = "d1"
DB_USER = "d1_debug"
DB_PASS = "d1_debug"
SVR_INDEX=100021					-- 服务器服号(agentID + xxxxx), 如QQ agentID为1, 1服 为100001 
CHECK_AUTH = false			-- 是否登录验证
ADMIN_KEY  = "ez1ozlZw2zqo7s6O2s0l7K8wpZ919Ues"   --后台认证KEY
AUTH_KEY   = "bx32017616e8396cbfae965ba2162f32"		--登录认证KEY
CHECK_AUTH2 = false			-- 登陆验证

-- 跨服相关的配置项目 begin
IS_MIDDLE = nil												-- 是否跨服服
Q_CAP_MSG_MIDDLE_RECV = IS_LITTLE_MEM and 64 or 4096		-- 跨服服和正常服之间的消息队列size
Q_CAP_MSG_MIDDLE_SEND = IS_LITTLE_MEM and 64 or 5120		-- 跨服服和正常服之间的消息队列size
MIDDLE_IP = "127.0.0.1"										-- 跨服服所在IP
MIDDLE_PORT = 20000 -- 跨服服和正常服连接监听的端口
-- 跨服相关的配置项目 end