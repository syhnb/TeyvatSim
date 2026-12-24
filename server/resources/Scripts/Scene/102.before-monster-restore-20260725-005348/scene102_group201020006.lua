-- Frostmoon central camp using the remaining official Moonbeast variants.
local base_info = { group_id = 201020006 }

monsters = {
	{ config_id = 1, monster_id = 20080501, pos = { x = -889.4, y = 158.0, z = -1684.4 }, rot = { y = 270.0 }, level = 90 },
	{ config_id = 2, monster_id = 20080601, pos = { x = -901.4, y = 158.0, z = -1672.4 }, rot = { y = 180.0 }, level = 90 },
	{ config_id = 3, monster_id = 20080701, pos = { x = -913.4, y = 158.0, z = -1684.4 }, rot = { y = 90.0 }, level = 90 }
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
