# 凌空 · 飞行模拟器

基于 **Godot 4.7（GL Compatibility）** 的无人机飞行训练与考试仿真器。项目内置六旋翼训练机 **T1600S** 与垂起固定翼 **F350**，覆盖从基础悬停、八字、自旋，到视距内/超视距/教员考试，以及自由飞行、人物漫游、X450 装调讲解和地面站联动的完整体验。

![凌空 Logo](lingkong.png)

## Windows 成品下载

无需安装 Godot，Windows 10/11 x64 可直接运行：

- [GitHub Releases 下载页](https://github.com/xubo8516-hash/Lingkong-Flight-Simulator/releases/latest)
- 单文件成品：`LingkongFlightSimulator.exe`（运行资源、Python 与地面站 SITL 运行时均已内嵌，双击即可运行）
- 压缩包：`Lingkong-Flight-Simulator-Windows-x64.zip`
- 老版本（v1.0.0）用户补丁：`Lingkong-SM600-Patch.zip`（见下方“SM600 遥控器适配”）

> 首次运行如遇到 Windows SmartScreen 提示，点击“更多信息 → 仍要运行”。

## 功能

- **训练与考试**：悬停训练、自旋训练、八字训练、倒飞八字、视距内考试、超视距考试、教员考试、自定义考试。
- **自由飞行**：可调风力、风向、时间、天气与画质选项；支持第一/第三人称、围栏窗口、跟随、俯视、机载视角。
- **机型**：T1600S 六旋翼、F350 垂起固定翼（含固定翼巡航模式）、X450 装调讲解台。
- **人物漫游**：在 2 万平米级训练场内以第一/第三人称自由行走，观察各训练区与机场环境。
- **地面站联动**：支持 WKDES / Mission Planner 联动教学；成品已内置虚拟飞控（ArduCopter / ArduPlane）与 Python 运行时，本机安装对应地面站客户端即可使用。
- **中文语音提示**：系统中文 TTS 实时播报；内置音色切换；**设置 → 声音 → 编辑提示词文字** 可按编号修改每一条提示语（屏幕提示条与语音共用同一句文字，留空即不播报）。
- **桨叶声音引擎**：六桨独立合成（基于烘焙声学表的 DroneSynthCore / DroneAudioEngine），随姿态、转速、多普勒与桨叶拍频变化；风、雨、鸟鸣等环境声由 Soundscape 独立混合。
- **品牌与界面**：浅色/深色界面、清晰的飞行仪表、回放复盘与评分报告。

## 快速开始

1. 安装 **Godot 4.7.2** 或兼容的 Godot 4.7.x（Standard 版本，使用 GL Compatibility 渲染器即可，无需 .NET）。
2. 在 Godot 启动器中点击“导入”，选择本目录的 `project.godot`。
3. 首次导入会重新生成 `.godot/` 缓存和资源导入文件，等待进度完成。
4. 按 **F5** 运行；主场景为 `Exam.tscn`。

也可以直接用命令行启动：

```powershell
# 将 godot.exe 加入 PATH，或写成完整路径
godot --path . --editor
godot --path . --resolution 1920x1080
```

### 验证与测试

项目内置了自动化逻辑测试和截图预览入口：

```powershell
godot --path . --headless -- --test     # 逻辑/飞行/倒飞八字/语音模块回归测试
godot --path . --windowed -- --preview  # 程序化预览截图
```

## 操作说明

| 操作 | 按键 / 方式 |
| --- | --- |
| 遥控器摇杆 | 键盘方向键或 W/A/S/D（按美国手/日本手/中国手设置映射）；也支持 USB 模拟遥控器（SM600 见下） |
| 切换视角 | `C`（页面内也有“视角”按钮） |
| 重置飞机 | `R` |
| 暂停 / 继续（回放） | `空格` |
| 打开/关闭曲线图 | `M` |
| 垂起固定翼模式切换 | `V`（任务 10） |
| 菜单 / 返回 | `Esc` |
| 全屏 | `F11` |
| 退出模拟器 | 菜单内“退出模拟器”按钮，或 `Ctrl+Q`（需连按两次确认） |
| 人物漫游转视角 | `Tab` 捕获鼠标，右键释放后点击继续观察 |

具体摇杆通道、行程与校准可在 **设备与环境** 中调整。

## SM600 遥控器适配（v1.0.1）

- 支持 **FlySky FS-SM600** 等 USB 模拟遥控器：自动识别设备名并选中，新增“自动识别轴与行程”6 步向导，按实际推杆识别 4 个通道的轴序、方向与行程；不再要求油门轴必须回中。
- SM600 使用步骤：4 档模式开关拨到 **Reflex XTR** → 关闭遥控器电源再重新打开 → 插 USB（优先 USB 2.0 口）→ 在 **设置 → 遥控** 点“点击刷新/切换设备” → “自动识别轴与行程” → 按屏幕 6 步提示推杆。
- “设置 → 遥控”页提供“打开系统手柄测试”（Windows `joy.cpl`）按钮与原始轴 0–7 实时数值。若 `joy.cpl` 里都看不到 SM600，说明 Windows 没有枚举到设备，请先检查档位、断电重开、USB 口/线。
- 原有键盘操作、美国手/日本手/中国手映射、“双杆居中校准”和旧配置文件保持兼容；旧配置没有 `spans` 时自动按 `1.0` 处理。

### 老版本一键补丁

已经下载过 v1.0.0 的用户不必重新下载完整安装包：到 [Releases](https://github.com/xubo8516-hash/Lingkong-Flight-Simulator/releases) 下载 `Lingkong-SM600-Patch.zip`，解压后双击 `apply_patch.bat`，按提示选择旧版 `LingkongFlightSimulator.exe`（自动在桌面/下载/文档里查找，也可把 EXE 拖进窗口或拖到 bat 上）。脚本会自动关闭旧程序、备份旧版、下载并校验 v1.0.1 成品、替换并启动。详细步骤见压缩包里的 `使用说明.txt`。

## 语音提示自定义

打开 **设备与环境 → 声音**：

- “语音提示”可一键开关中文播报、试听当前音色；音色列表由系统中文语音引擎提供，点击即切换并试听。
- 点击 **“编辑提示词文字”** 进入提示词列表，按分组和编号选择任意一条提示语。
- 提示词支持变量（如高度、速度、任务名等，按界面提示保留花括号），屏幕提示条与语音朗读共用同一句文字；保存时立即生效并试听。
- **留空保存**：这一条提示语将不显示、不播报；随时可单条“恢复默认”或“全部恢复默认”。
- 所有自定义内容保存在用户数据目录的 `voice_prompts.cfg`，不修改项目自带源码。

默认提示语文案、分组和触发说明全部定义在 `Voice.gd` 的 `PROMPTS` 与 `GROUPS` 中，便于二次开发。

## 地面站联动

- 成品 EXE 已内嵌 Python 3.11、`external_sitl.py`、`station.py` 以及 `SimEngine`（ArduCopter / ArduPlane）。首次启动地面站时，程序会把运行组件释放到 EXE 同目录的 `runtime/` 文件夹，无需再安装 Python 或开发目录。
- 仍需本机已安装 **WKDES**（含 `walkeraSITL`）或 **Mission Planner** 客户端；程序会扫描常见安装目录、注册表，以及 EXE 同目录/上级目录中的 `MissionPlannerPortable`、`WKDES`、`WKDS`、`Walkera/WKDES`。
- 从源码运行时可把运行时文件放到项目 `SITL/` 目录，或沿用开发目录结构（在 `res://../../` 放置 `external_sitl.py`、`station.py`、`SimEngine` 与内置 Python）。

## 目录结构

```
.
├─ project.godot           # 工程配置（主场景 Exam.tscn）
├─ export_presets.cfg      # Windows x64 单文件导出配置
├─ Dispatch.gd             # 外部地面站 / 虚拟飞控启动与联动
├─ Exam.gd / Exam.tscn     # 主逻辑、HUD、飞行/任务流程
├─ ExamSM600.gd            # 遥控设置页与 SM600 自动识别向导（继承 Exam.gd，仅覆写遥控部分）
├─ Field.gd                # 场地运行时优化（草丛、LOD、可见范围）
├─ Flight.gd / Plane.gd    # 六旋翼 / 垂起固定翼飞行动力学
├─ Judge.gd                # 训练与考试评判规则
├─ Voice.gd                # 中文 TTS、音色与提示词管理
├─ Controller.gd           # 遥控器识别、轴检测与行程归一化（SM600 等 USB 手柄）
├─ DroneSynthCore.gd       # 六桨物理声学合成核心（读取烘焙声学表）
├─ DroneAudioEngine.gd     # 音频输出与位姿驱动
├─ Soundscape.gd           # 风声、雨声、鸟鸣等环境声混合
├─ Acoustics/              # 环境音 WAV 与烘焙声学表 drone_engine_tables.bin
├─ SITL/                   # 地面站联动脚本；Release 构建时自动补入 Python 与 SimEngine 并内嵌进 EXE
├─ SM600-Patch/            # 老版本一键补丁模板（apply_patch.ps1 / .bat / 使用说明）
├─ tools/                  # 构建脚本（含 SM600 补丁打包器）
├─ Livery.gd               # 品牌资产构建脚本（由 lingkong.png 生成图标/容器涂装）
├─ UAVLab/                 # X450 装调讲解模块
├─ *.glb / *.scn / *.png   # 模型、场景与贴图
└─ Textures/               # 场景贴图
```

> 仓库不包含 `.godot/` 缓存目录，首次打开会由 Godot 自动重建。

## 渲染与性能

- 运行时只调整渲染参数与可见范围，不修改模型和场景文件。
- `Exam.tune_render()`：2× MSAA、42 m 正交方向光阴影（38 m 起淡出）、2048 阴影图。
- `Field.gd`：建筑按距离切换简模，行道树 115 m、车辆 150 m 外提前剔除且不投影；草丛 20 m 可见范围，远距离由地表着色接管。
- HUD 在飞行中约 60 Hz 重绘；静态页面只在悬停按钮变化、操作或 10 Hz 定时刷新时重绘，避免快速移动鼠标时整屏重画。
- 若需要更高帧率，可在系统/显卡驱动中关闭垂直同步或在低端显卡上降低分辨率；不建议直接删除模型细节。

## 致谢与第三方资源

- 引擎：[Godot Engine](https://godotengine.org/)（MIT License）。
- `UAVLab/Sans.otf` 字体的授权见 `UAVLab/OFL.txt`。
- 地面站联动内置的 ArduPilot SITL 来自 ArduPilot 官方发布（GPLv3），Python 运行时来自 Python Software Foundation（PSF License）。
- 其余模型、场景、贴图与音频素材由本项目团队制作/整理；如用于商业分发请自行确认素材授权。

## 许可

本项目源码以 **MIT License** 开源，详见 [LICENSE](LICENSE)。模型、场景、贴图、音频等资产的版权归原作者所有；开源不代表放弃相关素材的署名权或其他权利。
