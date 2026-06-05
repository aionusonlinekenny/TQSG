TypeArgsData = {
	{"typeArgs", 20, "int"}
}

BufferData = {
	{"id", 1 , "int"},
	{"name", 1 , "string"},
	{"iconPosType", 1, "int"},
	{"icon", 1, "int"},
	{"time", 1, "double"},
	{"lastTime", 1, "double"},
	{"args", 5, "double"},		--Tip显示的cmd参数
	{"actionTip", 1, "bit",1},	--客户端提示
	{"count", 1, "int"},
	{"isGood", 1, "bit",1},		--是否有益
}

BufferEffect = {
	{"pos", 1, "int"},
	{"effectID", 1, "int"},
	{"effectConfig", 1, "double"},
}

BufferInfo  = {
	{"effects", 12, BufferEffect},
	{"color", 1, "int"},
	{"scale", 1, "double"},
	{"listType", 16, TypeArgsData}
}

GC_BUFFER_LIST = {
	{"objID", 1 , "int"},
	{"list", 16 , BufferData}
}


GC_BUFFER_EFFECT = {			--特效
	{"objID", 1 , "int"},
	{"effects", 12, BufferEffect},
	{"color", 1, "int"},
	{"scale", 1, "double"},	
}

GC_BUFFER_TYPE = {				--特殊参数 例如：链人等
	{"objID", 1 , "int"},
	{"list", 16, TypeArgsData}
}

CG_BUFFER_LIST = {
	{"objID", 1 , "int"},		--请求BUFFER列表
}

GC_BUFFER_LINK = {
  {"objid",     1,  "int"},
  {"target",    1,  "int"},
  {"effectID",  1,  "int"},
}
GC_BUFFER_LINK_CANEL = {
  {"objid",     1,  "int"},
}
