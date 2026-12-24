-- 真端天气区域（scene4）自动生成 - TeyvatSim 天气区域全覆盖
local base_info = {
	group_id = 144099901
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
	{ config_id = 1000, shape = 2, pos = { x = 2.76, y = 0.0, z = 8.66 }, size = { x = 2022.20, y = 3000.0, z = 2047.57 }, area_id = 2144 },
	{ config_id = 1001, shape = 2, pos = { x = 1.71, y = 0.0, z = 21.89 }, size = { x = 2008.47, y = 3000.0, z = 2026.18 }, area_id = 2145 },
	{ config_id = 1002, shape = 2, pos = { x = -344.06, y = 0.0, z = -641.99 }, size = { x = 126.10, y = 3000.0, z = 137.70 }, area_id = 2146 },
	{ config_id = 1003, shape = 2, pos = { x = 505.82, y = 0.0, z = -476.83 }, size = { x = 267.27, y = 3000.0, z = 177.48 }, area_id = 2147 },
	{ config_id = 1004, shape = 2, pos = { x = 718.00, y = 0.0, z = 263.21 }, size = { x = 372.75, y = 3000.0, z = 349.21 }, area_id = 2148 },
	{ config_id = 1005, shape = 2, pos = { x = 243.93, y = 0.0, z = 246.51 }, size = { x = 231.10, y = 3000.0, z = 258.05 }, area_id = 2149 },
	{ config_id = 1006, shape = 2, pos = { x = -692.16, y = 0.0, z = 5.87 }, size = { x = 188.65, y = 3000.0, z = 128.08 }, area_id = 2150 },
	{ config_id = 1007, shape = 2, pos = { x = -470.65, y = 0.0, z = -681.08 }, size = { x = 970.02, y = 3000.0, z = 644.60 }, area_id = 2153 },
	{ config_id = 1008, shape = 2, pos = { x = 726.02, y = 0.0, z = -513.62 }, size = { x = 1964.54, y = 3000.0, z = 967.36 }, area_id = 2154 },
	{ config_id = 1009, shape = 2, pos = { x = 463.19, y = 0.0, z = 156.35 }, size = { x = 1063.69, y = 3000.0, z = 991.34 }, area_id = 2156 },
	{ config_id = 1010, shape = 2, pos = { x = -396.20, y = 0.0, z = 184.86 }, size = { x = 1097.73, y = 3000.0, z = 1473.68 }, area_id = 2157 },
	{ config_id = 1011, shape = 2, pos = { x = 277.79, y = 0.0, z = -132.30 }, size = { x = 3410.90, y = 3000.0, z = 3173.62 }, area_id = 2158 },
	{ config_id = 1012, shape = 2, pos = { x = 1248.33, y = 0.0, z = -589.66 }, size = { x = 435.37, y = 3000.0, z = 621.08 }, area_id = 2159 },
	{ config_id = 1013, shape = 2, pos = { x = 1210.32, y = 0.0, z = -783.18 }, size = { x = 379.16, y = 3000.0, z = 448.99 }, area_id = 2160 },
	{ config_id = 1014, shape = 2, pos = { x = 1229.43, y = 0.0, z = -601.41 }, size = { x = 431.96, y = 3000.0, z = 782.29 }, area_id = 2161 },
	{ config_id = 1015, shape = 2, pos = { x = 7.52, y = 0.0, z = 27.55 }, size = { x = 1976.24, y = 3000.0, z = 2044.07 }, area_id = 2162 },
	{ config_id = 1016, shape = 2, pos = { x = 1640.32, y = 0.0, z = -580.49 }, size = { x = 731.07, y = 3000.0, z = 878.04 }, area_id = 2163 },
	{ config_id = 1017, shape = 2, pos = { x = 146.78, y = 0.0, z = -175.57 }, size = { x = 196.58, y = 3000.0, z = 189.21 }, area_id = 2164 },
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
		regions = { 1000, 1001, 1002, 1003, 1004, 1005, 1006, 1007, 1008, 1009, 1010, 1011, 1012, 1013, 1014, 1015, 1016, 1017 },
		triggers = { "ENTER_1000", "LEAVE_1000", "ENTER_1001", "LEAVE_1001", "ENTER_1002", "LEAVE_1002", "ENTER_1003", "LEAVE_1003", "ENTER_1004", "LEAVE_1004", "ENTER_1005", "LEAVE_1005", "ENTER_1006", "LEAVE_1006", "ENTER_1007", "LEAVE_1007", "ENTER_1008", "LEAVE_1008", "ENTER_1009", "LEAVE_1009", "ENTER_1010", "LEAVE_1010", "ENTER_1011", "LEAVE_1011", "ENTER_1012", "LEAVE_1012", "ENTER_1013", "LEAVE_1013", "ENTER_1014", "LEAVE_1014", "ENTER_1015", "LEAVE_1015", "ENTER_1016", "LEAVE_1016", "ENTER_1017", "LEAVE_1017" },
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

-- 触发操作
function action_ENTER_ALL(context, evt)
	return 0
end

function action_LEAVE_ALL(context, evt)
	return 0
end
