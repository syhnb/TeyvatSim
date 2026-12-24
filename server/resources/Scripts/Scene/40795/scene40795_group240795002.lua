-- Group: 240795002
local base_info = {
    group_id = 240795002
}

-- Monsters
monsters = {
    { config_id = 2004, monster_id = 26270201, pos = { x = 506.893005, y = 69.848999, z = 490.976013 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, affix = { 1008 }, level = 36, drop_id = 1000100, pose_id = 100, title_id = 8132, special_name_id = 2813101, isElite = true },
    { config_id = 2005, monster_id = 26270201, pos = { x = 492.165985, y = 69.848999, z = 491.204987 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, affix = { 1008 }, level = 36, drop_id = 1000100, pose_id = 100, title_id = 8132, special_name_id = 2813101, isElite = true },
    { config_id = 2010, monster_id = 26270201, pos = { x = 500.006012, y = 69.848999, z = 485.444000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, affix = { 1008 }, level = 36, drop_id = 1000100, pose_id = 100, title_id = 8132, special_name_id = 2813101, isElite = true }
}

-- Gadgets
gadgets = {
    { config_id = 2001, gadget_id = 70290196, pos = { x = 505.915009, y = 69.848999, z = 508.462006 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, state = 0 }
}

-- Triggers
triggers = {
    { config_id = 12001, name = "ANY_MONSTER_LIVE_2001", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_2001", action = "action_EVENT_ANY_MONSTER_LIVE_2001" },
    { config_id = 12002, name = "ANY_MONSTER_DIE_2002", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_2002", action = "action_EVENT_ANY_MONSTER_DIE_2002" },
    { config_id = 12003, name = "CHALLENGE_FAIL_2003", event = EventType.EVENT_CHALLENGE_FAIL, source = "1", condition = "", action = "action_EVENT_CHALLENGE_FAIL_2003" },
    { config_id = 12004, name = "CHALLENGE_SUCCESS_2004", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "1", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_2004" }
}

-- Init Config
init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

-- Suites
suites = {
    {
        monsters = {},
        gadgets = { 2001 },
        regions = {},
        triggers = { "ANY_MONSTER_LIVE_2001", "ANY_MONSTER_DIE_2002", "CHALLENGE_FAIL_2003", "CHALLENGE_SUCCESS_2004" },
        rand_weight = 100
    }
}

-- Monster live: Start challenge
function condition_EVENT_ANY_MONSTER_LIVE_2001(context, evt)
    return evt.param1 == 2004 or evt.param1 == 2005 or evt.param1 == 2010
end

function action_EVENT_ANY_MONSTER_LIVE_2001(context, evt)
    return ScriptLib.ActiveChallenge(context, 1, 197, 600, 240795002, 3, 0)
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
    ScriptLib.RefreshGroup(context, { group_id = 240795002, suite = 1 })
    return ScriptLib.CauseDungeonFail(context)
end

-- Challenge success
function action_EVENT_CHALLENGE_SUCCESS_2004(context, evt)
    return 0
end
