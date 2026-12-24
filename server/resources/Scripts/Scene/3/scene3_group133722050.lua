-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133722050 }

monsters = {
    { config_id = 50006, monster_id = 28020415, pos = { x = 10029.160156, y = 172.154007, z = 3989.313965 }, rot = { x = 0.000000, y = 344.691986, z = 0.000000 }, level = 101, pose_id = 2 },
    { config_id = 50007, monster_id = 28021404, pos = { x = 10060.879883, y = 165.399994, z = 3969.386963 }, rot = { x = 0.000000, y = 45.362999, z = 0.000000 }, level = 101, pose_id = 102 },
    { config_id = 50008, monster_id = 28021404, pos = { x = 10058.509766, y = 165.147003, z = 3965.153076 }, rot = { x = 0.000000, y = 45.362999, z = 0.000000 }, level = 101, pose_id = 101 },
    { config_id = 50010, monster_id = 28030731, pos = { x = 10005.370117, y = 177.197006, z = 4001.528076 }, rot = { x = 0.000000, y = 7.888000, z = 0.000000 }, level = 101 },
    { config_id = 50013, monster_id = 28021503, pos = { x = 10051.030273, y = 169.626999, z = 3996.488037 }, rot = { x = 0.000000, y = 249.085999, z = 0.000000 }, level = 101, pose_id = 100 },
    { config_id = 50014, monster_id = 28021404, pos = { x = 10040.799805, y = 168.677994, z = 3985.587891 }, rot = { x = 0.000000, y = 45.362999, z = 0.000000 }, level = 101, pose_id = 104 },
    { config_id = 50015, monster_id = 28030729, pos = { x = 10033.379883, y = 172.384995, z = 4004.178955 }, rot = { x = 0.000000, y = 225.084000, z = 0.000000 }, level = 101, pose_id = 2 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 50006, 50007, 50008, 50010, 50013, 50014, 50015 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
