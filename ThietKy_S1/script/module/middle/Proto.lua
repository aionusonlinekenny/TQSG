CG_MIDDLE_ENTER = {
	{"actID",		1,	"string"},
	{"copyID",	1,	"int"},
}

GC_MIDDLE_ENTER = {
	{"result",	1,	"int"},
	{"tip",		1,	"string"},
	{"act",   1,  "int"},
	{"copyID", 1, "int"},
}

GC_MIDDLE_AFTER_ENTER = {
	{"actID",	1,	"int"},
	{"actType",	1,	"int"},
	{"teamCopyID",	1,	"int"},
}

CG_MIDDLE_LEAVE = {}

GC_MIDDLE_LEAVE = {
	{"result",	1,	"int"},
	{"tip",		1,	"string"},
}

GC_MIDDLE_IS_OPEN = {
	{"isOpen",		1,	"int"},
	{"isMiddle",	1,	"int"},
}