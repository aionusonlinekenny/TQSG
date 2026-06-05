local Json = require("common.Json")
local Define = require("tencentApi.Define")

function chatReport(human, content)
	  s2aParam = {}

    s2aParam.role_name = human.name
    s2aParam.account_name = human.account
    s2aParam.content = content or ""
    s2aParam.ip = human.ip
    
    print(Json.Encode(s2aParam))
	 _G.thread_http.send(Define.CHAT_REPORT,Json.Encode(s2aParam))
end
