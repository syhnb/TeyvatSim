-- 7.1 Spiral Abyss reconstruction: scene 33883, group 233883004
-- Monsters: 2 across 1 wave(s).
local base_info = {
	group_id = 233883004
}

monsters = {
	{ config_id = 4001, monster_id = 23085301, pos = { x = -1.717, y = -0.100, z = 8.835 }, rot = { x = 0.000, y = 169.002, z = 0.000 }, level = 1, disableWander = true, isElite = true },
	{ config_id = 4002, monster_id = 23085101, pos = { x = 1.717, y = -0.100, z = 8.835 }, rot = { x = 0.000, y = 190.998, z = 0.000 }, level = 1, disableWander = true, isElite = true },
}

npcs = {
}

gadgets = {
	{ config_id = 3006, gadget_id = 70900205, pos = { x = 6.220, y = -1.386, z = 3.136 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 }
}

regions = {
}

triggers = {
	{ config_id = 1004001, name = "ANY_MONSTER_LIVE_1004001", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_ANY_MONSTER_LIVE_1004001", action = "action_ANY_MONSTER_LIVE_1004001" },
	{ config_id = 1004002, name = "CHALLENGE_SUCCESS_1004002", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "2", condition = "", action = "action_CHALLENGE_SUCCESS_1004002" },
	{ config_id = 1004003, name = "CHALLENGE_FAIL_1004003", event = EventType.EVENT_CHALLENGE_FAIL, source = "2", condition = "", action = "action_CHALLENGE_FAIL_1004003" },
}

variables = {
	{ config_id = 1, name = "monster_wave", value = 0, no_refresh = false }
}

init_config = {
	suite = 1,
	end_suite = 0,
	rand_suite = false
}

suites = {
	{ monsters = { }, gadgets = { 3006 }, regions = { }, triggers = { }, rand_weight = 100 },
	{ monsters = { 4001, 4002 }, gadgets = { 3006 }, regions = { }, triggers = { "ANY_MONSTER_LIVE_1004001", "CHALLENGE_SUCCESS_1004002", "CHALLENGE_FAIL_1004003" }, rand_weight = 100 },
}

--================================================================
-- 
-- 触发器
-- 
--================================================================

-- 触发条件
function condition_ANY_MONSTER_LIVE_1004001(context, evt)
	if 4001 ~= evt.param1 then
		return false
	end
	
	return true
end

-- 触发操作
function action_ANY_MONSTER_LIVE_1004001(context, evt)
	local tpl_time = ScriptLib.GetGroupVariableValueByGroup(context, "TPL_TIME", 233883001)
	if tpl_time == nil or tpl_time < 0 then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_by_remainTime")
		return -1
	elseif tpl_time < 1 then
		tpl_time = 0
	end
	if 0 ~= ScriptLib.ActiveChallenge(context, 2, 198, tpl_time, 233883004, 2, 0) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_by_remainTime")
		return -1
	end
	
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "monster_wave", 1) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : change_GroupVariable")
		return -1
	end
	
	return 0
end

-- 触发操作
function action_CHALLENGE_SUCCESS_1004002(context, evt)
	if 0 ~= ScriptLib.SetGroupVariableValueByGroup(context, "stage", 2, 233883001) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_groupVariable_by_group")
		return -1
	end
	if 0 ~= ScriptLib.SetIsAllowUseSkill(context, 0) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_allow_use_skill")
		return -1
	end
	
	return 0
end

-- 触发操作
function action_CHALLENGE_FAIL_1004003(context, evt)
	if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 233883004, suite = 1 }) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : refresh_group_to_suite")
		return -1
	end
	if 0 ~= ScriptLib.CauseDungeonFail(context) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : cause_dungeonfail")
		return -1
	end
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233883002, 2001, GadgetState.GearAction2) then
		return -1
	end
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233883009, 9001, GadgetState.Default) then
		return -1
	end
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233883009, 9002, GadgetState.Default) then
		return -1
	end
	
	return 0
end
