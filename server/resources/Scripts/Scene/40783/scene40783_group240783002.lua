-- Auto-generated spawn data
local base_info = {
    group_id = 240783002
}

monsters = {
    { config_id = 2004, monster_id = 24061201, pos = { x = 0.005000, y = 9.202000, z = -8.606000 }, affix = { 1008 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 1, title_id = 6142, special_name_id = 2614101 },
    { config_id = 2005, monster_id = 24060401, pos = { x = 4.630000, y = 9.249000, z = -7.000000 }, affix = { 1008 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 1, title_id = 6134, special_name_id = 2613117 },
    { config_id = 2006, monster_id = 24060401, pos = { x = -5.381000, y = 9.249000, z = -7.130000 }, affix = { 1008 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 1, title_id = 6134, special_name_id = 2613113 },
    { config_id = 2007, monster_id = 24061001, pos = { x = 2.921000, y = 9.202000, z = -11.038000 }, affix = { 1008 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 1, title_id = 6140, special_name_id = 2614001 },
    { config_id = 2008, monster_id = 24060901, pos = { x = -3.125000, y = 9.202000, z = -10.894000 }, affix = { 1008 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 1, title_id = 6139, special_name_id = 2613901 }
}

triggers = {
    { config_id = 12001, name = "ANY_MONSTER_LIVE_2001", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_2001", action = "action_EVENT_ANY_MONSTER_LIVE_2001" },
    { config_id = 12002, name = "ANY_MONSTER_DIE_2002", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_2002", action = "action_EVENT_ANY_MONSTER_DIE_2002" },
    { config_id = 12003, name = "CHALLENGE_FAIL_2003", event = EventType.EVENT_CHALLENGE_FAIL, source = "1", condition = "", action = "action_EVENT_CHALLENGE_FAIL_2003" },
    { config_id = 12004, name = "CHALLENGE_SUCCESS_2004", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "1", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_2004" },
      { config_id = 18002, name = "VARIABLE_CHANGE_8002", event = EventType.EVENT_VARIABLE_CHANGE, source = "",
        condition = "condition_EVENT_VARIABLE_CHANGE_8002", action = "action_EVENT_VARIABLE_CHANGE_8002" }
}

gadgets = {
    { config_id = 2003, gadget_id = 70900205, pos = { x = -0.045000, y = 5.089000, z = 12.229000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, state = 0 }
}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

variables = {
    { config_id = 1, name = "monster_dead", value = 0, no_refresh = false }
}

suites = {
    {
        monsters = {  },
        gadgets = { 2003 },
        regions = { },
        triggers = { 
    "ANY_MONSTER_LIVE_2001", 
    "ANY_MONSTER_DIE_2002", 
    "CHALLENGE_FAIL_2003", 
    "CHALLENGE_SUCCESS_2004", 
    "VARIABLE_CHANGE_8002" 
},
        rand_weight = 100
    }
}

function condition_EVENT_ANY_MONSTER_LIVE_2001(context, evt)
    return evt.param1 == 2004
end

function action_EVENT_ANY_MONSTER_LIVE_2001(context, evt)
    return ScriptLib.ActiveChallenge(context, 1, 197, 600, 240783002, 5, 0)
end

-- Monster die: Track wave 1 deaths, handle wave 2 end
function action_EVENT_ANY_MONSTER_DIE_2002(context, evt)
    local cid = evt.param1

    -- Count deaths from first wave
    if cid == 2004 or cid == 2005 or cid == 2006 then
        local current = ScriptLib.GetGroupVariableValue(context, "monster_dead")
        ScriptLib.SetGroupVariableValue(context, "monster_dead", current + 1)
    end

    -- If both wave 2 monsters are dead → stop challenge
    if cid == 2007 or cid == 2008 then
        if ScriptLib.GetGroupMonsterCount(context) == 0 then
            return ScriptLib.StopChallenge(context, 1, 0)
        end
    end

    return 0
end

function condition_EVENT_VARIABLE_CHANGE_8002(context, evt)
    if evt.param1 == evt.param2 then
        return false
    end
    -- Trigger as soon as first wave total deaths reach 3+
    return ScriptLib.GetGroupVariableValue(context, "monster_dead") >= 3
end

function action_EVENT_VARIABLE_CHANGE_8002(context, evt)
    -- Spawn wave 2 directly
    ScriptLib.CreateMonster(context, { config_id = 2007 })
    ScriptLib.CreateMonster(context, { config_id = 2008 })
    return 0
end

function action_EVENT_CHALLENGE_FAIL_2003(context, evt)
    ScriptLib.RefreshGroup(context, { group_id = 240783002, suite = 1 })
    return ScriptLib.CauseDungeonFail(context)
end

function action_EVENT_CHALLENGE_SUCCESS_2004(context, evt)
    return 0
end
