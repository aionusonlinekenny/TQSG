local ItemData = require("bag.Proto").ItemData

CG_STORE_LIST = {}

GC_STORE_LIST = {
	{"itemDatas" , 336, ItemData},
}

GC_STORE_CLEAR = {}

CG_STORE_SORT = {}

CG_STORE_SWAP = {
	{"srcIndex", 1, "int"},
	{"tarIndex", 1, "int"},
}

CG_STORE_ADD_CAP = {
  {"add_cnt", 1, "int"}, --增加仓库格子数量  
}

GC_STORE_ADD_CAP = {
	{"cap", 1, "int"},
}

CG_STORE_SWAP_WITH_BAG_GRID = {
	{"posBag", 1, "int"},
	{"posStore", 1, "int"},
	{"bag2store", 1, "int"},	-- 1表示背包到仓库	
}

GC_STORE_ITEM_CHANGE = {
	{"itemData", 1, ItemData},
}
