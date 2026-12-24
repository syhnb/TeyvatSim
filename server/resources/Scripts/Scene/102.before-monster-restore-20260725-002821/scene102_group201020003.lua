-- Frostmoon southern camp.
local base_info = { group_id = 201020003 }

monsters = {
	{ config_id = 1, monster_id = 20080301, pos = { x = -862.4, y = 77.2, z = -4278.6 }, rot = { y = 270.0 }, level = 90 },
	{ config_id = 2, monster_id = 20080401, pos = { x = -878.4, y = 77.2, z = -4267.6 }, rot = { y = 150.0 }, level = 90 },
	{ config_id = 3, monster_id = 20080501, pos = { x = -883.4, y = 77.2, z = -4285.6 }, rot = { y = 30.0 }, level = 90 }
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
