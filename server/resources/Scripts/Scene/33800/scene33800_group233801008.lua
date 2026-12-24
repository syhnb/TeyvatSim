local base_info = {
    group_id = 233801008
}

monsters = {
    { config_id = 8043, monster_id = 25410101, pos = { x = 0.005, y = -0.102, z = -10.109 }, rot = { x = 0, y = 0, z = 0 }, affix = { 5271 }, level = 36, drop_id = 1000100, isElite = true },
    { config_id = 8045, monster_id = 26260803, pos = { x = -5.111, y = -0.102, z = -0.017 }, rot = { x = 0, y = 90, z = 0 }, level = 36, drop_id = 1000100 },
    { config_id = 8046, monster_id = 26270201, pos = { x = 5.978, y = -0.102, z = 3.003 }, rot = { x = 0, y = 270, z = 0 }, level = 36, drop_id = 1000100 },
    { config_id = 8048, monster_id = 26270201, pos = { x = 5.978, y = -0.102, z = -3.041 }, rot = { x = 0, y = 270, z = 0 }, level = 36, drop_id = 1000100 }
}

variables = {
    { config_id = 1, name = "wave", value = 0, no_refresh = false }
}

triggers = {
    { config_id = 8001, name = "ANY_MONSTER_LIVE_8001", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_MONSTER_LIVE_8043", action = "action_MONSTER_LIVE_8043" },
    { config_id = 8002, name = "ANY_MONSTER_DIE_8002", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_MONSTER_DIE_8043", action = "action_MONSTER_DIE_8043" },
    { config_id = 8003, name = "ANY_MONSTER_DIE_8003", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_MONSTER_DIE_8045", action = "action_MONSTER_DIE_8045" },
    { config_id = 8004, name = "ANY_MONSTER_DIE_8004", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "", action = "action_MONSTER_DIE_TIDE_END", trigger_count = 0 }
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
            "ANY_MONSTER_LIVE_8001",
            "ANY_MONSTER_DIE_8002",
            "ANY_MONSTER_DIE_8003",
            "ANY_MONSTER_DIE_8004"
        },
        rand_weight = 100
    }
}

-- Start challenge when first monster goes live
function condition_MONSTER_LIVE_8043(context, evt)
    return evt.param1 == 8043
end

function action_MONSTER_LIVE_8043(context, evt)
    ScriptLib.SetGroupVariableValue(context, "wave", 1)
    if 0 ~= ScriptLib.ActiveChallenge(context, 1, 197, 600, 233801008, 4, 0) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_failed")
        return -1
    end
    return 0
end

-- Spawn second monster when 8043 dies
function condition_MONSTER_DIE_8043(context, evt)
    return evt.param1 == 8043
end

function action_MONSTER_DIE_8043(context, evt)
    ScriptLib.CreateMonster(context, { config_id = 8045, delay_time = 0 })
    ScriptLib.SetGroupVariableValue(context, "wave", 2)
    return 0
end

-- Spawn last two monsters via tide
function condition_MONSTER_DIE_8045(context, evt)
    return evt.param1 == 8045
end

function action_MONSTER_DIE_8045(context, evt)
    local monsters = {8046, 8048}
    if 0 ~= ScriptLib.AutoMonsterTide(context, 1, 233801008, monsters, 2, 2, 2) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : auto_monster_tide_failed")
        return -1
    end
    ScriptLib.SetGroupVariableValue(context, "wave", 3)
    return 0
end

-- When all monsters are dead, stop challenge and switch back to team 1
function action_MONSTER_DIE_TIDE_END(context, evt)
    local remain = ScriptLib.GetGroupMonsterCount(context)
    if remain == 0 then
        if 0 ~= ScriptLib.StopChallenge(context, 1, 1) then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : stop_challenge_failed")
            return -1
        end
        if 0 ~= ScriptLib.TowerMirrorTeamSetUp(context, 1) then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_team_setup_failed")
            return -1
        end
        local monsters_802007 = {7039, 7040}  -- monster config_ids in 233802007

    if 0 ~= ScriptLib.AutoMonsterTide(context, 1, 233802007, monsters_802007, 2, 2, 2) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : auto_monster_tide_failed")
        return -1
    end
    end
    return 0
end
