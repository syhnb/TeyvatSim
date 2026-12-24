-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133721020 }

monsters = {
    { config_id = 20001, monster_id = 28021503, pos = { x = 9413.564453, y = 256.559998, z = 4728.240234 }, rot = { x = 0.000000, y = 191.884003, z = 0.000000 }, level = 100, pose_id = 101 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 20001 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
