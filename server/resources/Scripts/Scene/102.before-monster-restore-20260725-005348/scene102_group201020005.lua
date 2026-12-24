-- Frostmoon eastern camp using the four officially tracked Moonbeast variants.
local base_info = { group_id = 201020005 }

monsters = {
	{ config_id = 1, monster_id = 20080101, pos = { x = 1177.9, y = 149.5, z = -207.9 }, rot = { y = 270.0 }, level = 90 },
	{ config_id = 2, monster_id = 20080201, pos = { x = 1165.9, y = 149.5, z = -195.9 }, rot = { y = 180.0 }, level = 90 },
	{ config_id = 3, monster_id = 20080301, pos = { x = 1153.9, y = 149.5, z = -207.9 }, rot = { y = 90.0 }, level = 90 },
	{ config_id = 4, monster_id = 20080401, pos = { x = 1165.9, y = 149.5, z = -219.9 }, rot = { y = 0.0 }, level = 90 }
}

npcs = { }
gadgets = { }
regions = { }
triggers = { }
variables = { }
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
	{ monsters = { 1, 2, 3, 4 }, gadgets = { }, regions = { }, triggers = { }, rand_weight = 100 }
}
