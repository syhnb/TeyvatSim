-- Auto-generated spawn data
local base_info = {
    group_id = 240799002
}

monsters = {
    { config_id = 2005, monster_id = 26290101, pos = { x = 500.149994, y = 50.112999, z = 492.377991 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 100,  isElite = true, affix = { 1008 }, title_id = 8133, special_name_id = 2813301}
}

gadgets = {
    { config_id = 2003, gadget_id = 70290196, pos = { x = 499.601990, y = 46.716000, z = 514.127014 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, state = 0 }
}

triggers = {
    { config_id = 12001, name = "ANY_MONSTER_LIVE_2001", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_2001", action = "action_EVENT_ANY_MONSTER_LIVE_2001" },
    { config_id = 12002, name = "ANY_MONSTER_DIE_2002", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_2002", action = "action_EVENT_ANY_MONSTER_DIE_2002" },
    { config_id = 12003, name = "CHALLENGE_FAIL_2003", event = EventType.EVENT_CHALLENGE_FAIL, source = "1", condition = "", action = "action_EVENT_CHALLENGE_FAIL_2003" },
    { config_id = 12004, name = "CHALLENGE_SUCCESS_2004", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "1", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_2004" }
}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

suites = {
    {
        monsters = { },
        gadgets = { 2003 },
        regions = { },
        triggers = { "ANY_MONSTER_LIVE_2001", "ANY_MONSTER_DIE_2002", "CHALLENGE_FAIL_2003", "CHALLENGE_SUCCESS_2004" },
        rand_weight = 100
    }
}

function condition_EVENT_ANY_MONSTER_LIVE_2001(context, evt)
    return evt.param1 == 2005
end

function action_EVENT_ANY_MONSTER_LIVE_2001(context, evt)
    return ScriptLib.ActiveChallenge(context, 1, 197, 600, 240799002, 1, 0)
end

-- Monster die: If all are dead, stop challenge
function condition_EVENT_ANY_MONSTER_DIE_2002(context, evt)
    return ScriptLib.GetGroupMonsterCount(context) == 0
end

function action_EVENT_ANY_MONSTER_DIE_2002(context, evt)
    return ScriptLib.StopChallenge(context, 1, 0)
end

-- Challenge fail
function action_EVENT_CHALLENGE_FAIL_2003(context, evt)
    ScriptLib.RefreshGroup(context, { group_id = 240799002, suite = 1 })
    return ScriptLib.CauseDungeonFail(context)
end

-- Challenge success
function action_EVENT_CHALLENGE_SUCCESS_2004(context, evt)
    return 0
end

