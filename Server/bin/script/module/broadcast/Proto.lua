
GC_BROADCAST = {
	{"type",		1,		"int"},
	{"msg",			1,	 "string"},
}

GC_UI_BROADCAST = {
	{"panelID",		1,				"int"},		--界面枚举
	{"msg",			1,			 "string"},		--提示内容
}

GC_MULTI_BROADCAST = {
	{"type",		1,				   "int"},	-- 类型
	{"msgs",		30,				"string"},	-- tips
}