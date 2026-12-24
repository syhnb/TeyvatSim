-- Frostmoon central camp.
local base_info = { group_id = 201020006 }

monsters = {
	{ config_id = 1, monster_id = 20080101, pos = { x = -889.4, y = 158.0, z = -1684.4 }, rot = { y = 270.0 }, level = 90 },
	{ config_id = 2, monster_id = 20080201, pos = { x = -897.4, y = 158.0, z = -1672.4 }, rot = { y = 190.0 }, level = 90 },
	{ config_id = 3, monster_id = 20080401, pos = { x = -913.4, y = 158.0, z = -1680.4 }, rot = { y = 90.0 }, level = 90 },
	{ config_id = 4, monster_id = 20080701, pos = { x = -905.4, y = 158.0, z = -1696.4 }, rot = { y = 10.0 }, level = 90 }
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
