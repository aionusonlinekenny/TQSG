ST_WORLDBOSS_HURTRANK = {
    {"name",                1,              "string"},                              --姓名
    {"hurt",                1,              "int"}                                  --伤害统计
}

GC_WORLDBOSS_SCENEDATA = {
    {"myhurt",              1,              "int"},                                 --玩家本人造成的伤害统计
    {"ranklist",            21,             ST_WORLDBOSS_HURTRANK},                 --排名列表
    {"lasttime",            1,              "int"},                                 --活动持续时间
    {"lefttime",            1,              "int"},                                 --活动剩余时间
}
