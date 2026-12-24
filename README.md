# TeyvatSim（提瓦特模拟）

> **独立开源项目 · 仅用于技术学习与模拟展示 · 与原神 7.3 官方服务端无关 · 技术实现修改自 AstaPS 和 Grasscutter · 请遵守双方仓库的开源协议**

TeyvatSim（提瓦特模拟）是一个面向原神 7.3.0 的学习型服务端模拟项目。本项目对服务端内的上游/作者声明、控制台提示、游戏内公告、欢迎邮件、右下角水印及默认配置进行了统一清理与替换，统一使用 **TeyvatSim** 标识。

## 声明

- 本项目是独立开源项目，**与原神 7.3 官方服务端无关**。
- 本项目**仅用于技术学习、研究与模拟展示**，请勿用于任何商业用途或非法用途。
- 本项目的技术实现**修改自 AstaPS 和 Grasscutter**。
- **请遵守 AstaPS 和 Grasscutter 双方仓库的开源协议。**
- 游戏内容、名称及相关素材版权归其各自权利人所有。

## 当前状态

| 项目 | 说明 |
|---|---|
| 项目名称 | TeyvatSim（提瓦特模拟） |
| 游戏版本 | 7.3.0 |
| 服务端核心 | `server/TeyvatSim.jar`（构建标识 `teyvatsim`，构建时间 `2026-12-24T05:26:41Z`） |
| 默认游戏端口 | `127.0.0.1:22102`（UDP） |
| 默认 HTTP / 调度 | `http://127.0.0.1:8088` |
| 状态接口 | `http://127.0.0.1:8088/api/status` |
| 内置插件 | OpenChat `0.3.0`、OpenCommand `1.7.0` |

## 快速开始

1. 准备完整的 `TeyvatSim.jar` 与 `runtime/` 目录（因体积超过 GitHub 单文件/仓库建议限制，未直接提交到仓库，请通过 Releases 或本地部署获取）；`server/resources/` 已随仓库提交。
2. 双击 **`启动.bat`**：自动启动内置 MongoDB 与 TeyvatSim 服务端。
3. 等待日志出现「加载完成！输入 "help" 查看命令列表」。
4. 控制台输入 `help` 查看命令，输入 `stop` 优雅停服。

更完整的端口、换机、备份与配置说明见 **[使用说明.md](使用说明.md)**。

## 目录结构

```
7.3服务器/
├── 启动.bat                 ← 一键启动
├── 数据管理.bat             ← 玩家数据备份 / 恢复
├── 使用说明.md              ← 部署与使用说明
├── 清理报告.md              ← 声明清理清单、验证结果与发布注意事项
├── README.md
├── .gitignore
└── server/
    ├── TeyvatSim.jar        ← 服务端核心（Releases 分发，不入库）
    ├── config.json          ← 首次运行自动生成（本地配置不入库）
    ├── lang/                ← 服务端文本
    ├── plugins/             ← OpenChat / OpenCommand 插件
    ├── rewards/             ← 掉落表
    ├── GM Handbook/         ← GM 指令手册
    ├── resources/           ← 运行时资源（随仓库提交，TextMapTH.json 使用 Git LFS）
    ├── data/                ← 公告与运行数据（hk4e 大文件不入库）
    └── Cultivation/         ← 本地客户端工具（不入库）
```

## 声明清理与验证

已完成并记录在 **[清理报告.md](清理报告.md)** 中，包括：

- `TeyvatSim.jar` 内全部可见上游声明、控制台提示、构建信息、欢迎语、充值状态文件头、右下角 LuaShell 水印与语言包的替换；
- `config.json`、`config.json.portable`、游戏公告、欢迎邮件、GM 手册、插件 JAR 与配置、`resources` 文档/脚本注释的统一替换；
- 删除自定义「赞助服务器」公告及其二维码配图；
- 启动验证：服务端正常启动，7.3.0 版本与 `teyvatsim` 构建标识正确，OpenChat / OpenCommand 均加载启用，`/api/status` 返回 `HTTP 200 / retcode 0`。

## 关于仓库

仓库已包含 `server/resources/` 运行时资源（约 2.77 GB、86,762 个文件）；其中 `server/resources/TextMap/TextMapTH.json` 超过 GitHub 100 MB 单文件限制，使用 Git LFS 存储，克隆后请执行 `git lfs pull`。

为了控制仓库体积并避免泄露本地密钥，以下内容已通过 `.gitignore` 排除，不随源码提交：

- `runtime/`（Java / MongoDB 运行时、MongoDB 数据）
- `server/TeyvatSim.jar`（约 147 MB，超过 GitHub 普通文件限制）
- `server/cache/`、`server/logs/`、`server/data/hk4e/`
- `server/config.json`、`server/config.json.portable`、`server/keys/`
- 插件本地配置与数据（`plugins/*/config.json`、`plugins/*/data.json`）
- `GcTools*.exe`、`server/Cultivation/`、`server/patch/`、`server/dev/`

> 首次启动时服务端会自动生成带 TeyvatSim 默认欢迎语的配置；公开部署前请更换 `wsToken`、`consoleToken`、`dispatchKey`、`encryptionKey` 等默认密钥。

## 开源协议与致谢

- 本项目修改自 **AstaPS** 和 **Grasscutter**；请遵守双方仓库的开源协议。
- 页面模板保留其原始模板署名（见 `defaults/data/documentation` 等页面内的 `Template by BecodReyes`）。
- 第三方依赖及资源包各自的许可证声明按其原始许可证保留（详见 `清理报告.md` 的「保留项与合规提示」）。
