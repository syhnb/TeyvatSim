-- Frostmoon western highland boss using the official 6.7 HerraFrost ID.
local base_info = { group_id = 201020004 }

monsters = {
	{ config_id = 1, monster_id = 20081001, pos = { x = -2592.3, y = 744.2, z = 754.0 }, rot = { y = 180.0 }, level = 95 }
}

npcs = { }
gadgets = { }
regions = { }
triggers = { }
variables = { }
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
	{ monsters = { 1 }, gadgets = { }, regions = { }, triggers = { }, rand_weight = 100 }
}
