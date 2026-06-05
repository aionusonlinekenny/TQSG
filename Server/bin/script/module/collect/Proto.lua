CG_COLLECT_START = {
    {"objID",	1,		"int"},
}

GC_COLLECT_START = {
	{"sec", 1, "int"},
	{"retCode",	1,		"int"},
	{"objID",	1,		"int"},
	{"tip",		1,		"string"},
}

GC_COLLECT_START_FOR_OTHER = {
	{"sec",			1, "int"},
	{"obj_id",		1,		"int"},
	{"is_jinghun",	1,		"int"},
}

CG_COLLECT_FINISH = {
	{"objID",	1,		"int"},
}

GC_COLLECT_FINISH = {
	{"retCode",		1,		"int"},
	{"objID",		1,		"int"},
	{"noCollect",	1,		"int"},
}

GC_COLLECT_COLLECTED_NOTIFY = {
	{"objID",	1,		"int"},
	{"bodyID",	1,		"int"},
	{"bone",    1,    "int"}, -- 1  形象ID有骨骼，骨骼ID和形象ID一样
}

CG_COLLECT_CAN_QUERY = {
	{"objID",	1,		"int"},
}


GC_COLLECT_CAN_QUERY = {
	{"objID",		1,		"int"},
	{"canCollect",	1,		"int"},
}
GC_XUEREN_JINDU = {
	{"obj_id", 1, "int"},
	{"xue_ren_jin_du_cur", 1, "int"},
}