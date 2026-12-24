
local base_info = {
    group_id = 233802008
}

monsters = {
    { config_id = 8044, monster_id = 26220201, pos = { x = 0.005000, y = -0.102000, z = 6.035000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 100, title_id = 8096, special_name_id = 2809101 },
    { config_id = 8045, monster_id = 26220201, pos = { x = 2.012000, y = -0.102000, z = 6.035000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 100, title_id = 8096, special_name_id = 2809101 },
    { config_id = 8046, monster_id = 26220201, pos = { x = -2.079000, y = -0.102000, z = 6.035000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 100, title_id = 8096, special_name_id = 2809101 },
    { config_id = 8043, monster_id = 26220303, pos = { x = 0.005000, y = -0.102000, z = 0.004000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 36, drop_id = 1000100, pose_id = 101, title_id = 8111, special_name_id = 2810101 }
}

variables = {
    { config_id = 1, name = "monster_dead", value = 0, no_refresh = false }
}

triggers = {
    { config_id = 8001, name = "ANY_MONSTER_DIE_8001", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "", action = "action_EVENT_ANY_MONSTER_DIE_8001", trigger_count = 0 },
    { config_id = 8002, name = "VARIABLE_CHANGE_8002", event = EventType.EVENT_VARIABLE_CHANGE, source = "monster_dead", condition = "condition_EVENT_VARIABLE_CHANGE_8002", action = "action_EVENT_VARIABLE_CHANGE_8002" },
    { config_id = 8003, name = "ANY_MONSTER_LIVE_8003", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_8003", action = "action_EVENT_ANY_MONSTER_LIVE_8003" }
}





gadgets = {
    { config_id = 8009, gadget_id = 70290196, pos = { x = 5.917000, y = -0.566000, z = 2.600000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, state = 0 }
}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

suites = {
    {
        monsters = {  },
        gadgets = { 8009 },
        regions = { },
        triggers = { "ANY_MONSTER_DIE_8001", "VARIABLE_CHANGE_8002", "ANY_MONSTER_LIVE_8003" },
        rand_weight = 100
    }
}

function action_EVENT_ANY_MONSTER_DIE_8001(context, evt)
    local cid = evt.param1

 
    if cid == 8044 or cid == 8045 or cid == 8046 then 
        local current = ScriptLib.GetGroupVariableValue(context, "monster_dead")
        ScriptLib.SetGroupVariableValue(context, "monster_dead", current + 1)
    end


    if cid == 8043 then
        if 0 ~= ScriptLib.StopChallenge(context, 1, 0) then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : stop_challenge_failed")
            return -1
        end

    
        if 0 ~= ScriptLib.TowerMirrorTeamSetUp(context, 1) then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_team_setup_failed")
            return -1
        end
    end

    return 0
end

function condition_EVENT_VARIABLE_CHANGE_8002(context, evt)
    return evt.param1 == 3 and evt.param2 ~= 3
end

function action_EVENT_VARIABLE_CHANGE_8002(context, evt)
   
    ScriptLib.CreateMonster(context, { config_id = 8043 })
    return 0
end

function condition_EVENT_ANY_MONSTER_LIVE_8003(context, evt)
   
    return evt.param1 == 8044 or evt.param1 == 8045 or evt.param1 == 8046 or evt.param1 == 8043
end

function action_EVENT_ANY_MONSTER_LIVE_8003(context, evt)
    if 0 ~= ScriptLib.ActiveChallenge(context, 1, 197, 600, 233802008, 4, 0) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_failed")
        return -1
    end
    return 0
end