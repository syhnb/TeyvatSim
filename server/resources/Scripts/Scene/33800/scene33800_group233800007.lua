local base_info = {
    group_id = 233800007
}

monsters = {
    { config_id = 7039, monster_id = 24090501, pos = { x = 0.018, y = -0.102, z = 0.446 }, rot = { x = 0, y = 0, z = 0 }, level = 36, drop_id = 1000100 }
}

triggers = {
    { config_id = 1007001, name = "ANY_MONSTER_LIVE_7001", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_7001", action = "action_EVENT_ANY_MONSTER_LIVE_7001" },
    { config_id = 1007002, name = "ANY_MONSTER_DIE_7002", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_7002", action = "action_EVENT_ANY_MONSTER_DIE_7002" },
    { config_id = 1007003, name = "CHALLENGE_FAIL_7003", event = EventType.EVENT_CHALLENGE_FAIL, source = "1", condition = "", action = "action_EVENT_CHALLENGE_FAIL_7003" },
     { config_id = 1007004, name = "CHALLENGE_SUCCESS_7004", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "1", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_7004" }
}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

suites = {
    {
        monsters = {  },
        gadgets = {},
        regions = {},
        triggers = { "ANY_MONSTER_LIVE_7001", "ANY_MONSTER_DIE_7002", "CHALLENGE_FAIL_7003", "CHALLENGE_SUCCESS_7004" },
        rand_weight = 100
    }
}

-- 触发：怪物活跃，开始挑战
function condition_EVENT_ANY_MONSTER_LIVE_7001(context, evt)
    return evt.param1 == 7039
end

function action_EVENT_ANY_MONSTER_LIVE_7001(context, evt)
    if 0 ~= ScriptLib.ActiveChallenge(context, 1, 197, 600, 233800007, 1, 0) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_failed")
        return -1
    end
    return 0
end

-- 触发：怪物死亡后
function condition_EVENT_ANY_MONSTER_DIE_7002(context, evt)
    return evt.param1 == 7039
end

function action_EVENT_ANY_MONSTER_DIE_7002(context, evt)
    if evt.param1 == 7039 then
        if 0 ~= ScriptLib.StopChallenge(context, 1, 0) then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : stop_challenge_failed")
            return -1
        end

        local monster_list = {8044, 8045, 8046}
        if 0 ~= ScriptLib.AutoMonsterTide(context, 1, 233800008, monster_list, 3, 3, 3) then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : auto_monster_tide_failed")
            return -1
        end

        return 0
    end

    return 0
end



-- 失败处理
function action_EVENT_CHALLENGE_FAIL_7003(context, evt)
    if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 233800007, suite = 1 }) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : refresh_group_failed")
        return -1
    end
    if 0 ~= ScriptLib.CauseDungeonFail(context) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : cause_dungeon_fail_failed")
        return -1
    end
    return 0
end


function action_EVENT_CHALLENGE_SUCCESS_7004(context, evt)
    -- 队伍切换为队伍2（Tower镜像爬塔相关）
    if 0 ~= ScriptLib.TowerMirrorTeamSetUp(context, 2) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_team_setup")
        return -1
    end
    return 0
end