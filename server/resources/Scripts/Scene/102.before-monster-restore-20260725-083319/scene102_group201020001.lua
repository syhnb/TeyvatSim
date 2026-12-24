-- Seven-element slime trial and the official 6.7.54 Moon Slime.
local base_info = { group_id = 201020001 }

monsters = {
	{ config_id = 1, monster_id = 20010101, pos = { x = -1665.0, y = 194.0, z = -2783.6 }, rot = { y = 270.0 }, level = 90 },
	{ config_id = 2, monster_id = 20010301, pos = { x = -1669.4, y = 194.0, z = -2774.2 }, rot = { y = 220.0 }, level = 90 },
	{ config_id = 3, monster_id = 20010501, pos = { x = -1679.4, y = 194.0, z = -2771.9 }, rot = { y = 180.0 }, level = 90 },
	{ config_id = 4, monster_id = 20010801, pos = { x = -1687.5, y = 194.0, z = -2778.4 }, rot = { y = 120.0 }, level = 90 },
	{ config_id = 5, monster_id = 20011001, pos = { x = -1687.5, y = 194.0, z = -2788.8 }, rot = { y = 60.0 }, level = 90 },
	{ config_id = 6, monster_id = 20011201, pos = { x = -1679.4, y = 194.0, z = -2795.4 }, rot = { y = 0.0 }, level = 90 },
	{ config_id = 7, monster_id = 20011401, pos = { x = -1669.4, y = 194.0, z = -2793.0 }, rot = { y = 320.0 }, level = 90 },
	{ config_id = 8, monster_id = 20012301, pos = { x = -1676.8, y = 194.0, z = -2758.0 }, rot = { y = 180.0 }, level = 95 }
}

npcs = { }

gadgets = {
	{ config_id = 101, gadget_id = 70210061, pos = { x = -1660.8, y = 194.1, z = -2783.6 }, rot = { x = 270.0 }, level = 1, persistent = true },
	{ config_id = 102, gadget_id = 70210059, pos = { x = -1666.8, y = 194.1, z = -2771.1 }, rot = { x = 270.0 }, level = 1, persistent = true },
	{ config_id = 103, gadget_id = 70210060, pos = { x = -1680.4, y = 194.1, z = -2768.0 }, rot = { x = 270.0 }, level = 1, persistent = true },
	{ config_id = 104, gadget_id = 70210062, pos = { x = -1691.2, y = 194.1, z = -2776.6 }, rot = { x = 270.0 }, level = 1, persistent = true },
	{ config_id = 105, gadget_id = 70210057, pos = { x = -1691.2, y = 194.1, z = -2790.6 }, rot = { x = 270.0 }, level = 1, persistent = true },
	{ config_id = 106, gadget_id = 70210058, pos = { x = -1680.4, y = 194.1, z = -2799.2 }, rot = { x = 270.0 }, level = 1, persistent = true },
	{ config_id = 107, gadget_id = 70210055, pos = { x = -1666.8, y = 194.1, z = -2796.1 }, rot = { x = 270.0 }, level = 1, persistent = true },
	{ config_id = 200, gadget_id = 70211149, pos = { x = -1676.8, y = 194.0, z = -2783.6 }, rot = { y = 0.0 }, level = 90, drop_tag = "战斗高级蒙德", state = GadgetState.ChestLocked, isOneoff = true, persistent = true }
}

regions = { }

triggers = {
	{ config_id = 1001, name = "ALL_SLIMES_DEFEATED", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_ALL_SLIMES_DEFEATED", action = "action_ALL_SLIMES_DEFEATED" }
}

variables = { }

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
	{ monsters = { 1, 2, 3, 4, 5, 6, 7, 8 }, gadgets = { 101, 102, 103, 104, 105, 106, 107, 200 }, regions = { }, triggers = { "ALL_SLIMES_DEFEATED" }, rand_weight = 100 }
}

function condition_ALL_SLIMES_DEFEATED(context, evt)
	return ScriptLib.GetGroupMonsterCountByGroupId(context, 201020001) == 0
end

function action_ALL_SLIMES_DEFEATED(context, evt)
	return ScriptLib.SetGadgetStateByConfigId(context, 200, GadgetState.Default)
end
