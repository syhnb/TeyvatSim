-- Auto-generated spawn data
local base_info = {
    group_id = 240799001
}


gadgets = {
    { config_id = 1001, gadget_id = 70360367, pos = { x = 500.457001, y = 50.028999, z = 499.710999 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, state = 0 }
}

triggers = {
    { config_id = 11001, name = "GADGET_CREATE_1002", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_1002", action = "action_EVENT_GADGET_CREATE_1002" },
    { config_id = 11002, name = "SELECT_OPTION_1003", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_1003", action = "action_EVENT_SELECT_OPTION_1003", trigger_count = 0 }
}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

suites = {
    {
        monsters = {  },
        gadgets = { 1001 },
        regions = { },
        triggers = { "GADGET_CREATE_1002", "SELECT_OPTION_1003" },
        rand_weight = 100
    }
}

function condition_EVENT_GADGET_CREATE_1002(context, evt)
    return evt.param1 == 1001
end

function action_EVENT_GADGET_CREATE_1002(context, evt)
    return ScriptLib.SetWorktopOptionsByGroupId(context, 240799001, 1001, {175})
end

-- Trigger: Option selected
function condition_EVENT_SELECT_OPTION_1003(context, evt)
    return evt.param1 == 1001 and evt.param2 == 175
end

function action_EVENT_SELECT_OPTION_1003(context, evt)
    ScriptLib.AutoMonsterTide(context, 1, 240799002, { 2005 }, 1, 1, 1)
    ScriptLib.DelWorktopOptionByGroupId(context, 240799001, 1001, 175)
    return ScriptLib.SetGroupGadgetStateByConfigId(context, 240799001, 1001, GadgetState.GearStop)
end

