-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133722243 }

monsters = {
    { config_id = 243001, monster_id = 20090101, pos = { x = 10100.290039, y = 160.000000, z = 4024.760010 }, rot = { x = 0.000000, y = 203.203003, z = 0.000000 }, level = 101, pose_id = 9001, title_id = 2251, special_name_id = 2225101 },
    { config_id = 243004, monster_id = 20010801, pos = { x = 10098.389648, y = 160.009995, z = 4020.122070 }, rot = { x = 0.000000, y = 310.665009, z = 0.000000 }, level = 101, title_id = 1004, special_name_id = 2100101 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 243001, 243004 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
