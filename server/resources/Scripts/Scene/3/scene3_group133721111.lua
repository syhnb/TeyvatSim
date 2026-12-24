-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133721111 }

monsters = {
    { config_id = 111001, monster_id = 26310801, pos = { x = 9969.955078, y = -403.243011, z = 4334.125000 }, rot = { x = 0.000000, y = 16.787001, z = 0.000000 }, level = 100, pose_id = 1, title_id = 8146, special_name_id = 2814901 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 111001 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
