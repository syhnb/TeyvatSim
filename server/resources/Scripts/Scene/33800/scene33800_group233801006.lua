-- Auto-generated spawn data
local base_info = {
    group_id = 233801006
}


gadgets = {
    { config_id = 6001, gadget_id = 70360367, pos = { x = 0.000000, y = -0.102000, z = -0.001000 }, rot = { x = 0.000, y = 0.150, z = 0.000 }, state = 0 }
}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

triggers = {
    {
        config_id = 23380100601,
        name = "GADGET_CREATE_6001",
        event = EventType.EVENT_GADGET_CREATE,
        source = "",
        condition = "condition_EVENT_GADGET_CREATE_233801006",
        action = "action_EVENT_GADGET_CREATE_233801006"
    },
    {
        config_id = 23380100602,
        name = "SELECT_OPTION_6001",
        event = EventType.EVENT_SELECT_OPTION,
        source = "",
        condition = "condition_EVENT_SELECT_OPTION_233801006",
        action = "action_EVENT_SELECT_OPTION_233801006"
    }
}





suites = {
    {
        monsters = { },
        gadgets = {  },
        regions = { },
        triggers = { "GADGET_CREATE_6001", "SELECT_OPTION_6001" },
        rand_weight = 100
    }
}

-- Trigger when gadget 6001 is created
function condition_EVENT_GADGET_CREATE_233801006(context, evt)
    return evt.param1 == 6001
end
function action_EVENT_GADGET_CREATE_233801006(context, evt)
    -- Set the selectable option 175 on this gadget
    if 0 ~= ScriptLib.SetWorktopOptionsByGroupId(context, 233801006, 6001, {175}) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_worktop_options_failed")
        return -1
    end
    return 0
end

-- Trigger when option 175 is selected on gadget 6001
function condition_EVENT_SELECT_OPTION_233801006(context, evt)
    return evt.param1 == 6001 and evt.param2 == 175
end
function action_EVENT_SELECT_OPTION_233801006(context, evt)
    -- Allow skills usage
    if 0 ~= ScriptLib.SetIsAllowUseSkill(context, 1) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_allow_use_skill")
        return -1
    end

    -- Spawn the **first monster (7039)** of group 233801007
    local monster_list = {8044, 8045, 8046}
    if 0 ~= ScriptLib.AutoMonsterTide(context, 1, 233800008, monster_list, 3, 3, 3) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : auto_monster_tide_7039_failed")
        return -1
    end

    -- Remove the gadget option and stop the gadget
    if 0 ~= ScriptLib.DelWorktopOptionByGroupId(context, 233801006, 6001, 175) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : del_worktop_option_failed")
        return -1
    end
    if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233801006, 6001, GadgetState.GearStop) then
        ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_failed")
        return -1
    end

    return 0
end
