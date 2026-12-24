-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133723301 }

monsters = {
    { config_id = 301001, monster_id = 20090101, pos = { x = 9902.868164, y = -446.509003, z = 4337.903809 }, rot = { x = 0.000000, y = 292.473999, z = 0.000000 }, level = 100, pose_id = 1, title_id = 2251, special_name_id = 2225101 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 301001 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
