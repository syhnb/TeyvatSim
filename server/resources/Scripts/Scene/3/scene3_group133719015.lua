-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133719015 }

monsters = {
    { config_id = 15001, monster_id = 25134601, pos = { x = 8893.276367, y = 106.300003, z = 3800.699951 }, rot = { x = 0.000000, y = 165.199005, z = 0.000000 }, level = 103, pose_id = 101, title_id = 7452, special_name_id = 2814701 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 15001 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
