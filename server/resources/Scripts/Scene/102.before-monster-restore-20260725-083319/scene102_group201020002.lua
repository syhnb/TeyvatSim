-- Seven-element Moonbeast trial on the upper Frostmoon platform.
local base_info = { group_id = 201020002 }

monsters = {
	{ config_id = 1, monster_id = 20080101, pos = { x = -1432.3, y = 363.4, z = -2541.6 }, rot = { y = 270.0 }, level = 95 },
	{ config_id = 2, monster_id = 20080201, pos = { x = -1437.6, y = 363.4, z = -2530.6 }, rot = { y = 220.0 }, level = 95 },
	{ config_id = 3, monster_id = 20080301, pos = { x = -1449.4, y = 363.4, z = -2528.0 }, rot = { y = 180.0 }, level = 95 },
	{ config_id = 4, monster_id = 20080401, pos = { x = -1459.0, y = 363.4, z = -2536.0 }, rot = { y = 120.0 }, level = 95 },
	{ config_id = 5, monster_id = 20080501, pos = { x = -1459.0, y = 363.4, z = -2548.0 }, rot = { y = 60.0 }, level = 95 },
	{ config_id = 6, monster_id = 20080601, pos = { x = -1449.4, y = 363.4, z = -2556.0 }, rot = { y = 0.0 }, level = 95 },
	{ config_id = 7, monster_id = 20080701, pos = { x = -1437.6, y = 363.4, z = -2553.0 }, rot = { y = 320.0 }, level = 95 }
}

npcs = { }

gadgets = {
	{ config_id = 200, gadget_id = 70211149, pos = { x = -1446.3, y = 363.4, z = -2541.6 }, rot = { y = 0.0 }, level = 95, drop_tag = "战斗高级蒙德", state = GadgetState.ChestLocked, isOneoff = true, persistent = true }
}

regions = { }

triggers = {
	{ config_id = 1001, name = "ALL_MOONBEASTS_DEFEATED", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_ALL_MOONBEASTS_DEFEATED", action = "action_ALL_MOONBEASTS_DEFEATED" }
}

variables = { }

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
	{ monsters = { 1, 2, 3, 4, 5, 6, 7 }, gadgets = { 200 }, regions = { }, triggers = { "ALL_MOONBEASTS_DEFEATED" }, rand_weight = 100 }
}

function condition_ALL_MOONBEASTS_DEFEATED(context, evt)
	return ScriptLib.GetGroupMonsterCountByGroupId(context, 201020002) == 0
end

function action_ALL_MOONBEASTS_DEFEATED(context, evt)
	return ScriptLib.SetGadgetStateByConfigId(context, 200, GadgetState.Default)
end
