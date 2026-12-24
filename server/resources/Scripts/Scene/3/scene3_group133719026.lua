-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133719026 }

monsters = {
    { config_id = 26001, monster_id = 25131203, pos = { x = 8879.279297, y = 205.781006, z = 3587.350098 }, rot = { x = 0.000000, y = 209.656998, z = 0.000000 }, level = 100, pose_id = 9004, title_id = 7433, special_name_id = 2743401 },
    { config_id = 26004, monster_id = 25131601, pos = { x = 8877.903320, y = 205.847000, z = 3585.302979 }, rot = { x = 0.000000, y = 30.936001, z = 0.000000 }, level = 100, pose_id = 9005, title_id = 7433, special_name_id = 2743601 },
    { config_id = 26005, monster_id = 25131603, pos = { x = 8876.313477, y = 204.925995, z = 3597.073975 }, rot = { x = 0.000000, y = 97.925003, z = 0.000000 }, level = 100, pose_id = 9002, title_id = 7433, special_name_id = 2743601 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 26001, 26004, 26005 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
