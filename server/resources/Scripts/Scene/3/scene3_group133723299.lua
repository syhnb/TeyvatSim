-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133723299 }

monsters = {
    { config_id = 299001, monster_id = 20090101, pos = { x = 9796.013672, y = -448.601990, z = 4359.516113 }, rot = { x = 0.000000, y = 302.252991, z = 0.000000 }, level = 100, pose_id = 9001, title_id = 2251, special_name_id = 2225101 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 299001 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
