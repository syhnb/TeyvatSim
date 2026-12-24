-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133722290 }

monsters = {
    { config_id = 290001, monster_id = 20011401, pos = { x = 10204.540039, y = 174.550995, z = 3717.542969 }, rot = { x = 0.000000, y = 353.800995, z = 0.000000 }, level = 101, title_id = 1007, special_name_id = 2100101 },
    { config_id = 290004, monster_id = 26310801, pos = { x = 10201.849609, y = 169.098007, z = 3722.424072 }, rot = { x = 0.000000, y = 128.373993, z = 0.000000 }, level = 101, pose_id = 3, title_id = 8146, special_name_id = 2814901 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 290001, 290004 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
