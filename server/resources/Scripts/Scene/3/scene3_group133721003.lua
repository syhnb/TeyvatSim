-- 仅复现抓包确认的出生点，未恢复原始任务和刷新逻辑。
-- 套件1为导出配置；出生位置和朝向取自born_pos/born_rot。
local base_info = { group_id = 133721003 }

monsters = {
    { config_id = 3005, monster_id = 23070230, pos = { x = 9634.861328, y = -323.765991, z = 4314.441895 }, rot = { x = 0.000000, y = 342.437012, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3006, monster_id = 23070220, pos = { x = 9632.524414, y = -323.687988, z = 4310.390137 }, rot = { x = 0.000000, y = 354.057007, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3007, monster_id = 23070240, pos = { x = 9635.088867, y = -323.681000, z = 4311.103027 }, rot = { x = 0.000000, y = 339.763000, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3017, monster_id = 23070230, pos = { x = 9624.524414, y = -324.381012, z = 4299.162109 }, rot = { x = 0.000000, y = 36.560001, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3018, monster_id = 23070231, pos = { x = 9623.129883, y = -324.364014, z = 4300.064941 }, rot = { x = 0.000000, y = 40.991001, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3019, monster_id = 23070201, pos = { x = 9623.924805, y = -324.404999, z = 4298.102051 }, rot = { x = 0.000000, y = 52.080002, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3020, monster_id = 23070240, pos = { x = 9622.299805, y = -324.407990, z = 4298.646973 }, rot = { x = 0.000000, y = 30.350000, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3024, monster_id = 23072105, pos = { x = 9624.059570, y = -324.384003, z = 4299.381836 }, rot = { x = 0.000000, y = 40.918999, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741201 },
    { config_id = 3027, monster_id = 23070230, pos = { x = 9624.927734, y = -324.296997, z = 4300.517090 }, rot = { x = 0.000000, y = 43.063999, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3028, monster_id = 23070231, pos = { x = 9623.993164, y = -324.365997, z = 4300.555176 }, rot = { x = 0.000000, y = 65.240997, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3038, monster_id = 23072105, pos = { x = 9648.986328, y = -323.457001, z = 4282.076172 }, rot = { x = 0.000000, y = 129.813995, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741201 },
    { config_id = 3039, monster_id = 23070231, pos = { x = 9649.712891, y = -323.457001, z = 4284.333984 }, rot = { x = 0.000000, y = 351.808990, z = 0.000000 }, level = 20, pose_id = 9001, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3040, monster_id = 23070231, pos = { x = 9651.159180, y = -323.457001, z = 4282.038086 }, rot = { x = 0.000000, y = 254.554993, z = 0.000000 }, level = 20, pose_id = 1002, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3041, monster_id = 23070245, pos = { x = 9655.107422, y = -323.457001, z = 4283.263184 }, rot = { x = 0.000000, y = 264.270996, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3044, monster_id = 23070250, pos = { x = 9628.620117, y = -323.432007, z = 4279.948242 }, rot = { x = 0.000000, y = 209.264008, z = 0.000000 }, level = 20, pose_id = 1, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3045, monster_id = 23070255, pos = { x = 9634.871094, y = -323.427002, z = 4281.082031 }, rot = { x = 0.000000, y = 167.899994, z = 0.000000 }, level = 20, pose_id = 1, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3046, monster_id = 23070250, pos = { x = 9639.137695, y = -323.373993, z = 4278.686035 }, rot = { x = 0.000000, y = 324.053009, z = 0.000000 }, level = 20, pose_id = 1, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3072, monster_id = 23072105, pos = { x = 9619.829102, y = -324.437988, z = 4288.090820 }, rot = { x = 0.000000, y = 350.365997, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741201 },
    { config_id = 3073, monster_id = 23072105, pos = { x = 9615.715820, y = -324.437988, z = 4287.969238 }, rot = { x = 0.000000, y = 359.561005, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741201 },
    { config_id = 3088, monster_id = 23070240, pos = { x = 9623.732422, y = -324.437988, z = 4298.399902 }, rot = { x = 0.000000, y = 47.112000, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3089, monster_id = 23070240, pos = { x = 9622.653320, y = -324.437988, z = 4299.500977 }, rot = { x = 0.000000, y = 52.110001, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3091, monster_id = 23070231, pos = { x = 9621.334961, y = -324.437988, z = 4284.996094 }, rot = { x = 0.000000, y = 14.358000, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3092, monster_id = 23070231, pos = { x = 9615.441406, y = -324.437988, z = 4283.957031 }, rot = { x = 0.000000, y = 341.671997, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741101 },
    { config_id = 3111, monster_id = 23072105, pos = { x = 9627.859375, y = -324.404999, z = 4326.918945 }, rot = { x = 0.000000, y = 336.638000, z = 0.000000 }, level = 20, title_id = 7411, special_name_id = 2741201 },
}

npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}

init_config = { suite = 1, end_suite = 0, rand_suite = false }

suites = {
    {
        monsters = { 3005, 3006, 3007, 3017, 3018, 3019, 3020, 3024, 3027, 3028, 3038, 3039, 3040, 3041, 3044, 3045, 3046, 3072, 3073, 3088, 3089, 3091, 3092, 3111 },
        gadgets = {}, regions = {}, triggers = {}, npcs = {}, rand_weight = 100
    }
}
