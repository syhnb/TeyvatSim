-- 根据用户 2026-10-31 抓包重新编写的最小 Boss 出生配置。
-- 非原始脚本导出，未验证真实服务端运行。
-- 这里只恢复观察到的 Boss 位置和配置，不包含完整战斗、复活或领奖逻辑。
-- suite=1 是本重建文件的初始化选择，抓包没有证明原脚本的 suite 编号。

local base_info = {
    group_id = 133706025
}

monsters = {
    {
        config_id = 25001,
        monster_id = 25135202,
        pos = { x = 7791.204, y = 200.001, z = 6195.958 },
        rot = { x = 0.000, y = 220.000, z = 0.000 },
        -- 62 是这次出现消息中的等级，作为复现场景的固定测试值；
        -- 原始配置等级及服务端世界等级缩放规则没有恢复。
        level = 62,
        -- 两项均来自本次出现快照，是否需要服务端额外配置仍需联调。
        affix = { 55316 },
        pose_id = 1001
    }
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
points = {}
variables = {}

init_config = {
    suite = 1,
    end_suite = 0,
    rand_suite = false
}

suites = {
    {
        monsters = { 25001 },
        gadgets = {},
        regions = {},
        triggers = {},
        rand_weight = 100
    }
}

-- 观察到同 group 的另一实体：
-- config_id=25010, gadget_id=73182021,
-- pos={x=7800.884,y=200.000,z=6192.146}。
-- 它的初始 suite、用途及创建条件尚未确认，因此本文件不自动创建。
-- 抓包没有提供 drop_id、boss_chest、领奖消耗、刷新周期或死亡触发器。
-- AI/技能仍依赖目标服务端的怪物、能力与行为配置，不能由本文件单独补齐。
