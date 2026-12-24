-- 基础信息
local base_info = {
    group_id = 233800006
}

-- 装置
gadgets = {
    { config_id = 6001, gadget_id = 70360367, pos = { x = 0.026, y = -0.159, z = 10.009 }, rot = { x = 0, y = 0.15, z = 0 }, state = 0 }
}

-- 触发器
triggers = {
    { config_id = 1006002, name = "GADGET_CREATE_6002", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_6002", action = "action_EVENT_GADGET_CREATE_6002" },
    { config_id = 1006003, name = "SELECT_OPTION_6003", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_6003", action = "action_EVENT_SELECT_OPTION_6003", trigger_count = 0 },
}

-- 初始化配置
init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

-- 小组配置
suites = {
    {
        monsters = { },
        gadgets = { 6001 },
        regions = { },
        triggers = { "GADGET_CREATE_6002", "SELECT_OPTION_6003" },
        rand_weight = 100
    }
}

-- 触发条件
function condition_EVENT_GADGET_CREATE_6002(context, evt)
    return evt.param1 == 6001
end

-- 触发操作
function action_EVENT_GADGET_CREATE_6002(context, evt)
    -- 设置操作台选项为175
    if 0 ~= ScriptLib.SetWorktopOptionsByGroupId(context, 233800006, 6001, {175}) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_worktop_options_by_configid")
        return -1
    end
    return 0
end

-- 触发条件
function condition_EVENT_SELECT_OPTION_6003(context, evt)
    return evt.param1 == 6001 and evt.param2 == 175
end

-- 触发操作
function action_EVENT_SELECT_OPTION_6003(context, evt)
    -- 允许使用技能
    if 0 ~= ScriptLib.SetIsAllowUseSkill(context, 1) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_allow_use_skill")
        return -1
    end

    -- 使用 AutoMonsterTide 从 233800007 组刷出怪物 1001，数量为1，最小最大同为1
    if 0 ~= ScriptLib.AutoMonsterTide(context, 1, 233800007, {7039}, 1, 1, 1) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : auto_monster_tide_failed")
        return -1
    end

    -- 删除操作台选项
    if 0 ~= ScriptLib.DelWorktopOptionByGroupId(context, 233800006, 6001, 175) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : del_worktop_option_failed")
        return -1
    end

    -- 设置装置状态为 GearStop
    if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233800006, 6001, GadgetState.GearStop) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_failed")
        return -1
    end

    return 0
end
