CG_BLUE_KT_TOKEN = {
	{"type",	1,		"int"},		--1为普通，2为豪华
}

GC_BLUE_KT_TOKEN = {
	{"token",		1,	"string"},	
	{"discountid",	1,	"string"},	
	{"type",		1,	"int"},		--1为普通，2为豪华
}

GC_BUY_GOOD_TOKEN = {
	{"token",				1,				   "string"},
	{"url_params",			1,				   "string"},
}

GC_OPENKEY_EXPIRE = {
}

CG_QQ_BUY_GOOD = {
  {"itemid",        1,            "int"},   
}
GC_QQ_BLUE_INFO = {
  {"blue",         1,    "bit",  1},
  {"blueLv",       1,    "bit",  5},
  {"blueYear",     1,    "bit",  1},
  {"blueSuper",    1,    "bit",  1},
}
CG_QQ_BLUE_KT_RESULT = {
}

GC_QQ_BLUE_EXPIRE = {
  {"blue",         1,    "bit",  1},
  {"blueYear",     1,    "bit",  1},
  {"blueSuper",    1,    "bit",  1},
  {"expire",       1,    "bit",  3}, -- 0为不需要显示，1为即将过期，2为已过期
  {"reward",       3,    require("bag.Proto").ItemData}
}
