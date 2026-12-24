-- Reciprocating Frostmoon platform near the space-elevator transfer point.
local base_info = { group_id = 201020007 }

monsters = { }
npcs = { }

gadgets = {
	{ config_id = 1, gadget_id = 70950221, pos = { x = -440.000, y = 146.216, z = -1561.708 }, rot = { y = 0.0 }, level = 1, route_id = 1, start_route = true, persistent = true }
}

regions = { }
triggers = { }
variables = { }
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
	{ monsters = { }, gadgets = { 1 }, regions = { }, triggers = { }, rand_weight = 100 }
}
