# 凌空 F450 装调实验室

Godot 4.7，入口为主页的「F450 装调实验室」。通过返回主页按钮或 F1 退出。左键旋转、滚轮缩放、右键平移。检查开口时可用「飞控特写」和「PWM 插座」。选择 M1 至 M4 可以单独预览各线束，不会跳过装配步骤。

## 独立电流计与前后方向

电池与下板长轴均沿机头至机尾方向，电池和电流计的供电线同在机尾，XT60 纵向插合。下板长凸耳指向机头和机尾，前端 FRONT 在红臂之间。教学机把独立电流计放在白臂间的后凸耳上。电池 XT60 → 电流计 IN → OUT 粗线 → 配电板 BAT 正负焊盘 → 四路电调。六芯低压供电、采样线单独连接飞控。电流计在分流之前，检测经过它的总电流。

在「独立电流计」步骤直接点击三维下板的 BAT + 和 BAT −，或使用右侧按钮。缺焊、错极和误选电调焊盘均不能通过。最后一步仅演示电池插合，拆卸先分离插头。底部「电流计」提供供电全貌、焊点和插拔预览。预览不改变装配进度。

参考 [Holybro 模块对比](https://docs.holybro.com/power-module-and-pdb/power-module-comparison) 和 [PX4 独立电源模块接线示例](https://docs.px4.io/v1.16/en/assembly/quick_start_durandal)。模型采用配电板端直焊的定制输出线，安装位置、焊盘坐标和外形为教学设计。无真实通电、载流或焊接质量模拟。

## 动手练习

1. 选择飞控，从下配电板开始装配。点击待装部件或相应清单项，逆序退回可拆除。换飞控前退回飞控安装步骤。
2. 数传练习可提前打开双端线束窗口，依次指定两端针位。重复选择会释放同一目标的旧连接。可以拔出单芯、切换流控、保存草稿、恢复、逐项检查、应用或取消。草稿按板卡保存在用户目录。应用后还要在装配步骤插入正确的飞控端口。错误会阻止后续电池步骤。
3. 示意图统一按针号展开，卡扣在上，以红色标 1 脚。实物从线背看会镜像。线色用于教学。选用 3DR SiK Air 六针电台，按设备本端信号标注。A 为飞控 TELEM1，B 为电台。本例的同号连接恰好交叉收发。另设一个模拟异序转接练习，B1 至 B4 分别为 GND、TX、RX、5V。它是自定义教具。
4. 三款板的定位模块均直接接飞控 GPS 口，Pixhawk 2.4.8 练习使用单根六针线，不另设外置罗盘支路。尾灯单独使用 I²C。进入 PWM 步骤后，点击当前插头、对应的排针或右侧插入按钮均可入座。已占用接口不能重复使用。
5. 本例用三芯虚拟电调。黑、红、橙分别表示地、电源轨和信号。按插座符号选方向，翻转错误会被拒绝。四路共用一个低压供电源。电源轨只作逻辑示意，不做电路求解。真实电调有不同供电方式，切勿据本示意并联多个 BEC 输出。详见 [ArduPilot 接地和电源说明](https://ardupilot.org/plane/docs/common-esc-grounding.html)。
6. LED 在后部白色机臂之间。定位、照明、接收机、电源、四路电调按接口与顺序校验。数传支持逐芯自定义，其他线束按组件操作。端口、芯片、线径、局部倒角、板卡与电调布局均为教学近似，紧固件分组安装。三维线束按控制点布线，未做软体碰撞。仅用于虚拟练习。

| A 端 | B 端 | 教学用途 |
|---|---|---|
| 1 供电 | 1 受电 | 5 V |
| 2 TX | 2 RX | 3.3 V 数据 |
| 3 RX | 3 TX | 3.3 V 数据 |
| 4 CTS | 4 RTS | 硬件流控，可成对不用 |
| 5 RTS | 5 CTS | 硬件流控，可成对不用 |
| 6 GND | 6 GND | 共地 |

## 资料与建模范围

- [DJI F450 手册 v2.2 第 4–7 页](https://dl.djicdn.com/downloads/flamewheel/en/F450_User_Manual_v2.2_en.pdf)、[机架规格](https://www-v1.dji.com/sg/flame-wheel-arf/spec.html)、[实物套件照片](https://www.flyrc.com/images/drupal/dsc_5780.jpg)。对角轴距 450 mm。红白臂、空心加强筋、上下板开槽、镀铜环、绕组、桨叶由程序绘制。采用教学组合 2212、1045、3S 和加高脚架。丝印、纹理及几何为程序生成，未把参考照片放入发行包。
- [Pixhawk 接口示意](https://ardupilot.org/copter/docs/common-pixhawk-overview.html)、[板卡照片](https://ardupilot.org/copter/_images/Pixhawk_with_legend.jpg)。2.4.8 采用 DF13 版本作为教学假设。克隆板存在连接器差异，需另查具体批次。
- [CUAV V5+ 手册](https://manual.cuav.net/controller/V5plus_manual.pdf)、[V5+ 图片及接口资料](https://docs.px4.io/v1.16/en/flight_controller/cuav_v5_plus)。按手册使用组合定位接口和绿色飞控端标记。
- [Holybro 型号区别](https://docs.holybro.com/autopilot/pixhawk-6c-mini/pixhawk-6c-mini-difference)、[Mini 端口图](https://docs.holybro.com/autopilot/pixhawk-6c-mini/pixhawk-6c-mini-ports)。选择当前 A 版，54.3 × 39 × 17.5 mm，前端双排插座，后方内置 MAIN 1–8、AUX 1–4 和下排 AUX5、AUX6、RC IN。区分标准 6C 的外接排针板与 B 版朝上开口。JST-GH 间距 1.25 mm，特殊端口另见厂家说明。
- [3DR SiK Air 双端定义](https://docs.3dr.com/telemetry/3dr-sik-air-telemetry-radio/)。本模拟没有验证各批次配线与实际负载。

## 参数和仿真

| 参数表 | 去重条目 | 只读标记 | 重启标记 | 阶跃 | 四轴含阶跃 |
|---|---:|---:|---:|---:|---:|
| [Copter 4.6.3](https://ardupilot.org/copter/docs/parameters-Copter-stable-V4.6.3.html) | 4517 | 38 | 513 | 33 | 44 |
| [PX4 1.15](https://docs.px4.io/v1.15/en/advanced_config/parameter_reference.html) | 2477 | 16 | 241 | 21 | 38 |

数值与单位来自公开元数据，按参数名去重。目录与机型当下可用的参数集有差别。标记按可提取的说明及设备标识规则生成，不能覆盖全部板卡条件。缺少范围或初值时保留空值。参数目录只记录其他条目，不将保存视为生效。Copter 台架采用教学初值，PX4 的闭环参数取公开参考值。硬件条件未全面建模。可对照 [ArduPilot AC_PID](https://github.com/ArduPilot/ardupilot/blob/Copter-4.6.3/libraries/AC_PID/AC_PID.cpp) 和 [PX4 RateControl](https://github.com/PX4/PX4-Autopilot/blob/v1.15.4/src/lib/rate_control/rate_control.cpp)。

两套目录均可用英文编号、中文关键词搜索。参与本地闭环的参数使用专门编写的中文解释，其他目录标题参考上述官方元数据，结合术语规则和 [OPUS-MT 英中离线翻译](https://huggingface.co/Xenova/opus-mt-en-zh) 生成。部分说明按参数类别提供，未经逐条实机校核。SITL 运行时独有的参数若无对应定义，会单独提示。模拟器运行时无需翻译模型。

先在单轴阶跃页比较上升、超调、稳态与回中。再到四轴操控验证多轴混控和垂直响应。离线模型以 250 Hz 计算姿态、角速度控制、惯量、力矩、动力滞后及重力。阶跃台使用同一四轴模型，含 16 毫秒执行延迟。0.2 秒加至 15°，2.2 秒回中。1.2 至 2.2 秒内测量峰峰值，有至少三次超过 0.1° 死区的正负交替且幅度大于 0.4° 时提示持续振荡。四轴操控时提交参数会保留机身状态。角速度波动是最近 0.2 秒角速度相邻采样差的均方根，电机变化是归一化四路输出差向量的平均长度。以上仅为教学诊断，未复现完整固件、传感器或气动模型。

ArduCopter SITL 使用项目运行时。Windows 源码版需按项目 README 准备 SITL/python/python.exe、SITL/SimEngine/ArduCopter.exe、copter.parm 和相应 DLL。进入闭环调参，点击 ArduCopter SITL，等待枚举与预检。通过独立进程和本机回环通信，不接串口，不连接外部地面站。实际运行参数与离线表相互隔离。仅在锁定状态下编辑。写入后另行读取，OK 表示固件返回相符的数值，效果取决于硬件、模式和重启条件。退出后测试实例销毁。模型跟随姿态，高度以遥测值显示。运行时是通用 Quad X 模型，未对 F450 实机做系统辨识。未集成 PX4 原生 SITL。

## 遥控器

设置 → 遥控 → SM6 逐轴绑定与校准。使用系统可见的 USB 游戏控制器。依次点击并推动油门、俯仰、横滚、偏航，回中后再绑定下一轴。四轴同时回中采样，再逐通道推至两端并回中。全部完成才启用，配置按设备标识及名称保存。标识完全一致的设备会共用配置。默认美国手键盘用 A/D、S/W、左右和上下方向键。

## 验证

在项目目录用 Godot 4.7 执行。LiveTest 只用于自带本机隔离仿真实例，测试会发出模拟解锁和摇杆信号。

```text
godot --headless --script res://UAVLab/Verify.gd
godot --headless --script res://UAVLab/F450Test.gd
godot --headless --script res://UAVLab/InteractionTest.gd
godot --headless --script res://UAVLab/LiveTest.gd
godot --headless -- --test
```

模拟输入验证了抖动、重复轴、正反向、居中、行程及热拔出。实体 SM6 尚未测试。实测本机 ArduCopter 4.7.4 枚举 1370 个参数，抽测了横滚速率 P 写入回读、虚拟四通道和离地遥测。未逐项实测所有参数。
