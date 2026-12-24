local base_info = {
    group_id = 233801007
}

monsters = {
    { config_id = 7039, monster_id = 24010301, pos = { x = 0.018, y = -0.102, z = -10.050 }, rot = { x = 0, y = 0, z = 0 }, level = 36, affix = { 1043 }, drop_id = 1000100 },
    { config_id = 7041, monster_id = 24030201, pos = { x = -5.111, y = -0.102, z = -0.017 }, rot = { x = 0, y = 90, z = 0 }, level = 36, affix = { 1043 }, drop_id = 1000100 },
    { config_id = 7043, monster_id = 24066202, pos = { x = 5.978, y = -0.102, z = -0.017 }, rot = { x = 0, y = 270, z = 0 }, level = 36, affix = { 40701, 1043 }, drop_id = 1000100 }
}

variables = {
    { config_id = 1, name = "wave", value = 0, no_refresh = false }
}

triggers = {
    { config_id = 7001, name = "ANY_MONSTER_LIVE_7001", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_MONSTER_LIVE_7039", action = "action_MONSTER_LIVE_7039" },
    { config_id = 7002, name = "ANY_MONSTER_DIE_7002", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_MONSTER_DIE_7039", action = "action_MONSTER_DIE_7039" },
    { config_id = 7003, name = "ANY_MONSTER_DIE_7003", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_MONSTER_DIE_7041", action = "action_MONSTER_DIE_7041" },
    { config_id = 7004, name = "ANY_MONSTER_DIE_7004", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_MONSTER_DIE_7043", action = "action_MONSTER_DIE_7043" }
}

gadgets = {
    { config_id = 7010, gadget_id = 70290196, pos = { x = 5.917, y = -0.566, z = 2.600 }, rot = { x = 0, y = 0, z = 0 }, state = 0 }
}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

suites = {
    {
        monsters = {},
        gadgets = {},
        regions = {},
        triggers = {
            "ANY_MONSTER_LIVE_7001",
            "ANY_MONSTER_DIE_7002",
            "ANY_MONSTER_DIE_7003",
            "ANY_MONSTER_DIE_7004"
        },
        rand_weight = 100
    }
}

-- Start challenge
function condition_MONSTER_LIVE_7039(context, evt)
    return evt.param1 == 7039
end

function action_MONSTER_LIVE_7039(context, evt)
    ScriptLib.SetGroupVariableValue(context, "wave", 1)
    if 0 ~= ScriptLib.ActiveChallenge(context, 1, 197, 600, 233801007, 3, 0) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_failed")
        return -1
    end
    return 0
end

-- 7039 dead → spawn 7041
function condition_MONSTER_DIE_7039(context, evt)
    return evt.param1 == 7039
end

function action_MONSTER_DIE_7039(context, evt)
    ScriptLib.CreateMonster(context, { config_id = 7041, delay_time = 0 })
    ScriptLib.SetGroupVariableValue(context, "wave", 2)
    return 0
end

-- 7041 dead → spawn 7043
function condition_MONSTER_DIE_7041(context, evt)
    return evt.param1 == 7041
end

function action_MONSTER_DIE_7041(context, evt)
    ScriptLib.CreateMonster(context, { config_id = 7043, delay_time = 0 })
    ScriptLib.SetGroupVariableValue(context, "wave", 3)
    return 0
end

-- 7043 dead → spawn next wave (from 233801008 via AutoMonsterTide)
function condition_MONSTER_DIE_7043(context, evt)
    return evt.param1 == 7043
end

function action_MONSTER_DIE_7043(context, evt)
    -- Stop current challenge
    if 0 ~= ScriptLib.StopChallenge(context, 1, 1) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : stop_challenge_failed")
        return -1
    end

    -- Switch back to team 1 (optional here, can be delayed to end of 233801008 if needed)
    if 0 ~= ScriptLib.TowerMirrorTeamSetUp(context, 2) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : team_switch_failed")
        return -1
    end

    -- Start next wave using AutoMonsterTide from group 233801008
    local next_monster = {8043}
    if 0 ~= ScriptLib.AutoMonsterTide(context, 1, 233801008, next_monster, 1, 1, 1) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : auto_monster_tide_failed")
        return -1
    end

    return 0
end
