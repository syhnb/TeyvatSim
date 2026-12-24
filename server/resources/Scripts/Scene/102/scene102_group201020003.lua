-- Frostmoon southern camp using official 6.7 Mandragora monster IDs.
local base_info = { group_id = 201020003 }

monsters = {
	{ config_id = 1, monster_id = 20081201, pos = { x = -874.4, y = 77.2, z = -4278.6 }, rot = { y = 180.0 }, level = 90 },
	{ config_id = 2, monster_id = 20081301, pos = { x = -862.4, y = 77.2, z = -4269.6 }, rot = { y = 240.0 }, level = 90 },
	{ config_id = 3, monster_id = 20081301, pos = { x = -886.4, y = 77.2, z = -4287.6 }, rot = { y = 60.0 }, level = 90 }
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
