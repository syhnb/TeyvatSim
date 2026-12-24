local base_info = {
    group_id = 233802007
}

monsters = {
    { config_id = 7039, monster_id = 26260103, pos = { x = 14.989, y = -0.102, z = -0.060 }, rot = { x = 0, y = 270, z = 0 }, level = 36, affix = { 1043 }, drop_id = 1000100, pose_id = 0, title_id = 8121, special_name_id = 2812101 },
    { config_id = 7040, monster_id = 26261102, pos = { x = -15.123, y = -0.102, z = -0.048 }, rot = { x = 0, y = 90, z = 0 }, level = 36, affix = { 1043 }, drop_id = 1000100, pose_id = 0, title_id = 8126, special_name_id = 2812101 }
}

gadgets = {
    { config_id = 7010, gadget_id = 70290196, pos = { x = 5.917, y = -0.566, z = 2.600 }, rot = { x = 0, y = 0, z = 0 }, state = 0 }
}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

triggers = {
    { config_id = 1007001, name = "ANY_MONSTER_LIVE_7001", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_7001", action = "action_EVENT_ANY_MONSTER_LIVE_7001" },
    { config_id = 1007002, name = "ANY_MONSTER_DIE_7002", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_7002", action = "action_EVENT_ANY_MONSTER_DIE_7002" }
}

suites = {
    {
        monsters = {},
        gadgets = { 7010 },
        regions = {},
        triggers = { "ANY_MONSTER_LIVE_7001", "ANY_MONSTER_DIE_7002" },
        rand_weight = 100
    }
}

function condition_EVENT_ANY_MONSTER_LIVE_7001(context, evt)
    return evt.param1 == 7039 or evt.param1 == 7040
end

function action_EVENT_ANY_MONSTER_LIVE_7001(context, evt)
    if 0 ~= ScriptLib.ActiveChallenge(context, 1, 197, 600, 233802007, 2, 0) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_failed")
        return -1
    end
    return 0
end

function condition_EVENT_ANY_MONSTER_DIE_7002(context, evt)
    local remain = ScriptLib.GetGroupMonsterCount(context)
    return remain == 0
end

function action_EVENT_ANY_MONSTER_DIE_7002(context, evt)
    if 0 ~= ScriptLib.StopChallenge(context, 1, 1) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : stop_challenge_failed")
        return -1
    end
    -- Switch team 2 as you do now
    if 0 ~= ScriptLib.TowerMirrorTeamSetUp(context, 2) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_team_setup_failed")
        return -1
    end
    -- Spawn the first 3 monsters from 233802008 via AutoMonsterTide
    local monster_list = {8044, 8045, 8046}
    if 0 ~= ScriptLib.AutoMonsterTide(context, 1, 233802008, monster_list, 3, 3, 3) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : auto_monster_tide_failed")
        return -1
    end
    return 0
end
