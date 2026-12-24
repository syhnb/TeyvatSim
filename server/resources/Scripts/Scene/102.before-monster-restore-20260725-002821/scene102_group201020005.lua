-- Frostmoon eastern camp.
local base_info = { group_id = 201020005 }

monsters = {
	{ config_id = 1, monster_id = 20080201, pos = { x = 1177.9, y = 149.5, z = -207.9 }, rot = { y = 270.0 }, level = 90 },
	{ config_id = 2, monster_id = 20080301, pos = { x = 1161.9, y = 149.5, z = -196.9 }, rot = { y = 150.0 }, level = 90 },
	{ config_id = 3, monster_id = 20080501, pos = { x = 1156.9, y = 149.5, z = -214.9 }, rot = { y = 30.0 }, level = 90 }
}

npcs = { }
gadgets = { }
regions = { }
triggers = { }
variables = { }
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
	{ monsters = { 1, 2, 3 }, gadgets = { }, regions = { }, triggers = { }, rand_weight = 100 }
}
