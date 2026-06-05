

CG_TITLE_QUERY = {              --查询称号
}

TITLE_DATA = {
  {"id",         1,    "int"},   --称号ID
  {"have",        1,    "int"},  -- 是否拥有
  {"source",     1,    "int"},   --称号形象ID
  {"desc",       1,    "string"},   --描述
  {"sort",       1,    "int"},   --显示顺序
  {"attr",       4,   require("role.Proto").Attr},     --附加属性列表
  {"zhandouli",  1,   "int"},     --单个战斗力
  {"time",       1,   "int"},     -- 0为永久，剩余时间(秒)
}
GC_TITLE_QUERY = {
  {"attr",   10,   require("role.Proto").Attr},     --附加属性列表
  {"zhandouli",  1,    "int"},            -- 战斗力
  {"selectID",   1,    "int"},            -- 当前选择称号(0 为未选择称号)
  {"list",       16,   TITLE_DATA}        -- 称号列表
}

CG_TITLE_PUT_ON = {         --使用一个称号
  {"id",         1,    "int"},
}

CG_TITLE_PUT_OFF = {        -- 卸下一个称号
  {"id",         1,    "int"},
}

GC_TITLE_CHANGE = {
  {"objid",      1,    "int"},      -- objid
  {"titleName",  1,    "string"},   -- 名字
  {"titleID",    1,    "int"},      -- id
  {"titleSource",  1,  "int"},      -- 形象
}