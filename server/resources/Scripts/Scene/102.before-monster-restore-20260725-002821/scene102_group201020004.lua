-- Frostmoon western highland camp.
local base_info = { group_id = 201020004 }

monsters = {
	{ config_id = 1, monster_id = 20080101, pos = { x = -2580.3, y = 744.2, z = 754.0 }, rot = { y = 270.0 }, level = 90 },
	{ config_id = 2, monster_id = 20080601, pos = { x = -2596.3, y = 744.2, z = 765.0 }, rot = { y = 150.0 }, level = 90 },
	{ config_id = 3, monster_id = 20080701, pos = { x = -2601.3, y = 744.2, z = 747.0 }, rot = { y = 30.0 }, level = 90 }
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
