-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133721048 }

monsters = {
    { config_id = 48006, monster_id = 33070202, pos = { x = 9629.065430, y = -324.407013, z = 4331.595215 }, rot = { x = 0.000000, y = 192.722000, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 48006 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
