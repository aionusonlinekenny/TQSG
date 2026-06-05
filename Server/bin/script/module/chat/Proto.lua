

CG_CHAT = {
	{"msg_type", 1, "int"},
	{"msg", 1  , "string", 128},
}

GC_CHAT = {
	{"msg_type", 1, "int"},
	{"role_name", 1 , "string"},
	{"obj_id", 1, "int"},
	{"uuid", 1, "string"},
	{"blue", 1, "string"},
	{"level3366",1,"int"},
	{"msg", 1  , "string", 512},	
	{"args", 1 , "int"}
}

GC_CHAT_MIDDLE = {
	{"msg_type",	1, "int"},
	{"role_name",	1, "string"},
	{"blue", 1, "string"},
	{"msg",			1, "string", 512},
}

GC_DEBUG = {
  {"type", 1,  "int"},
	{"skill",  1, require("skill.Proto").SkillData},
}

GC_CHAT_LABA = {

}

LW_GM = {
  {"cmd",   1, "string"}, 
  {"arg",   1, "string"},
}

LW_MIDDLE_CHAT = {
	{"msg_type",	1, "int"},
	{"role_name",	1, "string"},
	{"obj_id",		1, "int"},
	{"uuid",		1, "string"},
	{"msg",			1, "string", 512},	
}

--跨线程room申请
LL_TEST = {
  {"uuid",  1,    "double"}, 
  {"aaa",   1,    "int"},
}

WL_ROBOT_TEST = {
  {"type",  1,    "int"}, 
}

LW_ROBOT_TEST = {
  {"type",  1,    "int"},
  {"logicid", 1,  "int"},
  {"result",   1,    "string"},
}

GC_YELLOW_VAL = {
  {"yellowYearVip", 1, "int"},
  {"yellowVip", 1, "int"},
  {"yellowVipLv", 1, "int"},
}