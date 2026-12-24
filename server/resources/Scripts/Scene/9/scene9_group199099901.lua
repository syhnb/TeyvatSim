-- 真端天气区域（scene9）自动生成 - TeyvatSim 天气区域全覆盖
local base_info = {
	group_id = 199099901
}

-- 怪物
monsters = {
}

-- NPC
npcs = {
}

-- 装置
gadgets = {
}

-- 区域
regions = {
	{ config_id = 1000, shape = 2, pos = { x = 71.24, y = 0.0, z = 512.61 }, size = { x = 4391.68, y = 3000.0, z = 4474.71 }, area_id = 9001 },
	{ config_id = 1001, shape = 2, pos = { x = -384.97, y = 0.0, z = -728.00 }, size = { x = 595.25, y = 3000.0, z = 650.49 }, area_id = 9002 },
	{ config_id = 1002, shape = 2, pos = { x = 521.10, y = 0.0, z = -584.85 }, size = { x = 717.03, y = 3000.0, z = 776.51 }, area_id = 9003 },
	{ config_id = 1003, shape = 2, pos = { x = 234.42, y = 0.0, z = 303.02 }, size = { x = 573.21, y = 3000.0, z = 565.17 }, area_id = 9004 },
	{ config_id = 1004, shape = 2, pos = { x = -663.88, y = 0.0, z = 298.20 }, size = { x = 689.38, y = 3000.0, z = 1451.93 }, area_id = 9005 },
	{ config_id = 1005, shape = 2, pos = { x = -663.88, y = 0.0, z = 298.20 }, size = { x = 689.38, y = 3000.0, z = 1451.93 }, area_id = 9006 },
	{ config_id = 1006, shape = 2, pos = { x = -663.88, y = 0.0, z = 298.20 }, size = { x = 689.38, y = 3000.0, z = 1451.93 }, area_id = 9007 },
	{ config_id = 1007, shape = 2, pos = { x = -211.86, y = 0.0, z = -306.89 }, size = { x = 858.42, y = 3000.0, z = 717.42 }, area_id = 9010 },
	{ config_id = 1008, shape = 2, pos = { x = 303.63, y = 0.0, z = -304.05 }, size = { x = 813.12, y = 3000.0, z = 861.06 }, area_id = 9011 },
	{ config_id = 1009, shape = 2, pos = { x = 1297.62, y = 0.0, z = -617.93 }, size = { x = 632.60, y = 3000.0, z = 789.70 }, area_id = 9012 },
	{ config_id = 1010, shape = 2, pos = { x = 724.03, y = 0.0, z = 263.64 }, size = { x = 482.41, y = 3000.0, z = 435.02 }, area_id = 9008 },
	{ config_id = 1011, shape = 2, pos = { x = 724.03, y = 0.0, z = 263.64 }, size = { x = 482.41, y = 3000.0, z = 435.02 }, area_id = 9009 },
	{ config_id = 1012, shape = 2, pos = { x = -203.21, y = 0.0, z = -472.72 }, size = { x = 560.23, y = 3000.0, z = 522.21 }, area_id = 9013 },
	{ config_id = 1013, shape = 2, pos = { x = -696.53, y = 0.0, z = -261.83 }, size = { x = 410.01, y = 3000.0, z = 516.02 }, area_id = 9014 },
	{ config_id = 1014, shape = 2, pos = { x = 234.42, y = 0.0, z = 303.02 }, size = { x = 573.21, y = 3000.0, z = 565.17 }, area_id = 9015 },
	{ config_id = 1015, shape = 2, pos = { x = 71.24, y = 0.0, z = 512.61 }, size = { x = 4391.68, y = 3000.0, z = 4474.71 }, area_id = 9016 },
	{ config_id = 1016, shape = 2, pos = { x = -213.44, y = 0.0, z = 451.52 }, size = { x = 402.11, y = 3000.0, z = 264.48 }, area_id = 9017 },
	{ config_id = 1017, shape = 2, pos = { x = 521.10, y = 0.0, z = -584.85 }, size = { x = 717.03, y = 3000.0, z = 776.51 }, area_id = 9018 },
	{ config_id = 1018, shape = 2, pos = { x = 71.24, y = 0.0, z = 512.61 }, size = { x = 4391.68, y = 3000.0, z = 4474.71 }, area_id = 9019 },
	{ config_id = 1019, shape = 2, pos = { x = 503.54, y = 0.0, z = -546.53 }, size = { x = 521.39, y = 3000.0, z = 511.01 }, area_id = 9020 },
}

-- 触发器
triggers = {
	{ config_id = 50000, name = "ENTER_1000", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1000", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50001, name = "LEAVE_1000", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1000", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50001, name = "ENTER_1001", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1001", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50002, name = "LEAVE_1001", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1001", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50002, name = "ENTER_1002", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1002", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50003, name = "LEAVE_1002", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1002", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50003, name = "ENTER_1003", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1003", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50004, name = "LEAVE_1003", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1003", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50004, name = "ENTER_1004", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1004", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50005, name = "LEAVE_1004", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1004", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50005, name = "ENTER_1005", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1005", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50006, name = "LEAVE_1005", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1005", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50006, name = "ENTER_1006", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1006", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50007, name = "LEAVE_1006", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1006", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50007, name = "ENTER_1007", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1007", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50008, name = "LEAVE_1007", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1007", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50008, name = "ENTER_1008", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1008", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50009, name = "LEAVE_1008", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1008", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50009, name = "ENTER_1009", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1009", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50010, name = "LEAVE_1009", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1009", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50010, name = "ENTER_1010", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1010", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50011, name = "LEAVE_1010", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1010", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50011, name = "ENTER_1011", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1011", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50012, name = "LEAVE_1011", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1011", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50012, name = "ENTER_1012", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1012", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50013, name = "LEAVE_1012", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1012", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50013, name = "ENTER_1013", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1013", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50014, name = "LEAVE_1013", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1013", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50014, name = "ENTER_1014", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1014", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50015, name = "LEAVE_1014", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1014", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50015, name = "ENTER_1015", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1015", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50016, name = "LEAVE_1015", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1015", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50016, name = "ENTER_1016", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1016", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50017, name = "LEAVE_1016", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1016", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50017, name = "ENTER_1017", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1017", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50018, name = "LEAVE_1017", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1017", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50018, name = "ENTER_1018", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1018", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50019, name = "LEAVE_1018", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1018", action = "action_LEAVE_ALL", trigger_count = 0 },
	{ config_id = 50019, name = "ENTER_1019", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_ENTER_1019", action = "action_ENTER_ALL", trigger_count = 0 },
	{ config_id = 50020, name = "LEAVE_1019", event = EventType.EVENT_LEAVE_REGION, source = "", condition = "condition_LEAVE_1019", action = "action_LEAVE_ALL", trigger_count = 0 },
}

-- 变量
variables = {
}

--================================================================
-- 
-- 初始化配置
-- 
--================================================================

-- 初始化时创建
init_config = {
	suite = 1,
	end_suite = 0,
	rand_suite = false
}

--================================================================
-- 
-- 小组配置
-- 
--================================================================

suites = {
	{
		monsters = { },
		gadgets = { },
		regions = { 1000, 1001, 1002, 1003, 1004, 1005, 1006, 1007, 1008, 1009, 1010, 1011, 1012, 1013, 1014, 1015, 1016, 1017, 1018, 1019 },
		triggers = { "ENTER_1000", "LEAVE_1000", "ENTER_1001", "LEAVE_1001", "ENTER_1002", "LEAVE_1002", "ENTER_1003", "LEAVE_1003", "ENTER_1004", "LEAVE_1004", "ENTER_1005", "LEAVE_1005", "ENTER_1006", "LEAVE_1006", "ENTER_1007", "LEAVE_1007", "ENTER_1008", "LEAVE_1008", "ENTER_1009", "LEAVE_1009", "ENTER_1010", "LEAVE_1010", "ENTER_1011", "LEAVE_1011", "ENTER_1012", "LEAVE_1012", "ENTER_1013", "LEAVE_1013", "ENTER_1014", "LEAVE_1014", "ENTER_1015", "LEAVE_1015", "ENTER_1016", "LEAVE_1016", "ENTER_1017", "LEAVE_1017", "ENTER_1018", "LEAVE_1018", "ENTER_1019", "LEAVE_1019" },
		rand_weight = 100
	}
}

--================================================================
-- 
-- 触发器
-- 
--================================================================

-- 触发条件
function condition_ENTER_1000(context, evt)
	if evt.param1 ~= 1000 then return false end
	return true
end

function condition_LEAVE_1000(context, evt)
	if evt.param1 ~= 1000 then return false end
	return true
end

function condition_ENTER_1001(context, evt)
	if evt.param1 ~= 1001 then return false end
	return true
end

function condition_LEAVE_1001(context, evt)
	if evt.param1 ~= 1001 then return false end
	return true
end

function condition_ENTER_1002(context, evt)
	if evt.param1 ~= 1002 then return false end
	return true
end

function condition_LEAVE_1002(context, evt)
	if evt.param1 ~= 1002 then return false end
	return true
end

function condition_ENTER_1003(context, evt)
	if evt.param1 ~= 1003 then return false end
	return true
end

function condition_LEAVE_1003(context, evt)
	if evt.param1 ~= 1003 then return false end
	return true
end

function condition_ENTER_1004(context, evt)
	if evt.param1 ~= 1004 then return false end
	return true
end

function condition_LEAVE_1004(context, evt)
	if evt.param1 ~= 1004 then return false end
	return true
end

function condition_ENTER_1005(context, evt)
	if evt.param1 ~= 1005 then return false end
	return true
end

function condition_LEAVE_1005(context, evt)
	if evt.param1 ~= 1005 then return false end
	return true
end

function condition_ENTER_1006(context, evt)
	if evt.param1 ~= 1006 then return false end
	return true
end

function condition_LEAVE_1006(context, evt)
	if evt.param1 ~= 1006 then return false end
	return true
end

function condition_ENTER_1007(context, evt)
	if evt.param1 ~= 1007 then return false end
	return true
end

function condition_LEAVE_1007(context, evt)
	if evt.param1 ~= 1007 then return false end
	return true
end

function condition_ENTER_1008(context, evt)
	if evt.param1 ~= 1008 then return false end
	return true
end

function condition_LEAVE_1008(context, evt)
	if evt.param1 ~= 1008 then return false end
	return true
end

function condition_ENTER_1009(context, evt)
	if evt.param1 ~= 1009 then return false end
	return true
end

function condition_LEAVE_1009(context, evt)
	if evt.param1 ~= 1009 then return false end
	return true
end

function condition_ENTER_1010(context, evt)
	if evt.param1 ~= 1010 then return false end
	return true
end

function condition_LEAVE_1010(context, evt)
	if evt.param1 ~= 1010 then return false end
	return true
end

function condition_ENTER_1011(context, evt)
	if evt.param1 ~= 1011 then return false end
	return true
end

function condition_LEAVE_1011(context, evt)
	if evt.param1 ~= 1011 then return false end
	return true
end

function condition_ENTER_1012(context, evt)
	if evt.param1 ~= 1012 then return false end
	return true
end

function condition_LEAVE_1012(context, evt)
	if evt.param1 ~= 1012 then return false end
	return true
end

function condition_ENTER_1013(context, evt)
	if evt.param1 ~= 1013 then return false end
	return true
end

function condition_LEAVE_1013(context, evt)
	if evt.param1 ~= 1013 then return false end
	return true
end

function condition_ENTER_1014(context, evt)
	if evt.param1 ~= 1014 then return false end
	return true
end

function condition_LEAVE_1014(context, evt)
	if evt.param1 ~= 1014 then return false end
	return true
end

function condition_ENTER_1015(context, evt)
	if evt.param1 ~= 1015 then return false end
	return true
end

function condition_LEAVE_1015(context, evt)
	if evt.param1 ~= 1015 then return false end
	return true
end

function condition_ENTER_1016(context, evt)
	if evt.param1 ~= 1016 then return false end
	return true
end

function condition_LEAVE_1016(context, evt)
	if evt.param1 ~= 1016 then return false end
	return true
end

function condition_ENTER_1017(context, evt)
	if evt.param1 ~= 1017 then return false end
	return true
end

function condition_LEAVE_1017(context, evt)
	if evt.param1 ~= 1017 then return false end
	return true
end

function condition_ENTER_1018(context, evt)
	if evt.param1 ~= 1018 then return false end
	return true
end

function condition_LEAVE_1018(context, evt)
	if evt.param1 ~= 1018 then return false end
	return true
end

function condition_ENTER_1019(context, evt)
	if evt.param1 ~= 1019 then return false end
	return true
end

function condition_LEAVE_1019(context, evt)
	if evt.param1 ~= 1019 then return false end
	return true
end

-- 触发操作
function action_ENTER_ALL(context, evt)
	return 0
end

function action_LEAVE_ALL(context, evt)
	return 0
end
