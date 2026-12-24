-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133722283 }

monsters = {
    { config_id = 283001, monster_id = 26310701, pos = { x = 10185.259766, y = 174.748001, z = 3985.506104 }, rot = { x = 0.000000, y = 210.477997, z = 0.000000 }, level = 101, pose_id = 3, title_id = 8142, special_name_id = 2814801 },
    { config_id = 283002, monster_id = 26310701, pos = { x = 10180.830078, y = 174.591003, z = 3990.258057 }, rot = { x = 0.000000, y = 177.121002, z = 0.000000 }, level = 101, pose_id = 3, title_id = 8142, special_name_id = 2814801 },
    { config_id = 283003, monster_id = 26310701, pos = { x = 10188.040039, y = 174.843002, z = 3987.624023 }, rot = { x = 0.000000, y = 217.014999, z = 0.000000 }, level = 101, pose_id = 3, title_id = 8142, special_name_id = 2814801 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 283001, 283002, 283003 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
