# MoonMoon

[English](README.md)

> **领域产品 · 数字仿真 Alpha 阶段。** 证据声明、MoonRobo 边界与发布门禁详见 [产品契约](docs/PRODUCT_CONTRACT.md)。

MoonMoon 是基于 MoonBit 原生开发的月球地形与任务建模工具。它可将月球地形观测资料整理为可检视的世界模型，支撑路径评估与确定性机器人任务仿真。

## 职责与产品边界

本仓库覆盖月球数据接入、溯源记录、地形建模、障碍路径计算、任务仿真以及数字可视化。物理机器人控制、设备安全保障、通用智能体调度及物理放行权均归属外部系统。

每一份派生模型都会记录数据来源、坐标系、单位、覆盖范围，同时附带摘要与已知不确定度。渲染出的画面仅用于模型展示，不能当作地形真值。仿真结论可以辅助 MoonRobo 决策，无权批准任何物理动作，输出中的 `physical_readiness` 始终保持为 `false`。

跨产品编排统一经由 MoonFlow 衔接，仓库之间不建立源码级依赖。评审完成的档案交由 MoonBook 留存。整个项目坚持 MoonBit 优先：源数据存放在 `data/`，领域逻辑写在 `src/`，根包只充当入口门面。生成的 Markdown、JSON、HTML、截图及构建产物均不纳入源码版本控制。

## 核心能力

### 地形导入、可视化与修订

[导入栅格地貌晕渲](docs/TERRAIN_RELIEF.md)能输出绑定源数据的 SVG 地形图，支持调整网格相对光照方向与高程夸大比例，并导出可重放 JSON 搭配逐面 CSV 以便对比光照或地形修订。未知邻域保留斜线填充。这类晕渲只用于目视判读，并非真实月球光照。

[独立 PDS3 高程接入](docs/PDS3_IMPORT.md)负责解码本地有符号 16 位 IMG 裁切文件，同时显式声明网格参数、基准面与不确定度。用户可以检视原始编码及缩放高程，保留未知像元，并继续交由后续地形工具编辑导出。目前暂不做投影变换、半径换算或数据集定级。

[地形粗化概览](docs/TERRAIN_COARSENING.md)可将对齐分块聚合为轻量化低分辨率网格，输出对照图，同时给出逐块实测极值与覆盖率。细网格只要存在缺测，整块均值便会留空。降采样容易掩盖小尺度障碍，不能拿来指导导航。

[等高线探索](docs/TERRAIN_CONTOURS.md)按选定高程导出绑定源数据的 SVG 图件、线段 CSV 及保源 JSON，便于在保留缺测空洞的前提下观察撞击坑或鞍部形态。

驾驶舱支持[本地地形栅格导入](docs/LOCAL_TERRAIN_IMPORT.md)：读取 Esri ASCII 裁切文件后，可直接查看像元中心坐标与 NODATA 覆盖情况，导出稀疏地形 CSV 及可重开数据包。遇到网格对齐的点观测数据时，[XYZ CSV 地形接入](docs/LOCAL_XYZ_TERRAIN_IMPORT.md)可通过 `terrain_import xyz` 直接读取，免去手动转成 ASCII 的麻烦。

基于导入的米制网格，[本地米制地形分析](docs/LOCAL_TERRAIN_ANALYSIS.md)支持可编辑行列剖面、局部 3×3 最小二乘坡度估算以及 RMS 粗糙度统计，显式标出缺失覆盖并输出绑定源数据的报表。[OBJ 网格导出](docs/TERRAIN_OBJ_EXPORT.md)则生成米制、Z 轴向上的参考网格供三维软件读取，保留 NODATA 孔洞、顶点面片映射以及可重放 JSON 附属文件。

需要局部修正数据时，[地形修订工作流](docs/LOCAL_TERRAIN_REVISIONS.md)可导出可编辑像元表，将声明高程或未知掩码应用为新的可重开数据源，同时保留原始输入与修改原因。若需聚焦局部区域，使用 `terrain_import crop` 可截取精确行列窗口，生成[绑定源数据的研究裁片](docs/TERRAIN_STUDY_CLIPS.md)，并在裁切回执里留存父源映射。

### 路径规划、评估与对比

[目的地可达性探索](docs/TERRAIN_DESTINATION_EXPLORATION.md)会在给定的单程通行代价预算下，绘制全部已知像元的可达分布。选中某个候选点后，可将其精确路径带入走廊与能耗评估，再修改地形或假设重新对比。

[候选路径规划](docs/LOCAL_TERRAIN_ROUTING.md)可在两个已知米制 DEM 像元间求解最小代价路径，支持调节相邻坡度上限与爬坡偏好，输出路径图、有序行列坐标、高程坡度 CSV 及溯源报告。需要途经多个停靠点或往返时，可传入 `row,col` CSV 运行[有序航点规划](docs/ORDERED_TERRAIN_WAYPOINTS.md)，或者用 `terrain_import waypoints-xy` 按[米制坐标航点](docs/COORDINATE_TERRAIN_WAYPOINTS.md)连线。

检验既有轨迹时，[精确路径评估](docs/EXACT_TERRAIN_PATH_ASSESSMENT.md)（`assess-path`）严格按照提交顺序逐段核查，既不自动优化也不填补缺口，如实报告超坡与未知路段。借助 `terrain_import assess-corridor`，还能按可调带宽[筛查路径周边走廊](docs/IMPORTED_TERRAIN_CORRIDORS.md)的局部坡度、粗糙度及缺测像元。

站间通视方面，[通视分析](docs/IMPORTED_TERRAIN_VISIBILITY.md)（`terrain_import visibility`）沿两个像元中心之间的抬高直线计算净空并导出剖面，清晰区分已知遮挡、擦边与缺测。

跨版本核对时，[路径对比](docs/TERRAIN_PATH_COMPARISON.md)（`terrain_import compare-path`）在两个兼容地形源上对齐同一条路径，列出高程差与坡度状态跃迁。[全域地形修订检视](docs/WHOLE_AREA_TERRAIN_CHANGE.md)（`terrain_import compare-area`）则对比整块对齐网格的高程变化、覆盖增减及观测体积差，覆盖不全时差值与总计均留空。

### 冻结任务编排与机器人任务仿真

研究界面支持[冻结任务编排](docs/MISSION_AUTHORING.md)：操作员可复制并修改任务输入，导出方案后交由原生仿真器运行，再将兼容对比结果导回界面。原生命令行执行是当前必需环节，浏览器端不跑仿真。

命令行 `robot-mission simulate` 接收 `moonsuite.robot-design.v1` 类型化任务，绑定 MoonRobo 机型版本、暂存的 `robot.json`、URDF、已接受的验证回执、仿真桥接配置及其 SHA-256 摘要。所有暂存路径都必须位于指定的 MoonMoon 根目录内，校验通过后场景才能被接受。

每个场景都会记录编号、正整数确定性种子、场景类型及注入故障。合格的 `moonmoon.digital-twin-calibration.v1` 输入会给出各建模故障的台架参考、不确定度、严重度、可观测性、剩余性能、能耗倍率与恢复动作。仿真器会完整记录 `normal -> degraded -> diagnosis -> recovery-attempt` 状态迁移，区分已恢复、降级执行、安全返航与闭环失败四种结果。遇到未标定或未知故障时直接闭环失败，相同输入产出的回执字节完全一致。

只有当标定合格且被显式引用时，结果才可声明 `calibrated-digital-twin`。这一结论依然局限在枚举地形路径的有界数字证据内，保留更广地形上的阻塞项，也不涵盖滑移、沉陷、定位、月尘、热真空、制造、发射、着陆或物理就绪度。

对外集成方面，`pack.json` 暴露了 `moonmoon/simulation.robot-mission@0.1.0` 与独立结果检视工具 `moonmoon/simulation.mission-result.inspect@0.1.0`。`moonflow.adapter.v2` 运行时消费序列化工作区产物，持久化重放、溯源、评估与尝试回执并支持重启对账，绝不直接加载同级 MoonRobo 源码目录。机器人回合导入会将顶层文本载荷读作信号帧，可选的 `replays/` 与 `quality/` 子目录作为同一数据集的证据暂存。遥测流导入走独立的 `robot-telemetry-stream` 数据根目录边界，不混入回合帧里。

## 目录结构

| 路径 | 说明 |
| --- | --- |
| `src/core` | 通用月球坐标、溯源、不确定度与数据源声明类型 |
| `src/data_core`、`src/data_store`、`src/data_validate` | 通用数据引用、本地数据根目录持久化及校验逻辑 |
| `src/lunar_data`、`src/lunar_catalog`、`src/site_catalog` | 月球源记录、目录物化及首处可信区域证据 |
| `src/robot_data`、`src/robot_catalog` | 机器人回合、模型、信号、重放、遥测与步态契约及物化适配器 |
| `src/terrain` | 地形源清单、已校验 DEM 样例、网格分析、坡度、粗糙度与障碍分级 |
| `src/mission` | 巡视评分、走廊排序、地平线证据、地形修整、能耗评估与路径净空 |
| `src/site` | 首处可信方格的综合研究档案 |
| `src/ui` | 与渲染器无关的视图模型及独立 MoonBit HTML 检视页 |
| `src/kernel` | 精简产品内核、证据门禁与近期构建队列 |
| `cmd/main` | 原生命令行入口 |
| `ui/rabbita-moon` | 基于 Rabbita 的实时三维地形应用，构建为相对路径静态资源，适配浏览器与 Lepusa 封装 |
| `lepusa.json` | 最小权限静态桌面应用清单，领域与界面逻辑留在 MoonBit 与 Rabbita 内 |

## 快速开始

### 原生命令行

```bash
moon run cmd/main
moon run cmd/main -- json
moon run cmd/main -- kernel
moon run cmd/main -- terrain
moon run cmd/main -- mission horizon
moon run cmd/main -- mission terrain
moon run cmd/main -- mission energy
moon run cmd/main -- robot-mission simulate <design-json> <moonmoon-root> <output-json>
moon run cmd/main -- data root-json target/data-roots/first-trusted-square
moon run cmd/main -- data ingest-first-site target/data-roots/first-trusted-square
moon run cmd/main -- data ingest-first-site target/data-roots/first-trusted-square json
moon run cmd/main -- data site-json target/data-roots/first-trusted-square
moon run cmd/main -- data ui-json target/data-roots/first-trusted-square
moon run cmd/main -- data ui-html target/data-roots/first-trusted-square
moon run cmd/main -- data robot-json target/robot-catalog-tests/episode-directory-import
moon run cmd/main -- data robot-readiness-json target/robot-catalog-tests/episode-directory-import
moon run cmd/main -- data ingest-robot-telemetry target/data-roots/robot-telemetry data/robot_telemetry/input telemetry-alpha robot-alpha session-alpha
moon run cmd/main -- data robot-telemetry-json target/data-roots/robot-telemetry telemetry-alpha
moon run cmd/main -- ui
moon run cmd/main -- ui json
moon run cmd/main -- ui html
moon run cmd/moonflow_adapter -- capability
moon run cmd/moonflow_adapter -- declaration
```

目录驱动的界面命令与 `data site-json` 共用同一份已校验的首站数据根目录，数据源标签与清单路径直接从物化目录读取，不依赖写死的默认值。

### 启动实时三维界面

请通过 Rabbita 启动实时浏览器视图，不要直接打开生成的 `output/` 目录产物：

```bash
cd ui/rabbita-moon
npm install
npm run dev
```

启动后访问 `http://127.0.0.1:8766/first_trusted_square.html`。

生产构建采用相对资源路径，同一份 Rabbita 构建产物可直接装入 `lepusa://packaged/main/`：

```bash
cd ui/rabbita-moon
npm run build
```

桌面端发布边界由 `lepusa.json` 规定。完整的 Lepusa 验收步骤、DMG 打包、安装副本运行记录及签名限制见 [UI 发布就绪说明](docs/UI_RELEASE_READINESS.md)。

### 开发与校验

```bash
moon check
moon test
moon info
moon fmt
```

`moon info` 会更新生成的 `.mbti` 接口文件，建议将对应 diff 视作公开 API 变化信号来审查。产品根目录布局契约由 `moonmoon_test.mbt` 中的 MoonBit 测试守护，核心开发循环里不保留零散的根级 Shell 冒烟脚本。

## 关键文档

| 文档 | 内容 |
| --- | --- |
| [docs/PRODUCT_CONTRACT.md](docs/PRODUCT_CONTRACT.md) | 产品契约、证据声明、MoonRobo 边界与发布门禁 |
| [docs/README.md](docs/README.md) | 文档导航、适用范围、测试方法与后续计划 |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | 包结构与产品边界设计 |
| [docs/DATA_LAYER.md](docs/DATA_LAYER.md) | 通用数据根目录设计规范 |
| [docs/ROADMAP.md](docs/ROADMAP.md) | 分阶段产品演进路线 |
| [docs/STEP_BY_STEP_PLAN.md](docs/STEP_BY_STEP_PLAN.md) | 实施顺序与验收门禁 |
| [docs/UI_GUIDE.md](docs/UI_GUIDE.md) | 操作员、MoonBook 与记账视图使用指南 |
| [docs/UI_RELEASE_READINESS.md](docs/UI_RELEASE_READINESS.md) | 界面验收证据、安装版冒烟结果与公证签名状态 |
| [docs/CAPABILITY_PACK.md](docs/CAPABILITY_PACK.md) | 可执行能力包工具、MoonRobo 序列化交接、重放溯源回执及对账机制 |
