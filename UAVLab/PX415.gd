extends RefCounted
const ROWS="""ADC_ADS1115_EN|||Disabled (0)||IB|模数转换器开关
ADSB_CALLSIGN_1|||0||IB|电话信号的前四个字
ADSB_CALLSIGN_2|||0||IB|呼号第二四个字符
ADSB_EMERGC|0|6|0||I|ADSB -外紧急状态
ADSB_EMIT_TYPE|0|15|14||IB|ADSB - 外向车辆Eritter型号
ADSB_GPS_OFF_LAT|0|7|0||I|ADSB -OODGPS 偏移层
ADSB_GPS_OFF_LON|0|1|0||I|ADSB -OOVGPS 偏移龙
ADSB_ICAO_ID|-1|16777215|1194684||IB|ADSB-Out 民航组织配置
ADSB_ICAO_SPECL|0|16777215|0||I|ADSB-In 特殊民航组织配置
ADSB_IDENT|||Disabled (0)||I|ADSB - 外侧标记配置
ADSB_LEN_WIDTH|0|15|1||IB|ADSB-外部车辆规模配置
ADSB_LIST_MAX|0|50|25||IB|ADSB-车辆名单大小
ADSB_MAX_SPEED|0|6|0||IB|ADSB -外出车辆最大速度
ADSB_SQUAWK|0|7777|1200||I|ADSB -输出 夸克代码配置
ASPD_BETA_GATE|1|5|1|SD|I|侧滑角创新门限
ASPD_BETA_NOISE|0|1|0.15|rad||侧滑角观测噪声
ASPD_DO_CHECKS|0|15|7||I|检查飞行速度传感器
ASPD_FALLBACK_GW|||Disabled (0)||I|使后退到无传感器的空气速度估计
ASPD_FS_INNOV|0.5|10.0|5.|m/s||超速故障创新门槛
ASPD_FS_INTEG|0.0|50.0|10.|m||超速失灵创新综合门槛
ASPD_FS_T_START|-1|1000|-1|s|I|飞机失灵安全启动延迟
ASPD_FS_T_STOP|1|10|2|s|I|飞机失灵安全停止延迟
ASPD_PRIMARY|||1||IB|指数或主机速度测量源
ASPD_SCALE_1|0.5|2.0|1.0||B|空速传感器1级的规模
ASPD_SCALE_2|0.5|2.0|1.0||B|空速传感器2级的尺寸
ASPD_SCALE_3|0.5|2.0|1.0||B|空速传感器3的规模
ASPD_SCALE_APPLY|||2||I|控制何时适用新的估计空速尺度
ASPD_SCALE_NSD|0|0.1|1.e-4|1/s/sqrt(Hz)||风速测算器 真正的空气速度 过程噪音光谱密度
ASPD_TAS_GATE|1|5|4|SD|I|真正的空中高速聚变的门尺寸
ASPD_TAS_NOISE|0|4|1.4|m/s||风速测算器真正的空气速度测量噪音
ASPD_WERR_THR|0.001|5|0.55|m/s||合成空速的横向风向不确定临界值
ASPD_WIND_NSD|0|1|1.e-1|m/s^2/sqrt(Hz)||风测风过程噪音光谱密度
ATT_ACC_COMP|||Disabled (0)||I|根据全球定位系统速度加速补偿
ATT_BIAS_MAX|0|2|0.05|rad/s||阴阳性偏差限制
ATT_EN|||Disabled (0)||I|启用独立姿态估计器( 不支持)
ATT_EXT_HDG_M|0|2|0||I|外部标题使用模式(来自动议捕获/愿景)
ATT_MAG_DECL|||0.0|deg||磁变焦,以度计
ATT_MAG_DECL_A|||Enabled (1)||I|自动全球定位系统脱光补偿
ATT_W_ACC|0|1|0.2|||辅助性过滤加速度计重量
ATT_W_EXT_HDG|0|1|0.1|||辅助过滤外部标题权重
ATT_W_GYRO_BIAS|0|1|0.1|||辅助滤波器陀螺仪偏差重量
ATT_W_MAG|0|1|0.1|||辅助滤波器磁力计重量
BAT1_A_PER_V|||-1.0|||电池1 · 每伏电1电流(A/V)
BAT1_CAPACITY|-1.0|100000|-1.0|mAh||电池1 · 1号电池容量
BAT1_C_MULT|||1.0||B|电池1 · 高现时能SMBUS电池的容量/当前乘数
BAT1_I_CHANNEL|||-1||I|电池1 · 1号电池,ADC频道
BAT1_N_CELLS|||0||I|电池1 · 1号电池组的电池数
BAT1_R_INTERNAL|-1.0|0.2|0.005|Ohm||电池1 · 明确定义电池1的每个细胞内部抗力
BAT1_SMBUS_MODEL|0|2|0||IB|电池1 · 电池装置模型
BAT1_SOURCE|||0||I|电池1 · 1号电池监测源
BAT1_V_CHANNEL|||-1||I|电池1 · 1号电压ADC频道
BAT1_V_CHARGED|||4.05|V||电池1 · 全电电池电压
BAT1_V_DIV|||-1.0|||电池1 · 1号电池电压分解器(V号电压分解器)
BAT1_V_EMPTY|||3.6|V||电池1 · 空电池电压
BAT1_V_LOAD_DROP|0.07|0.5|0.1|V||电池1 · 油门全速每间牢房的电压滴
BAT2_A_PER_V|||-1.0|||电池2 · 每伏电2个电流(A/V)
BAT2_CAPACITY|-1.0|100000|-1.0|mAh||电池2 · 2号电池容量
BAT2_I_CHANNEL|||-1||I|电池2 · 2号电池,ADC频道
BAT2_N_CELLS|||0||I|电池2 · 2号电池电池的电池数
BAT2_R_INTERNAL|-1.0|0.2|0.005|Ohm||电池2 · 明确定义电池2每个细胞的内部耐受性
BAT2_SOURCE|||-1||I|电池2 · 2号电池监测源
BAT2_V_CHANNEL|||-1||I|电池2 · 2号电池电压 ADC频道
BAT2_V_CHARGED|||4.05|V||电池2 · 全电电池电压
BAT2_V_DIV|||-1.0|||电池2 · 2伏电压分解器(V分解器)
BAT2_V_EMPTY|||3.6|V||电池2 · 空电池电压
BAT2_V_LOAD_DROP|0.07|0.5|0.1|V||电池2 · 油门全速每间牢房的电压滴
BAT3_CAPACITY|-1.0|100000|-1.0|mAh||电池3 · 3号电池容量
BAT3_N_CELLS|||0||I|电池3 · 电池3的电池数
BAT3_R_INTERNAL|-1.0|0.2|0.005|Ohm||电池3 · 明确定义3电池组每个细胞的内部抗体
BAT3_SOURCE|||-1||I|电池3 · 3电池监测源
BAT3_V_CHARGED|||4.05|V||电池3 · 全电电池电压
BAT3_V_EMPTY|||3.6|V||电池3 · 空电池电压
BAT3_V_LOAD_DROP|0.07|0.5|0.1|V||电池3 · 油门全速每间牢房的电压滴
BATMON_ADDR_DFLT|||11||IB|BatMon 1 电池组的 I2C 地址
BATMON_DRIVER_EN|0|2|0||IB|启用 BatMon 模块的参数
BAT_ADC_CHANNEL|||-1||I|电池 · 此参数被折旧
BAT_AVRG_CURRENT|0|500|15.0|A||电池 · 飞行中的预期电池电流
BAT_CRIT_THR|0.05|0.25|0.07|norm||电池 · 临界临界值
BAT_EMERGEN_THR|0.03|0.1|0.05|norm||电池 · 紧急临界值
BAT_LOW_THR|0.12|0.5|0.15|norm||电池 · 低门槛
BAT_N_CELLS|||3||I|电池 · 此参数被折旧
BAT_V_CHARGED|||4.05|||电池 · 此参数被折旧
BAT_V_EMPTY|||3.6|||电池 · 此参数被折旧
BAT_V_LOAD_DROP|||0.3|||电池 · 此参数被折旧
BAT_V_OFFS_CURR|||0.0|||电池 · 电压中偏移,从当前传感器的 ADC 输入中可以看出
CAL_ACC0_ID|||0||IR|传感器校准 · 10校准仪仪识别仪
CAL_ACC0_PRIO|||-1||I|传感器校准 · 10度加速度计优先级
CAL_ACC0_ROT|-1|40|-1||I|传感器校准 · 相对于机体而言,0度加速度计旋转
CAL_ACC0_XOFF|||0.0|m/s^2||传感器校准 · 加速度计0 X轴反射
CAL_ACC0_XSCALE|0.1|3.0|1.0|||传感器校准 · X轴缩放因数 10 X轴加速度计
CAL_ACC0_YOFF|||0.0|m/s^2||传感器校准 · 加速度计 0 Y 轴反位
CAL_ACC0_YSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计0 Y轴缩放因数
CAL_ACC0_ZOFF|||0.0|m/s^2||传感器校准 · 加速度计0 Z轴, 内置
CAL_ACC0_ZSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计 0 Z轴缩放因数
CAL_ACC1_ID|||0||IR|传感器校准 · 1度校准仪仪 校准仪识别码
CAL_ACC1_PRIO|||-1||I|传感器校准 · 加速度计1优先级
CAL_ACC1_ROT|-1|40|-1||I|传感器校准 · 相对于机体而言,1度加速度计旋转
CAL_ACC1_XOFF|||0.0|m/s^2||传感器校准 · 1 X轴加速度计,负轴
CAL_ACC1_XSCALE|0.1|3.0|1.0|||传感器校准 · 1 X轴轴缩放因数加速度计1
CAL_ACC1_YOFF|||0.0|m/s^2||传感器校准 · 加速度计1 Y轴,起伏
CAL_ACC1_YSCALE|0.1|3.0|1.0|||传感器校准 · 1 Y轴缩放因数加速度计1
CAL_ACC1_ZOFF|||0.0|m/s^2||传感器校准 · 加速度计1Z轴偏移
CAL_ACC1_ZSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计1Z轴缩放因数
CAL_ACC2_ID|||0||IR|传感器校准 · 2度计2校准装置识别码
CAL_ACC2_PRIO|||-1||I|传感器校准 · 加速度计2优先级
CAL_ACC2_ROT|-1|40|-1||I|传感器校准 · 相对于机体而言,2加速度计2旋转
CAL_ACC2_XOFF|||0.0|m/s^2||传感器校准 · 加速度计2 X轴, 内置
CAL_ACC2_XSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计2 X轴缩放因数
CAL_ACC2_YOFF|||0.0|m/s^2||传感器校准 · 加速度计2 Y轴反射
CAL_ACC2_YSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计2 Y轴缩放因数
CAL_ACC2_ZOFF|||0.0|m/s^2||传感器校准 · 加速度计2Z轴反位
CAL_ACC2_ZSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计2Z轴缩放因数
CAL_ACC3_ID|||0||IR|传感器校准 · 3度校准仪仪识别仪
CAL_ACC3_PRIO|||-1||I|传感器校准 · 3号加速度计优先级
CAL_ACC3_ROT|-1|40|-1||I|传感器校准 · 相对于机体而言,3加速度计旋转
CAL_ACC3_XOFF|||0.0|m/s^2||传感器校准 · 加速度计3 X轴反射
CAL_ACC3_XSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计3 X轴缩放因数
CAL_ACC3_YOFF|||0.0|m/s^2||传感器校准 · 加速度计3 Y轴反位
CAL_ACC3_YSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计3 Y轴缩放因数
CAL_ACC3_ZOFF|||0.0|m/s^2||传感器校准 · 3 Z轴加速度计偏移
CAL_ACC3_ZSCALE|0.1|3.0|1.0|||传感器校准 · 加速度计3Z轴缩放因数
CAL_AIR_CMODEL|||0||I|传感器校准 · SDP3x的空中高速传感器补偿模型
CAL_AIR_TUBED_MM|1.5|100|1.5|mm||传感器校准 · 高速传感器管直径
CAL_AIR_TUBELEN|0.01|2.00|0.2|m||传感器校准 · 高速传感器管长
CAL_BARO0_ID|||0||IR|传感器校准 · 0气压计校准装置识别码
CAL_BARO0_OFF|||0.0|||气压计0偏移
CAL_BARO0_PRIO|||-1||I|传感器校准 · 10号气压计优先级
CAL_BARO1_ID|||0||IR|传感器校准 · 1号气压计校准仪 身份识别
CAL_BARO1_OFF|||0.0|||气压计1偏移
CAL_BARO1_PRIO|||-1||I|传感器校准 · 1号气压计优先
CAL_BARO2_ID|||0||IR|传感器校准 · 2号气压计校准装置识别码
CAL_BARO2_OFF|||0.0|||气压计2偏移
CAL_BARO2_PRIO|||-1||I|传感器校准 · 2号气压计优先
CAL_BARO3_ID|||0||IR|传感器校准 · 3号气压校准仪 校准仪识别码
CAL_BARO3_OFF|||0.0|||气压计3偏移
CAL_BARO3_PRIO|||-1||I|传感器校准 · 3号气压计优先
CAL_GYRO0_ID|||0||IR|传感器校准 · 脉冲仪0校准装置ID
CAL_GYRO0_PRIO|||-1||I|传感器校准 · 脉冲0优先级
CAL_GYRO0_ROT|-1|40|-1||I|传感器校准 · 相对于机体的脉冲仪 0 旋转
CAL_GYRO0_XOFF|||0.0|rad/s||传感器校准 · 脉冲0 X轴 偏移
CAL_GYRO0_YOFF|||0.0|rad/s||传感器校准 · 热吸管 0 Y 轴偏移
CAL_GYRO0_ZOFF|||0.0|rad/s||传感器校准 · 热吸管0 Z轴偏移
CAL_GYRO1_ID|||0||IR|传感器校准 · 火花1校准仪识别码
CAL_GYRO1_PRIO|||-1||I|传感器校准 · 脉冲1优先级
CAL_GYRO1_ROT|-1|40|-1||I|传感器校准 · 相对于机体的脉冲1旋转
CAL_GYRO1_XOFF|||0.0|rad/s||传感器校准 · 脉冲仪1 X轴轴
CAL_GYRO1_YOFF|||0.0|rad/s||传感器校准 · 热镜1 Y轴 内置
CAL_GYRO1_ZOFF|||0.0|rad/s||传感器校准 · 脉冲1Z轴偏移
CAL_GYRO2_ID|||0||IR|传感器校准 · 2 校准装置识别仪
CAL_GYRO2_PRIO|||-1||I|传感器校准 · 脉冲2优先级
CAL_GYRO2_ROT|-1|40|-1||I|传感器校准 · 相对于机体的2号陀螺仪旋转
CAL_GYRO2_XOFF|||0.0|rad/s||传感器校准 · 脉冲2 X轴轴
CAL_GYRO2_YOFF|||0.0|rad/s||传感器校准 · 陀螺仪2 Y轴
CAL_GYRO2_ZOFF|||0.0|rad/s||传感器校准 · 热波2Z轴, 内置
CAL_GYRO3_ID|||0||IR|传感器校准 · 3号校准仪识别仪
CAL_GYRO3_PRIO|||-1||I|传感器校准 · 3号星系系统优先
CAL_GYRO3_ROT|-1|40|-1||I|传感器校准 · 相对于机体的3号陀螺仪旋转
CAL_GYRO3_XOFF|||0.0|rad/s||传感器校准 · 3 X轴反射仪
CAL_GYRO3_YOFF|||0.0|rad/s||传感器校准 · 3 Y轴反射管
CAL_GYRO3_ZOFF|||0.0|rad/s||传感器校准 · 陀螺仪3 Z轴
CAL_MAG0_ID|||0||IR|传感器校准 · 磁力计0校准装置识别码
CAL_MAG0_PITCH|-180|180|0.0|deg||传感器校准 · 磁力计0 自定义 Euler Pitch 角
CAL_MAG0_PRIO|||-1||I|传感器校准 · 磁力计0优先级
CAL_MAG0_ROLL|-180|180|0.0|deg||传感器校准 · 磁力计0 自定义的Euler横滚角
CAL_MAG0_ROT|-1|100|-1||I|传感器校准 · 相对于机体,磁力计0旋转
CAL_MAG0_XCOMP|||0.0|||传感器校准 · 磁力计0X轴油气补偿
CAL_MAG0_XODIAG|||0.0|||传感器校准 · 离对角尺度因数的磁力计0 X轴
CAL_MAG0_XOFF|||0.0|gauss||磁力计0的X轴偏移
CAL_MAG0_XSCALE|0.1|3.0|1.0|||传感器校准 · X轴缩放因数
CAL_MAG0_YAW|-180|180|0.0|deg||传感器校准 · 0 磁力计 自定义Euler Yaw Angle
CAL_MAG0_YCOMP|||0.0|||传感器校准 · 轴心油气补偿
CAL_MAG0_YODIAG|||0.0|||传感器校准 · 离对角比量因数的Y轴值为0
CAL_MAG0_YOFF|||0.0|gauss||磁力计0的Y轴偏移
CAL_MAG0_YSCALE|0.1|3.0|1.0|||传感器校准 · 磁力计 0 Y轴缩放因数
CAL_MAG0_ZCOMP|||0.0|||传感器校准 · 磁力计0 Z轴气压补偿
CAL_MAG0_ZODIAG|||0.0|||传感器校准 · 离对角比例系数0Z轴磁力计
CAL_MAG0_ZOFF|||0.0|gauss||磁力计0的Z轴偏移
CAL_MAG0_ZSCALE|0.1|3.0|1.0|||传感器校准 · 磁力计0Z轴缩放因数
CAL_MAG1_ID|||0||IR|传感器校准 · 1号磁力计校准装置识别码
CAL_MAG1_PITCH|-180|180|0.0|deg||传感器校准 · 1号磁力计 自定义的Euler Pitch Angle
CAL_MAG1_PRIO|||-1||I|传感器校准 · 磁力仪1号优先级
CAL_MAG1_ROLL|-180|180|0.0|deg||传感器校准 · 1号磁强仪 自定义电动横滚角
CAL_MAG1_ROT|-1|100|-1||I|传感器校准 · 相对于机体,磁力计1旋转
CAL_MAG1_XCOMP|||0.0|||传感器校准 · 磁力计1X轴油气补偿
CAL_MAG1_XODIAG|||0.0|||传感器校准 · 离对角尺度因数的1 X轴磁强
CAL_MAG1_XOFF|||0.0|gauss||磁力计1的X轴偏移
CAL_MAG1_XSCALE|0.1|3.0|1.0|||传感器校准 · 1 X轴放大系数
CAL_MAG1_YAW|-180|180|0.0|deg||传感器校准 · 1号磁强仪,自定义尤勒·亚乌·安格尔
CAL_MAG1_YCOMP|||0.0|||传感器校准 · 轴心油气补偿1Y磁力计
CAL_MAG1_YODIAG|||0.0|||传感器校准 · 离对角比量因数1 Y轴
CAL_MAG1_YOFF|||0.0|gauss||磁力计1的Y轴偏移
CAL_MAG1_YSCALE|0.1|3.0|1.0|||传感器校准 · 磁力计1 Y轴缩放因数
CAL_MAG1_ZCOMP|||0.0|||传感器校准 · 磁强1Z轴油气补偿
CAL_MAG1_ZODIAG|||0.0|||传感器校准 · 离对角尺度因数1Z轴
CAL_MAG1_ZOFF|||0.0|gauss||磁力计1的Z轴偏移
CAL_MAG1_ZSCALE|0.1|3.0|1.0|||传感器校准 · 磁力1Z轴缩放因数
CAL_MAG2_ID|||0||IR|传感器校准 · 2号磁力计校准装置识别码
CAL_MAG2_PITCH|-180|180|0.0|deg||传感器校准 · 2 磁力计2 自定义 Euler 切入角
CAL_MAG2_PRIO|||-1||I|传感器校准 · 磁力计2优先级
CAL_MAG2_ROLL|-180|180|0.0|deg||传感器校准 · 2 磁力计2 自定义电动横滚角
CAL_MAG2_ROT|-1|100|-1||I|传感器校准 · 相对于机体而言,磁力计2旋转
CAL_MAG2_XCOMP|||0.0|||传感器校准 · 2x轴油气油气补偿
CAL_MAG2_XODIAG|||0.0|||传感器校准 · 离对角比量因数的2 X轴磁力计
CAL_MAG2_XOFF|||0.0|gauss||磁力计2的X轴偏移
CAL_MAG2_XSCALE|0.1|3.0|1.0|||传感器校准 · 磁力计2 X轴缩放因数
CAL_MAG2_YAW|-180|180|0.0|deg||传感器校准 · 2 磁强2 自定义尤勒·亚乌·安格尔
CAL_MAG2_YCOMP|||0.0|||传感器校准 · 磁力计2Y轴油气补偿
CAL_MAG2_YODIAG|||0.0|||传感器校准 · 地平尺度因数以外的Y轴2 磁力计
CAL_MAG2_YOFF|||0.0|gauss||磁力计2的Y轴偏移
CAL_MAG2_YSCALE|0.1|3.0|1.0|||传感器校准 · 磁力计2 Y轴缩放因数
CAL_MAG2_ZCOMP|||0.0|||传感器校准 · 2Z轴油气补偿
CAL_MAG2_ZODIAG|||0.0|||传感器校准 · 磁力计2Z轴离对角尺度因数
CAL_MAG2_ZOFF|||0.0|gauss||磁力计2的Z轴偏移
CAL_MAG2_ZSCALE|0.1|3.0|1.0|||传感器校准 · 磁力计2Z轴缩放因数
CAL_MAG3_ID|||0||IR|传感器校准 · 3号磁力计校准仪 仪表识别
CAL_MAG3_PITCH|-180|180|0.0|deg||传感器校准 · 3号磁力计 自定义 Euler Pitch 角
CAL_MAG3_PRIO|||-1||I|传感器校准 · 磁力计3优先级
CAL_MAG3_ROLL|-180|180|0.0|deg||传感器校准 · 3号磁力计 自定义电动横滚角
CAL_MAG3_ROT|-1|100|-1||I|传感器校准 · 相对于机体,磁力计3旋转
CAL_MAG3_XCOMP|||0.0|||传感器校准 · 磁力计3 X轴油气补偿
CAL_MAG3_XODIAG|||0.0|||传感器校准 · 3 X轴离对角比量因数为3
CAL_MAG3_XOFF|||0.0|gauss||磁力计3的X轴偏移
CAL_MAG3_XSCALE|0.1|3.0|1.0|||传感器校准 · X轴缩放因数 3 磁力计
CAL_MAG3_YAW|-180|180|0.0|deg||传感器校准 · 3号磁强仪,自定义尤勒·亚乌·安格尔
CAL_MAG3_YCOMP|||0.0|||传感器校准 · 3Y轴油气补偿
CAL_MAG3_YODIAG|||0.0|||传感器校准 · 3 Y轴离对角比量因数为3 Y轴
CAL_MAG3_YOFF|||0.0|gauss||磁力计3的Y轴偏移
CAL_MAG3_YSCALE|0.1|3.0|1.0|||传感器校准 · 3 Y轴缩放因数
CAL_MAG3_ZCOMP|||0.0|||传感器校准 · 3Z轴气压油气补偿
CAL_MAG3_ZODIAG|||0.0|||传感器校准 · 3Z轴离对角比量因数为3Z轴
CAL_MAG3_ZOFF|||0.0|gauss||磁力计3的Z轴偏移
CAL_MAG3_ZSCALE|0.1|3.0|1.0|||传感器校准 · 磁力3Z轴缩放因数
CAL_MAG_COMP_TYP|||0||I|传感器校准 · 磁力计补偿的类型
CAL_MAG_SIDES|||63||I|传感器校准 · 仅用于遗留的 QGC 支持
CAM_CAP_DELAY|0.0|100.0|0.0|ms||摄像头的系统延迟
CAM_CAP_EDGE|||0||IB|摄像头抓取边缘
CAM_CAP_FBACK|||Disabled (0)||IB|摄像头捕捉反馈
CAM_CAP_MODE|||0||IB|相机捕捉时间戳模式
CANNODE_BITRATE|20000|1000000|1000000||I|无人机能能搭乘巴士比特速速率
CANNODE_PUB_MBD|||Disabled (0)||IB|启用移动基线数据发布
CANNODE_SUB_MBD|?|1|Disabled (0)||IB|启用移动基线数据订阅
CANNODE_SUB_RTCM|||Disabled (0)||IB|启用 RTCM 订阅
CANNODE_TERM|?|1|Disabled (0)||I|CAN 内置公交车停机
CA_AIRFRAME|||0||I|控制分配 · 机体选择
CA_FAILURE_MODE|||0||I|控制分配 · 机动车故障处理模式
CA_HELI_PITCH_C0|-1|1|-0.05|||控制分配 · 0号位置的共投曲线
CA_HELI_PITCH_C1|-1|1|0.0725|||直升机总距曲线点一
CA_HELI_PITCH_C2|-1|1|0.2|||控制分配 · 2号位置的共投曲线
CA_HELI_PITCH_C3|-1|1|0.325|||控制分配 · 3号阵地的共投曲线
CA_HELI_PITCH_C4|-1|1|0.45|||控制分配 · 4号阵地的共投曲线
CA_HELI_THR_C0|0|1|1|||控制分配 · 0号位置的喉咙曲线
CA_HELI_THR_C1|0|1|1|||控制分配 · 1号位置的喉咙曲线
CA_HELI_THR_C2|0|1|1|||控制分配 · 2号位置的喉咙曲线
CA_HELI_THR_C3|0|1|1|||控制分配 · 3号位置的喉咙曲线
CA_HELI_THR_C4|0|1|1|||控制分配 · 四号位置的喉咙曲线
CA_HELI_YAW_CCW|||Disabled (0)||I|控制分配 · 主转子逆时针旋转
CA_HELI_YAW_CP_O|-2|2|0.0|||控制分配 · 以集体投球为根据,扣除了 亚乌补偿
CA_HELI_YAW_CP_S|-2|2|0.0|||控制分配 · 以集体投球为基础,按比例计算亚湿补偿
CA_HELI_YAW_TH_S|-2|2|0.0|||控制分配 · 以油气为基准的 亚湿补偿规模
CA_METHOD|||2||I|控制分配 · 控制分配方法
CA_R0_SLEW|0|10|0.0|||控制分配 · 车速限制0千米
CA_R10_SLEW|0|10|0.0|||控制分配 · 机动车10球速限值
CA_R11_SLEW|0|10|0.0|||控制分配 · 机动车11点售价限值
CA_R1_SLEW|0|10|0.0|||控制分配 · 车速限制1千米
CA_R2_SLEW|0|10|0.0|||控制分配 · 汽车2千米的费率限制
CA_R3_SLEW|0|10|0.0|||控制分配 · 汽车3千米的电速限制
CA_R4_SLEW|0|10|0.0|||控制分配 · 车速限制为4克
CA_R5_SLEW|0|10|0.0|||控制分配 · 车速限为5千米
CA_R6_SLEW|0|10|0.0|||控制分配 · 车速限制6克
CA_R7_SLEW|0|10|0.0|||控制分配 · 7克车速限值
CA_R8_SLEW|0|10|0.0|||控制分配 · 8克的车速限值
CA_R9_SLEW|0|10|0.0|||控制分配 · 9克车速限制
CA_ROTOR0_AX|-100|100|0.0|||旋翼0 · 推力轴分量 X
CA_ROTOR0_AY|-100|100|0.0|||旋翼0 · 推力轴分量 Y
CA_ROTOR0_AZ|-100|100|-1.0|||旋翼0 · 推力轴分量 Z
CA_ROTOR0_CT|0|100|6.5|||旋翼0 · 推力系数
CA_ROTOR0_KM|-1|1|0.05|||旋翼0 · 反扭矩系数
CA_ROTOR0_PX|-100|100|0.0|m||旋翼0 · 位置分量 X
CA_ROTOR0_PY|-100|100|0.0|m||旋翼0 · 位置分量 Y
CA_ROTOR0_PZ|-100|100|0.0|m||旋翼0 · 位置分量 Z
CA_ROTOR0_TILT|||0||I|旋翼0 · 倾转机构编号
CA_ROTOR10_AX|-100|100|0.0|||旋翼10 · 推力轴分量 X
CA_ROTOR10_AY|-100|100|0.0|||旋翼10 · 推力轴分量 Y
CA_ROTOR10_AZ|-100|100|-1.0|||旋翼10 · 推力轴分量 Z
CA_ROTOR10_CT|0|100|6.5|||旋翼10 · 推力系数
CA_ROTOR10_KM|-1|1|0.05|||旋翼10 · 反扭矩系数
CA_ROTOR10_PX|-100|100|0.0|m||旋翼10 · 位置分量 X
CA_ROTOR10_PY|-100|100|0.0|m||旋翼10 · 位置分量 Y
CA_ROTOR10_PZ|-100|100|0.0|m||旋翼10 · 位置分量 Z
CA_ROTOR10_TILT|||0||I|旋翼10 · 倾转机构编号
CA_ROTOR11_AX|-100|100|0.0|||旋翼11 · 推力轴分量 X
CA_ROTOR11_AY|-100|100|0.0|||旋翼11 · 推力轴分量 Y
CA_ROTOR11_AZ|-100|100|-1.0|||旋翼11 · 推力轴分量 Z
CA_ROTOR11_CT|0|100|6.5|||旋翼11 · 推力系数
CA_ROTOR11_KM|-1|1|0.05|||旋翼11 · 反扭矩系数
CA_ROTOR11_PX|-100|100|0.0|m||旋翼11 · 位置分量 X
CA_ROTOR11_PY|-100|100|0.0|m||旋翼11 · 位置分量 Y
CA_ROTOR11_PZ|-100|100|0.0|m||旋翼11 · 位置分量 Z
CA_ROTOR11_TILT|||0||I|旋翼11 · 倾转机构编号
CA_ROTOR1_AX|-100|100|0.0|||旋翼1 · 推力轴分量 X
CA_ROTOR1_AY|-100|100|0.0|||旋翼1 · 推力轴分量 Y
CA_ROTOR1_AZ|-100|100|-1.0|||旋翼1 · 推力轴分量 Z
CA_ROTOR1_CT|0|100|6.5|||旋翼1 · 推力系数
CA_ROTOR1_KM|-1|1|0.05|||旋翼1 · 反扭矩系数
CA_ROTOR1_PX|-100|100|0.0|m||旋翼1 · 位置分量 X
CA_ROTOR1_PY|-100|100|0.0|m||旋翼1 · 位置分量 Y
CA_ROTOR1_PZ|-100|100|0.0|m||旋翼1 · 位置分量 Z
CA_ROTOR1_TILT|||0||I|旋翼1 · 倾转机构编号
CA_ROTOR2_AX|-100|100|0.0|||旋翼2 · 推力轴分量 X
CA_ROTOR2_AY|-100|100|0.0|||旋翼2 · 推力轴分量 Y
CA_ROTOR2_AZ|-100|100|-1.0|||旋翼2 · 推力轴分量 Z
CA_ROTOR2_CT|0|100|6.5|||旋翼2 · 推力系数
CA_ROTOR2_KM|-1|1|0.05|||旋翼2 · 反扭矩系数
CA_ROTOR2_PX|-100|100|0.0|m||旋翼2 · 位置分量 X
CA_ROTOR2_PY|-100|100|0.0|m||旋翼2 · 位置分量 Y
CA_ROTOR2_PZ|-100|100|0.0|m||旋翼2 · 位置分量 Z
CA_ROTOR2_TILT|||0||I|旋翼2 · 倾转机构编号
CA_ROTOR3_AX|-100|100|0.0|||旋翼3 · 推力轴分量 X
CA_ROTOR3_AY|-100|100|0.0|||旋翼3 · 推力轴分量 Y
CA_ROTOR3_AZ|-100|100|-1.0|||旋翼3 · 推力轴分量 Z
CA_ROTOR3_CT|0|100|6.5|||旋翼3 · 推力系数
CA_ROTOR3_KM|-1|1|0.05|||旋翼3 · 反扭矩系数
CA_ROTOR3_PX|-100|100|0.0|m||旋翼3 · 位置分量 X
CA_ROTOR3_PY|-100|100|0.0|m||旋翼3 · 位置分量 Y
CA_ROTOR3_PZ|-100|100|0.0|m||旋翼3 · 位置分量 Z
CA_ROTOR3_TILT|||0||I|旋翼3 · 倾转机构编号
CA_ROTOR4_AX|-100|100|0.0|||旋翼4 · 推力轴分量 X
CA_ROTOR4_AY|-100|100|0.0|||旋翼4 · 推力轴分量 Y
CA_ROTOR4_AZ|-100|100|-1.0|||旋翼4 · 推力轴分量 Z
CA_ROTOR4_CT|0|100|6.5|||旋翼4 · 推力系数
CA_ROTOR4_KM|-1|1|0.05|||旋翼4 · 反扭矩系数
CA_ROTOR4_PX|-100|100|0.0|m||旋翼4 · 位置分量 X
CA_ROTOR4_PY|-100|100|0.0|m||旋翼4 · 位置分量 Y
CA_ROTOR4_PZ|-100|100|0.0|m||旋翼4 · 位置分量 Z
CA_ROTOR4_TILT|||0||I|旋翼4 · 倾转机构编号
CA_ROTOR5_AX|-100|100|0.0|||旋翼5 · 推力轴分量 X
CA_ROTOR5_AY|-100|100|0.0|||旋翼5 · 推力轴分量 Y
CA_ROTOR5_AZ|-100|100|-1.0|||旋翼5 · 推力轴分量 Z
CA_ROTOR5_CT|0|100|6.5|||旋翼5 · 推力系数
CA_ROTOR5_KM|-1|1|0.05|||旋翼5 · 反扭矩系数
CA_ROTOR5_PX|-100|100|0.0|m||旋翼5 · 位置分量 X
CA_ROTOR5_PY|-100|100|0.0|m||旋翼5 · 位置分量 Y
CA_ROTOR5_PZ|-100|100|0.0|m||旋翼5 · 位置分量 Z
CA_ROTOR5_TILT|||0||I|旋翼5 · 倾转机构编号
CA_ROTOR6_AX|-100|100|0.0|||旋翼6 · 推力轴分量 X
CA_ROTOR6_AY|-100|100|0.0|||旋翼6 · 推力轴分量 Y
CA_ROTOR6_AZ|-100|100|-1.0|||旋翼6 · 推力轴分量 Z
CA_ROTOR6_CT|0|100|6.5|||旋翼6 · 推力系数
CA_ROTOR6_KM|-1|1|0.05|||旋翼6 · 反扭矩系数
CA_ROTOR6_PX|-100|100|0.0|m||旋翼6 · 位置分量 X
CA_ROTOR6_PY|-100|100|0.0|m||旋翼6 · 位置分量 Y
CA_ROTOR6_PZ|-100|100|0.0|m||旋翼6 · 位置分量 Z
CA_ROTOR6_TILT|||0||I|旋翼6 · 倾转机构编号
CA_ROTOR7_AX|-100|100|0.0|||旋翼7 · 推力轴分量 X
CA_ROTOR7_AY|-100|100|0.0|||旋翼7 · 推力轴分量 Y
CA_ROTOR7_AZ|-100|100|-1.0|||旋翼7 · 推力轴分量 Z
CA_ROTOR7_CT|0|100|6.5|||旋翼7 · 推力系数
CA_ROTOR7_KM|-1|1|0.05|||旋翼7 · 反扭矩系数
CA_ROTOR7_PX|-100|100|0.0|m||旋翼7 · 位置分量 X
CA_ROTOR7_PY|-100|100|0.0|m||旋翼7 · 位置分量 Y
CA_ROTOR7_PZ|-100|100|0.0|m||旋翼7 · 位置分量 Z
CA_ROTOR7_TILT|||0||I|旋翼7 · 倾转机构编号
CA_ROTOR8_AX|-100|100|0.0|||旋翼8 · 推力轴分量 X
CA_ROTOR8_AY|-100|100|0.0|||旋翼8 · 推力轴分量 Y
CA_ROTOR8_AZ|-100|100|-1.0|||旋翼8 · 推力轴分量 Z
CA_ROTOR8_CT|0|100|6.5|||旋翼8 · 推力系数
CA_ROTOR8_KM|-1|1|0.05|||旋翼8 · 反扭矩系数
CA_ROTOR8_PX|-100|100|0.0|m||旋翼8 · 位置分量 X
CA_ROTOR8_PY|-100|100|0.0|m||旋翼8 · 位置分量 Y
CA_ROTOR8_PZ|-100|100|0.0|m||旋翼8 · 位置分量 Z
CA_ROTOR8_TILT|||0||I|旋翼8 · 倾转机构编号
CA_ROTOR9_AX|-100|100|0.0|||旋翼9 · 推力轴分量 X
CA_ROTOR9_AY|-100|100|0.0|||旋翼9 · 推力轴分量 Y
CA_ROTOR9_AZ|-100|100|-1.0|||旋翼9 · 推力轴分量 Z
CA_ROTOR9_CT|0|100|6.5|||旋翼9 · 推力系数
CA_ROTOR9_KM|-1|1|0.05|||旋翼9 · 反扭矩系数
CA_ROTOR9_PX|-100|100|0.0|m||旋翼9 · 位置分量 X
CA_ROTOR9_PY|-100|100|0.0|m||旋翼9 · 位置分量 Y
CA_ROTOR9_PZ|-100|100|0.0|m||旋翼9 · 位置分量 Z
CA_ROTOR9_TILT|||0||I|旋翼9 · 倾转机构编号
CA_ROTOR_COUNT|||0||I|控制分配 · 转子总数
CA_R_REV|0|4095|0||I|控制分配 · 双向/可更新发动机
CA_SP0_ANG0|0|360|0|deg||控制分配 · 洗碗盘Servo 0的角
CA_SP0_ANG1|0|360|140|deg||控制分配 · 洗洗板1号鱼叉的角
CA_SP0_ANG2|0|360|220|deg||控制分配 · 洗碗板Servo 2 的角
CA_SP0_ANG3|0|360|0|deg||控制分配 · 洗碗板Servo 3的角
CA_SP0_ARM_L0|0|10|1.0|||控制分配 · 排成一排 排成一排 洗碗盘 沙伏0
CA_SP0_ARM_L1|0|10|1.0|||倾斜盘舵机一相对臂长
CA_SP0_ARM_L2|0|10|1.0|||控制分配 · 排成一排,排成二号
CA_SP0_ARM_L3|0|10|1.0|||控制分配 · 排成三号排成一排
CA_SP0_COUNT|||3||I|控制分配 · 洗碗板服务器的数量
CA_SV0_SLEW|0|10|0.0|||控制分配 · 限速0千米
CA_SV1_SLEW|0|10|0.0|||控制分配 · 标准1千人
CA_SV2_SLEW|0|10|0.0|||控制分配 · 标准2千米的费率限值
CA_SV3_SLEW|0|10|0.0|||控制分配 · 3千米的电速限制
CA_SV4_SLEW|0|10|0.0|||控制分配 · 4千米电压限制
CA_SV5_SLEW|0|10|0.0|||控制分配 · 5千米的费率限值
CA_SV6_SLEW|0|10|0.0|||控制分配 · 6千米的费率限制
CA_SV7_SLEW|0|10|0.0|||控制分配 · 7千米的电速限值
CA_SV_CS0_FLAP|-1.0|1.0|0|||控制分配 · 控制表面0配置为扇形
CA_SV_CS0_SPOIL|-1.0|1.0|0|||控制分配 · 控制地面0配置作为搅拌器
CA_SV_CS0_TRIM|-1.0|1.0|0.0|||控制分配 · 控制表面0 整形
CA_SV_CS0_TRQ_P|||0.0|||控制分配 · 控制表面0 推进器缩放
CA_SV_CS0_TRQ_R|||0.0|||控制分配 · 控制表面0横滚压缩放
CA_SV_CS0_TRQ_Y|||0.0|||控制分配 · 控制表面 0 亚乌 色力缩放
CA_SV_CS0_TYPE|||0||I|控制分配 · 控制表面0型
CA_SV_CS1_FLAP|-1.0|1.0|0|||控制分配 · 控制地面1配置为扇形
CA_SV_CS1_SPOIL|-1.0|1.0|0|||控制分配 · 控制地面1配置作为搅拌器
CA_SV_CS1_TRIM|-1.0|1.0|0.0|||控制分配 · 控制地面1重
CA_SV_CS1_TRQ_P|||0.0|||控制分配 · 控制表面1 推进式叉缩放
CA_SV_CS1_TRQ_R|||0.0|||控制分配 · 控制表面 1 卷压缩放
CA_SV_CS1_TRQ_Y|||0.0|||控制分配 · 控制表面1 亚湿压压缩放
CA_SV_CS1_TYPE|||0||I|控制分配 · 控制地面1型
CA_SV_CS2_FLAP|-1.0|1.0|0|||控制分配 · 控制地面2配置为平方形
CA_SV_CS2_SPOIL|-1.0|1.0|0|||控制分配 · 控制地面2配置作为搅拌器
CA_SV_CS2_TRIM|-1.0|1.0|0.0|||控制分配 · 控制地面2重修
CA_SV_CS2_TRQ_P|||0.0|||控制分配 · 控制地面2号 推进器
CA_SV_CS2_TRQ_R|||0.0|||控制分配 · 控制表2横滚扭力缩放
CA_SV_CS2_TRQ_Y|||0.0|||控制分配 · 控制表面2 亚乌色压缩放
CA_SV_CS2_TYPE|||0||I|控制分配 · 控制表层2型
CA_SV_CS3_FLAP|-1.0|1.0|0|||控制分配 · 控制地面3配置为平方形
CA_SV_CS3_SPOIL|-1.0|1.0|0|||控制分配 · 控制地面3配置作为搅拌器
CA_SV_CS3_TRIM|-1.0|1.0|0.0|||控制分配 · 控制表面3 3 修整
CA_SV_CS3_TRQ_P|||0.0|||控制分配 · 控制表面3 推进器缩放
CA_SV_CS3_TRQ_R|||0.0|||控制分配 · 控制表面3横滚电压缩放
CA_SV_CS3_TRQ_Y|||0.0|||控制分配 · 控制表面3 电线托缩放
CA_SV_CS3_TYPE|||0||I|控制分配 · 控制表面3型
CA_SV_CS4_FLAP|-1.0|1.0|0|||控制分配 · 控制地面4配置为平方形
CA_SV_CS4_SPOIL|-1.0|1.0|0|||控制分配 · 控制地面4配置作为搅拌器
CA_SV_CS4_TRIM|-1.0|1.0|0.0|||控制分配 · 控制地面4 修整
CA_SV_CS4_TRQ_P|||0.0|||控制分配 · 控制地面4号 推进器
CA_SV_CS4_TRQ_R|||0.0|||控制分配 · 控制地面4横滚反压缩放
CA_SV_CS4_TRQ_Y|||0.0|||控制分配 · 控制表面4 亚乌色色力缩放
CA_SV_CS4_TYPE|||0||I|控制分配 · 控制地面4型
CA_SV_CS5_FLAP|-1.0|1.0|0|||控制分配 · 控制地面5配置为平方形
CA_SV_CS5_SPOIL|-1.0|1.0|0|||控制分配 · 控制地面5配置作为搅拌器
CA_SV_CS5_TRIM|-1.0|1.0|0.0|||控制分配 · 控制地面5 修整
CA_SV_CS5_TRQ_P|||0.0|||控制分配 · 控制表面5 号阵形叉缩放
CA_SV_CS5_TRQ_R|||0.0|||控制分配 · 控制表面5横滚反压缩放
CA_SV_CS5_TRQ_Y|||0.0|||控制分配 · 控制表面5 亚乌托盘缩放
CA_SV_CS5_TYPE|||0||I|控制分配 · 控制表面5型
CA_SV_CS6_FLAP|-1.0|1.0|0|||控制分配 · 控制地面6配置为平方形
CA_SV_CS6_SPOIL|-1.0|1.0|0|||控制分配 · 控制地面6配置作为搅拌器
CA_SV_CS6_TRIM|-1.0|1.0|0.0|||控制分配 · 控制表面6 修整
CA_SV_CS6_TRQ_P|||0.0|||控制分配 · 控制表面6 推进式叉缩放
CA_SV_CS6_TRQ_R|||0.0|||控制分配 · 控制表面6横滚反压缩放
CA_SV_CS6_TRQ_Y|||0.0|||控制分配 · 控制表面6 亚乌托盘缩放
CA_SV_CS6_TYPE|||0||I|控制分配 · 控制表面6型
CA_SV_CS7_FLAP|-1.0|1.0|0|||控制分配 · 控制表面7配置为平方形
CA_SV_CS7_SPOIL|-1.0|1.0|0|||控制分配 · 控制地面7配置作为搅拌器
CA_SV_CS7_TRIM|-1.0|1.0|0.0|||控制分配 · 控制表面7 修整
CA_SV_CS7_TRQ_P|||0.0|||控制分配 · 控制表面7 推进式扭力缩放
CA_SV_CS7_TRQ_R|||0.0|||控制分配 · 控制表面7横滚反压缩放
CA_SV_CS7_TRQ_Y|||0.0|||控制分配 · 控制表面7 亚乌色色力缩放
CA_SV_CS7_TYPE|||0||I|控制分配 · 控制表面7型
CA_SV_CS_COUNT|||0||I|控制分配 · 控制表面总数
CA_SV_TL0_CT|||1||I|控制分配 · 倾斜 0 用于控制
CA_SV_TL0_MAXA|-90.0|90.0|90.0|deg||控制分配 · 最大点为 谢尔沃 0 倾角角
CA_SV_TL0_MINA|-90.0|90.0|0.0|deg||控制分配 · 最低点是斜点 谢尔沃0 斜点角
CA_SV_TL0_TD|0|359|0||I|倾转舵机0转动方向
CA_SV_TL1_CT|||1||I|控制分配 · 斜体1用于控制
CA_SV_TL1_MAXA|-90.0|90.0|90.0|deg||控制分配 · 最大点为 谢尔沃 1 倾角角
CA_SV_TL1_MINA|-90.0|90.0|0.0|deg||控制分配 · 最低点是一尖角
CA_SV_TL1_TD|0|359|0||I|倾转舵机1转动方向
CA_SV_TL2_CT|||1||I|控制分配 · 倾斜 2 用于控制
CA_SV_TL2_MAXA|-90.0|90.0|90.0|deg||控制分配 · 最大点为 谢尔沃 2 倾角角
CA_SV_TL2_MINA|-90.0|90.0|0.0|deg||控制分配 · 最低限度是斜的Servo 2 斜角角
CA_SV_TL2_TD|0|359|0||I|倾转舵机2转动方向
CA_SV_TL3_CT|||1||I|控制分配 · 斜体 3 用于控制
CA_SV_TL3_MAXA|-90.0|90.0|90.0|deg||控制分配 · 最大点为 倾斜 谢尔沃 3 倾角
CA_SV_TL3_MINA|-90.0|90.0|0.0|deg||控制分配 · 最低点是三度角
CA_SV_TL3_TD|0|359|0||I|倾转舵机3转动方向
CA_SV_TL_COUNT|||0||I|控制分配 · 蒂尔特·塞尔沃斯的总数
CBRK_BUZZER|0|782097|0||IB|断路器 禁用铃声
CBRK_FLIGHTTERM|0|121212|121212||IB|飞行终止的断路器
CBRK_IO_SAFETY|0|22027|22027||I|用于IO安全的断路器
CBRK_SUPPLY_CHK|0|894281|0||I|电源检查的断路器
CBRK_USB_CHK|0|197848|197848||I|连接检查的断路器
CBRK_VTOLARMING|0|159753|0||I|固定翼模式检查中启动的断路器
COM_ACT_FAIL_ACT|0|3|0||I|飞行状态管理 · 设定启动器故障安全模式
COM_ARMABLE|||Enabled (1)||I|飞行状态管理 · 允许武装的旗帜
COM_ARM_AUTH_ID|||10||I|飞行状态管理 · 武器授权系统ID
COM_ARM_AUTH_MET|||0||I|飞行状态管理 · 武器授权方法
COM_ARM_AUTH_REQ|||Disabled (0)||I|飞行状态管理 · 要求武装授权 武装
COM_ARM_AUTH_TO|||1|s||飞行状态管理 · 授权暂停
COM_ARM_BAT_MIN|0|0.9|0.|norm||飞行状态管理 · 最低电池容量,用于武装
COM_ARM_CHK_ESCS|||Disabled (0)||I|飞行状态管理 · 允许检查报告遥测的ESC系统
COM_ARM_EKF_HGT|0.1|1.0|1.0|||飞行状态管理 · EKF最高高度创新测试速率,允许武装
COM_ARM_EKF_POS|0.1|1.0|0.5|||飞行状态管理 · EKF最大位置创新测试速率,允许武装
COM_ARM_EKF_VEL|0.1|1.0|0.5|||飞行状态管理 · EKF 最大速度创新试验速率,允许武装
COM_ARM_EKF_YAW|0.1|1.0|0.5|||飞行状态管理 · EKF 亚乌最大创新测试速率,允许武器装备
COM_ARM_HFLT_CHK|||Enabled (1)||I|飞行状态管理 · 启用FMU SD卡硬故障检测检查
COM_ARM_IMU_ACC|0.1|1.0|0.7|m/s^2||飞行状态管理 · 允许武装的IMU单位之间最大加速度计不一致
COM_ARM_IMU_GYR|0.02|0.3|0.25|rad/s||飞行状态管理 · 允许武装的铁合金单位之间最大陀螺仪的频率不一致
COM_ARM_MAG_ANG|3|180|60|deg|I|飞行状态管理 · 允许武装的单位之间最大磁场不兼容
COM_ARM_MAG_STR|||2||I|飞行状态管理 · 启动磁力飞行前检查
COM_ARM_MIS_REQ|||Disabled (0)||I|飞行状态管理 · 需要有效的任务来武装
COM_ARM_ODID|||0||I|飞行状态管理 · 启用无人机识别系统检测和健康检查
COM_ARM_SDCARD|||1||I|飞行状态管理 · 启用FMUSD卡检测检查
COM_ARM_SWISBTN|||Disabled (0)||I|飞行状态管理 · 手臂开关是一个瞬间按钮
COM_ARM_WO_GPS|||1||I|飞行状态管理 · 允许无全球定位系统的装备
COM_CPU_MAX|-1|100|95.0|%||飞行状态管理 · 最大允许 CPU 负载仍可保持手臂
COM_DISARM_LAND|||2.0|s||飞行状态管理 · 着陆后自动锁定暂停
COM_DISARM_MAN|||Enabled (1)||I|飞行状态管理 · 允许用人工推进模式在多台复印机上通过开关/棍/按钮解除引信
COM_DISARM_PRFLT|||10.0|s||飞行状态管理 · 如果不起飞,自动解除武器暂停
COM_DL_LOSS_T|5|300|10|s|I|飞行状态管理 · GSS 连接损失时间阈值
COM_FAIL_ACT_T|0.0|25.0|5.|s||飞行状态管理 · 故障安全条件触发和故障安全反应之间发生延误
COM_FLIGHT_UUID|0|?|0||I|飞行唯一编号
COM_FLTMODE1|||-1||I|飞行状态管理 · 模式1 时段1
COM_FLTMODE2|||-1||I|飞行状态管理 · 模式 情况 插口2
COM_FLTMODE3|||-1||I|飞行状态管理 · 模式3 3 位
COM_FLTMODE4|||-1||I|飞行状态管理 · 模式4 4 时段
COM_FLTMODE5|||-1||I|飞行状态管理 · 模式5 5 位
COM_FLTMODE6|||-1||I|飞行状态管理 · 模式6 模式6 档6
COM_FLTT_LOW_ACT|||3||I|飞行状态管理 · 飞行时间短于故障保险
COM_FLT_PROFILE|||0||I|飞行状态管理 · 用户飞行概况
COM_FLT_TIME_MAX|-1|?|-1|s|I|飞行状态管理 · 飞行时间最长允许飞行时间
COM_FORCE_SAFETY|||Disabled (0)||I|飞行状态管理 · 启用安全力
COM_HLDL_LOSS_T|60|3600|120|s|I|飞行状态管理 · 数据链接损失的高度延迟时间阈值
COM_HLDL_REG_T|0|60|0|s|I|飞行状态管理 · 高纬度数据链接重现时间门槛值
COM_HOME_EN|||Enabled (1)||IB|飞行状态管理 · 启用主控位置
COM_HOME_IN_AIR|||Disabled (0)||I|飞行状态管理 · 允许在起飞后设置主控位置
COM_IMB_PROP_ACT|||0||I|飞行状态管理 · 螺旋桨失灵模式不平衡
COM_KILL_DISARM|0.0|30.0|5.0|s||飞行状态管理 · 使用断开开关时解除的超时值
COM_LKDOWN_TKO|-1.0|5.0|3.0|s||飞行状态管理 · 起飞后检测失败的超时
COM_LOW_BAT_ACT|||0||I|飞行状态管理 · 电池失能安全模式
COM_MODE0_HASH|||0||I|飞行状态管理 · 外部模式识别符号 0
COM_MODE1_HASH|||0||I|飞行状态管理 · 外部模式标识符 1
COM_MODE2_HASH|||0||I|飞行状态管理 · 外部模式标识符 2
COM_MODE3_HASH|||0||I|飞行状态管理 · 外部模式识别符3
COM_MODE4_HASH|||0||I|飞行状态管理 · 外部模式识别符 4
COM_MODE5_HASH|||0||I|飞行状态管理 · 外部模式识别符 5
COM_MODE6_HASH|||0||I|飞行状态管理 · 外部模式标识符 6
COM_MODE7_HASH|||0||I|飞行状态管理 · 外部模式识别码7
COM_MOT_TEST_EN|||Enabled (1)||I|飞行状态管理 · 启用启动启动器测试
COM_OBC_LOSS_T|0|60|5.0|s||飞行状态管理 · 等待机载计算机连接丢失后等待时间,然后发出损失连接警告
COM_OBL_RC_ACT|||0||I|飞行状态管理 · 启动机舱失灵安全模式
COM_OBS_AVOID|||Disabled (0)||I|飞行状态管理 · 旗帜,以便避免障碍
COM_OF_LOSS_T|0|60|1.0|s||飞行状态管理 · 等待离机连接丢失后触发离机失灵动作
COM_PARACHUTE|||Disabled (0)||I|飞行状态管理 · 需要健康的MAVLink降落伞系统
COM_POSCTL_NAVL|||0||I|飞行状态管理 · 定位控制导航损失反应
COM_POS_FS_DELAY|1|100|1|s|I|飞行状态管理 · 失去位置 故障安全启动延迟
COM_POS_FS_EPH|-1|400|5.|m||飞行状态管理 · 水平位置错误阈值
COM_POS_LOW_EPH|-1|1000|-1.0|m||飞行状态管理 · RTL的EPH阈值
COM_POWER_COUNT|0|4|1||I|飞行状态管理 · 多余电源模块的所需数量
COM_PREARM_MODE|||0||I|飞行状态管理 · 进入前武装模式的条件
COM_QC_ACT|||0||I|飞行状态管理 · 以 quodchute 后设置命令
COM_RCL_EXCEPT|0|31|0||I|飞行状态管理 · RC损失的例外
COM_RC_ARM_HYST|100|1500|1000|ms|I|飞行状态管理 · RC输入手臂/解除命令持续时间
COM_RC_IN_MODE|0|4|3||I|飞行状态管理 · RC控制输入模式
COM_RC_LOSS_T|0|35|0.5|s||飞行状态管理 · 人工控制损失超时
COM_RC_OVERRIDE|0|3|1||I|飞行状态管理 · 启用 RC 棒取代自动和/或离机模式
COM_RC_STICK_OV|5|80|30.0|%||飞行状态管理 · RC 杆盖盖阈值
COM_SPOOLUP_TIME|0|30|1.0|s||飞行状态管理 · 武装和进一步航行之间被迫拖延
COM_TAKEOFF_ACT|||0||I|飞行状态管理 · 接受TakeOFF后的行动
COM_THROW_EN|||Disabled (0)||I|飞行状态管理 · 启用启动投影程序
COM_THROW_SPEED|0|?|5|m/s||飞行状态管理 · 投球开始的最低速度
COM_VEL_FS_EVH|0|?|1.|m/s||飞行状态管理 · 水平速度错误阈值
COM_WIND_MAX|-1|?|-1.|m/s||飞行状态管理 · 高风速故障安全临界线
COM_WIND_MAX_ACT|||0||I|飞行状态管理 · 高风安全模式
COM_WIND_WARN|-1|?|-1.|m/s||飞行状态管理 · 风速警告临界值
CP_DELAY|0|1|0.4|s||平均延迟距离传感器消息, 以及跟踪位置控制器的延迟
CP_DIST|-1|15|-1.0|m||车辆应保持最低距离,以保持所有障碍物
CP_GO_NO_DATA|||Disabled (0)||I|布尔, 以便向没有传感器数据的方向移动( 外边的视野)
CP_GUIDE_ANG|0|90|30.|deg||从碰撞预防算法可以用来设定的定点向左/右角倾斜
CYPHAL_BAUD|20000|1000000|1000000|bit/s|IB|UAVCAN/CANv1 公共汽车比特速率
CYPHAL_ENABLE|||Enabled (1)||IB|催眠
CYPHAL_ID|-1|125|1||IB|催眠节点识别码
DSHOT_3D_DEAD_H|1000|1999|1000||I|3D死亡带高
DSHOT_3D_DEAD_L|0|1000|1000||I|3D死亡带低空
DSHOT_3D_ENABLE|||Disabled (0)||I|使用 DShot 和合适的混音器时允许 3d 模式
DSHOT_MIN|0|1|0.055|%||最低DSOT汽车输出
DSHOT_TEL_CFG|||0||IB|DSHot 驱动程序序列配置
EKF2_ABIAS_INIT|0.0|0.5|0.2|m/s^2||状态估计2 · 1西格玛IMU加速度计开关偏差
EKF2_ABL_ACCLIM|20.0|200.0|25.0|m/s^2||状态估计2 · 最大IMU accel 值,允许IMU 学习偏向性
EKF2_ABL_GYRLIM|2.0|20.0|3.0|rad/s||状态估计2 · 最大 IMU 陀螺度率,允许IMU 学习偏向
EKF2_ABL_LIM|0.0|0.8|0.4|m/s^2||状态估计2 · 加速度计偏差学习极限
EKF2_ABL_TAU|0.1|1.0|0.5|s||状态估计2 · 加速度和角速率量检查所使用的时间常数用于抑制 accel 偏差
EKF2_ACC_B_NOISE|0.0|0.01|0.003|m/s^3||状态估计2 · IMU加速度计偏差预测的工艺噪音
EKF2_ACC_NOISE|0.01|1.0|0.35|m/s^2||状态估计2 · 用于共变预测的加速度计噪音
EKF2_AGP_CTRL|0|3|1||I|状态估计2 · Aux全球定位传感器协助
EKF2_AGP_DELAY|0|300|0|ms||状态估计2 · 相对于IMU测量,全球测位估计值延迟
EKF2_AGP_GATE|1.0|?|3.0|SD||状态估计2 · 用于 aux 全方位聚变的门大小
EKF2_AGP_NOISE|0.01|?|0.9|m||状态估计2 · 用于降低或替换未证明的轴全球位置观测的测量噪音
EKF2_ANGERR_INIT|0.0|0.5|0.1|rad||状态估计2 · 1 - igma倾斜角在重力矢量对齐后不确定
EKF2_ARSP_THR|0.0|?|0.0|m/s||状态估计2 · 气速聚变临界点
EKF2_ASPD_MAX|5.0|50.0|20.0|m/s||状态估计2 · 用于纠正巴罗位置误差效应的单个轴的飞行速度上限
EKF2_ASP_DELAY|0|300|100|ms||状态估计2 · 相对于IMU测量而言,速度测量延迟
EKF2_AVEL_DELAY|0|300|5|ms||状态估计2 · 相对于IMU测量而言,辅助性速度估计(例如着陆目标)延迟
EKF2_BARO_CTRL|||Enabled (1)||I|状态估计2 · 光度感应器高度助推
EKF2_BARO_DELAY|0|300|0|ms||状态估计2 · 相对于IMU测量而言,测量的晴雨表延迟
EKF2_BARO_GATE|1.0|?|5.0|SD||状态估计2 · 用于测量和全球定位系统高度聚变的门尺寸
EKF2_BARO_NOISE|0.01|15.0|3.5|m||状态估计2 · 测量温度高度的噪音
EKF2_BCOEF_X|0.0|200.0|100.0|kg/m^2||状态估计2 · 多旋风估计所用的X轴弹道系数
EKF2_BCOEF_Y|0.0|200.0|100.0|kg/m^2||状态估计2 · 多旋风估计所用的Y轴弹道系数
EKF2_BETA_GATE|1.0|?|5.0|SD||状态估计2 · 合成侧侧唇聚变的门大小
EKF2_BETA_NOISE|0.1|1.0|0.3|m/s||状态估计2 · 合成侧侧核聚变的噪音
EKF2_DECL_TYPE|0|3|3||I|状态估计2 · 磁脱光的整数位比特玛斯控制处理
EKF2_DELAY_MAX|0|1000|200|ms||状态估计2 · 所有辅助传感器的最大延迟时间
EKF2_DRAG_CTRL|||Disabled (0)||I|状态估计2 · 多色度风估计选择
EKF2_DRAG_NOISE|0.5|10.0|2.5|(m/s^2)^2||状态估计2 · 多色调特定拖力模型所使用的具体拖动力观测噪音差异
EKF2_EAS_NOISE|0.5|5.0|1.4|m/s||状态估计2 · 测量气速聚变的噪音
EKF2_EN|||Enabled (1)||I|状态估计2 · EKF2 启动
EKF2_EVA_NOISE|0.05|?|0.1|rad||状态估计2 · 用于降低或取代不确定性i的视觉角度观测测量噪音
EKF2_EVP_GATE|1.0|?|5.0|SD||状态估计2 · 视网膜位置聚变的门大小
EKF2_EVP_NOISE|0.01|?|0.1|m||状态估计2 · 用于降低或取代不确定因素的视线定位观测的测量噪音
EKF2_EVV_GATE|1.0|?|3.0|SD||状态估计2 · 视距速度估计聚变的门大小
EKF2_EVV_NOISE|0.01|?|0.1|m/s||状态估计2 · 用于降低或取代不确定因素的视距速度观测测量噪音
EKF2_EV_CTRL|0|15|15||I|状态估计2 · 外部视觉感应器协助
EKF2_EV_DELAY|0|300|0|ms||状态估计2 · 相对于IMU测量而言,视觉定位估计值的延迟
EKF2_EV_NOISE_MD|||0||I|状态估计2 · 外部视线噪音模式
EKF2_EV_POS_X|||0.0|m||状态估计2 · 身体架形六传感器联络点的X位置(前方轴,与车辆的原轴相对)
EKF2_EV_POS_Y|||0.0|m||状态估计2 · 身体架上六传感器焦点Y位置(与车辆 ce 相对的原轴为右轴)
EKF2_EV_POS_Z|||0.0|m||状态估计2 · 人体架设六传感器焦点点的Z位置(与车辆底端相对的原轴和原轴)
EKF2_EV_QMIN|0|100|0||I|状态估计2 · 外部愿景最低质量(可选择)
EKF2_FUSE_BETA|||Disabled (0)||I|状态估计2 · 启用合成侧侧核聚变
EKF2_GBIAS_INIT|0.0|0.2|0.1|rad/s||状态估计2 · 1-西格玛 IMU 陀螺仪开关偏向
EKF2_GND_EFF_DZ|0.0|10.0|4.0|m||状态估计2 · 胸罩死亡区 高度聚变范围
EKF2_GND_MAX_HGT|0.0|5.0|0.5|m||状态估计2 · 地面效应区地面高度高于地面
EKF2_GPS_CHECK|0|511|245||I|状态估计2 · 整数比特马克控制全球定位系统检查
EKF2_GPS_CTRL|0|15|7||I|状态估计2 · 全球导航卫星系统传感器辅助
EKF2_GPS_DELAY|0|300|110|ms||状态估计2 · 相对于IMU测量,全球定位系统测量延迟
EKF2_GPS_POS_X|||0.0|m||状态估计2 · 横向分量
EKF2_GPS_POS_Y|||0.0|m||状态估计2 · 物体架上全球定位系统天线的Y位置(与车辆重心相对的原轴为右轴
EKF2_GPS_POS_Z|||0.0|m||状态估计2 · 物体架子(与格拉车中心相对的原产地下轴)的全球定位系统天线Z位置
EKF2_GPS_P_GATE|1.0|?|5.0|SD||状态估计2 · 导航卫星系统位置聚变的门大小
EKF2_GPS_P_NOISE|0.01|10.0|0.5|m||状态估计2 · 全球导航卫星系统位置的测量噪音
EKF2_GPS_V_GATE|1.0|?|5.0|SD||状态估计2 · 导航卫星系统速度聚变的门尺寸
EKF2_GPS_V_NOISE|0.01|5.0|0.3|m/s||状态估计2 · 全球导航卫星系统速度的测量噪音
EKF2_GRAV_NOISE|0.1|10.0|1.0|g0||状态估计2 · 用于重力观测的加速度计测量噪音
EKF2_GSF_TAS|0.0|100.0|15.0|m/s||状态估计2 · EKF-GSF AHRS计算中使用的真气速默认值
EKF2_GYR_B_LIM|0.0|0.4|0.15|rad/s||状态估计2 · 性别偏见学习限度
EKF2_GYR_B_NOISE|0.0|0.01|0.001|rad/s^2||状态估计2 · 用于对环流热陀螺仪偏差预测的超速陀螺仪的工艺噪音
EKF2_GYR_NOISE|0.0001|0.1|0.015|rad/s||状态估计2 · 用于共变预测的热陀螺噪声
EKF2_HDG_GATE|1.0|?|2.6|SD||状态估计2 · 用于定向聚变的门大小
EKF2_HEAD_NOISE|0.01|1.0|0.3|rad||状态估计2 · 测量磁性导向聚变的噪音
EKF2_HGT_REF|||1||I|状态估计2 · 确定EKF使用的高度数据的参考源
EKF2_IMU_CTRL|0|7|7||I|状态估计2 · IMU控制系统
EKF2_IMU_POS_X|||0.0|m||状态估计2 · 身框内铁合金的X位置(前轴与车辆重心相对的原轴)
EKF2_IMU_POS_Y|||0.0|m||状态估计2 · 体身框架的IMU Y位置(与车辆重力中心相对的原体右轴)
EKF2_IMU_POS_Z|||0.0|m||状态估计2 · 内聚物在体框中的Z位置(与车辆重力中心相对的原产地为下轴)
EKF2_MAG_ACCLIM|0.0|5.0|0.5|m/s^2||状态估计2 · 用于进行可观察性检查的横向加速度阈值
EKF2_MAG_B_NOISE|0.0|0.1|0.0001|gauss/s||状态估计2 · 人体磁场预测过程的噪音
EKF2_MAG_CHECK|0|7|1||I|状态估计2 · 磁场强度测试选择
EKF2_MAG_CHK_INC|0.0|90.0|20.0|deg||状态估计2 · 磁场倾角检查容忍度
EKF2_MAG_CHK_STR|0.0|1.0|0.2|gauss||状态估计2 · 磁场强度测试耐受度
EKF2_MAG_DECL|||0|deg||状态估计2 · 磁脱光
EKF2_MAG_DELAY|0|300|0|ms||状态估计2 · 相对于IMU测量而言,磁力计测量延迟
EKF2_MAG_E_NOISE|0.0|0.1|0.001|gauss/s||状态估计2 · 地球磁场预测过程的噪音
EKF2_MAG_GATE|1.0|?|3.0|SD||状态估计2 · 磁力计 XYZ 组件聚变的门尺寸
EKF2_MAG_NOISE|0.001|1.0|0.05|gauss||状态估计2 · 3轴聚变磁力计测量噪音
EKF2_MAG_TYPE|||0||I|状态估计2 · 磁力计聚变的类型
EKF2_MCOEF|0|1.0|0.15|1/s||状态估计2 · 用于多色度风量估计的推进器动力拉动系数
EKF2_MIN_RNG|0.01|?|0.1|m||测距最小有效距离
EKF2_MULTI_IMU|0|4|0||I|状态估计2 · 多 EKF 综合企业
EKF2_MULTI_MAG|0|4|0||I|状态估计2 · 多 EKF 磁力计
EKF2_NOAID_NOISE|0.5|50.0|10.0|m||状态估计2 · 测量非辅助性位置的噪音
EKF2_NOAID_TOUT|500000|10000000|5000000|us|I|状态估计2 · 限制速度漂移的测量数据最后一次聚合后,最大时间在克朗之前
EKF2_OF_CTRL|||Disabled (0)||I|状态估计2 · 光学流动辅助
EKF2_OF_DELAY|0|300|20|ms||状态估计2 · 与IMU测量相比,光学流测量延迟
EKF2_OF_GATE|1.0|?|3.0|SD||状态估计2 · 光学流动聚变的门尺寸
EKF2_OF_N_MAX|0.05|?|0.5|rad/s||状态估计2 · 光学流动传感器的测量噪音
EKF2_OF_N_MIN|0.05|?|0.15|rad/s||状态估计2 · 当光学流感应器报告质量指标为最大时,测量噪音
EKF2_OF_POS_X|||0.0|m||状态估计2 · 身体框架(前方轴,与风向相对,原轴与原轴相对)光学流动焦点X位置
EKF2_OF_POS_Y|||0.0|m||状态估计2 · 身体框架光学流动焦点的Y位置(右轴与车辆的原产地相对
EKF2_OF_POS_Z|||0.0|m||状态估计2 · 体框(与车辆的原产地相比,下轴为下轴)光学流动焦点点的Z位置
EKF2_OF_QMIN|0|255|1||I|光流最低质量
EKF2_OF_QMIN_GND|0|255|0||I|状态估计2 · 只有传感器报告质量指标=°EKF2时,光学流数据才会在地面上使用
EKF2_PCOEF_XN|-0.5|0.5|0.0|||状态估计2 · 负 X 轴的静态压力位置误差系数
EKF2_PCOEF_XP|-0.5|0.5|0.0|||状态估计2 · 正X轴的静态压力位置误差系数
EKF2_PCOEF_YN|-0.5|0.5|0.0|||状态估计2 · 负 Y 轴的压力位置错误系数
EKF2_PCOEF_YP|-0.5|0.5|0.0|||状态估计2 · 正Y轴的压力位置错误系数
EKF2_PCOEF_Z|-0.5|0.5|0.0|||状态估计2 · Z轴的静态压力位置误差系数
EKF2_PREDICT_US|1000|20000|10000|us|I|状态估计2 · EKF预测期
EKF2_REQ_EPH|2|100|3.0|m||状态估计2 · 要求 EPH 使用全球定位系统
EKF2_REQ_EPV|2|100|5.0|m||状态估计2 · 要求 EPV 使用全球定位系统
EKF2_REQ_GPS_H|0.1|?|10.0|s||状态估计2 · 启动时有所需的全球定位系统健康时间
EKF2_REQ_HDRIFT|0.1|1.0|0.1|m/s||状态估计2 · 使用全球定位系统的最大水平漂移速度
EKF2_REQ_NSATS|4|12|6||I|状态估计2 · 使用全球定位系统所需的卫星数
EKF2_REQ_PDOP|1.5|5.0|2.5|||状态估计2 · 使用全球定位系统的最大PDOP
EKF2_REQ_SACC|0.5|5.0|0.5|m/s||状态估计2 · 使用全球定位系统的所需速度精度
EKF2_REQ_VDRIFT|0.1|1.5|0.2|m/s||状态估计2 · 使用全球定位系统的最大垂直漂移速度
EKF2_RNG_A_HMAX|1.0|10.0|5.0|m||状态估计2 · 允许有条件距离援助模式的最大绝对高度(地面高度以上)为最大绝对高度
EKF2_RNG_A_IGATE|0.1|5.0|1.0|SD||状态估计2 · 用于对援助聚变场的革新一致性检查的门尺寸
EKF2_RNG_A_VMAX|0.1|2|1.0|m/s||状态估计2 · 允许有条件射程援助模式的最大水平速度
EKF2_RNG_CTRL|||1||I|状态估计2 · 测距传感器高度辅助
EKF2_RNG_DELAY|0|300|5|ms||状态估计2 · 相对于IMU测量, 测距器测量延迟
EKF2_RNG_GATE|1.0|?|5.0|SD||状态估计2 · 用于射线查找聚合的门大小
EKF2_RNG_K_GATE|0.1|5.0|1.0|SD||状态估计2 · 用于测距仪运动一致性检查的门大小
EKF2_RNG_NOISE|0.01|?|0.1|m||测距观测噪声
EKF2_RNG_PITCH|-0.75|0.75|0.0|rad||状态估计2 · 距离传感器声波偏移
EKF2_RNG_POS_X|||0.0|m||状态估计2 · 身框中测距器来源的X位置(前方轴,与车辆 ce 相对,原轴与原轴
EKF2_RNG_POS_Y|||0.0|m||状态估计2 · 身框中测距器源Y位置(与原轴相对车辆百分比的右轴)
EKF2_RNG_POS_Z|||0.0|m||状态估计2 · 身框中测距器来源的Z位置(与车辆中位器相对,与原位相对,向下轴轴
EKF2_RNG_QLTY_T|0.1|5|1.0|s||状态估计2 · 报告的测距仪信号质量在O中必须不为零的最低期限
EKF2_RNG_SFE|0.0|0.2|0.05|m/m||状态估计2 · 区域定位器取决于噪音放大仪
EKF2_SEL_ERR_RED|||0.2|||状态估计2 · 选择错误降低阈值
EKF2_SEL_IMU_ACC|||1.0|m/s^2||状态估计2 · 选择加速临界值
EKF2_SEL_IMU_ANG|||15.0|deg||状态估计2 · 选择角阈值
EKF2_SEL_IMU_RAT|||7.0|deg/s||状态估计2 · 选择角速率阈值
EKF2_SEL_IMU_VEL|||2.0|m/s||状态估计2 · 选择角阈值
EKF2_SYNT_MAG_Z|||Disabled (0)||I|状态估计2 · 启用合成磁力计Z组件测量
EKF2_TAS_GATE|1.0|?|5.0|SD||状态估计2 · TAS核聚变的门尺寸
EKF2_TAU_POS|0.1|1.0|0.25|s||状态估计2 · 位置输出预测和平滑滤波器的时间常数
EKF2_TAU_VEL|?|1.0|0.25|s||状态估计2 · 速度输出预测和平滑滤波器的时间常数
EKF2_TERR_GRAD|0.0|?|0.5|m/m||状态估计2 · 地形梯度的梯度
EKF2_TERR_MASK|0|3|3||I|状态估计2 · 控制地势测深仪的聚变源的整数比特玛斯克
EKF2_TERR_NOISE|0.5|?|5.0|m/s||状态估计2 · 地形高度处理噪音 -- -- 造成车辆高度估计不稳定
EKF2_WIND_NSD|0.0|1.0|0.05|m/s^2/sqrt(Hz)||状态估计2 · 用于风速预测的工艺噪音光谱密度
ESC_BL_VER|0|65535|0||I|需要的 esc 启动器版本
ESC_FW_VER|0|65535|0||I|需要的 esc 固件版本
ESC_HW_VER|0|65535|0||I|需要 esc 硬件版本
EV_TSK_RC_LOSS|||Disabled (0)||IB|RC Loss Loss 警报
EV_TSK_STAT_DIS|||Disabled (0)||IB|状态显示
FD_ACT_EN|||Enabled (1)||IB|执行器故障检测开关
FD_ACT_MOT_C2T|0.0|50.0|2.0|A/%||机动车故障 电流/气流阈值
FD_ACT_MOT_THR|0.0|1.0|0.2|norm||输掉的喉咙临界点
FD_ACT_MOT_TOUT|10|10000|100|ms|I|机动故障时间阈值
FD_ESCS_EN|||Enabled (1)||I|允许检查报告其武器状态的ESC系统
FD_EXT_ATS_EN|||Disabled (0)||IB|启用 PWM 输入, 以从外部自动触发系统中启动故障安全系统
FD_EXT_ATS_TRIG|||1900|us|I|外部自动触发系统启动故障安全系统PWM门槛
FD_FAIL_P|0|180|60|deg|I|失败探测器麦克斯·皮奇
FD_FAIL_P_TTRI|0.02|5|0.3|s||启动时间是故障启动时间
FD_FAIL_R|0|180|60|deg|I|失灵探测器麦克斯劳尔
FD_FAIL_R_TTRI|0.02|5|0.3|s||启动时间到
FD_IMB_PROP_THR|0|1000|30||I|螺旋桨检查门槛不均匀
FLW_TGT_ALT_M|||0||I|高度控制模式
FLW_TGT_DST|1.0|?|8.0|m||距离跟随目标
FLW_TGT_FA|-180.0|180.0|180.0|||以度为单位跟随角度设置
FLW_TGT_HT|8.0|?|8.0|m||目标高度
FLW_TGT_MAX_VEL|0.0|20.0|5.0|||跟随目标最大速度
FLW_TGT_RS|0.0|1.0|0.1|||目标动向动向的响应性
FW_ACRO_X_MAX|10|720|90|deg||固定翼 · 身体卷最大速率设定点
FW_ACRO_YAW_EN|||Disabled (0)||I|固定翼 · 启用 Acro 中的 yaw 速率控制器
FW_ACRO_Y_MAX|10|720|90|deg||固定翼 · 身体投球最高速率定点
FW_ACRO_Z_MAX|10|720|45|deg||固定翼 · 身体极速最高速率设定点
FW_AIRSPD_MAX|0.5|?|20.0|m/s||固定翼 · 最大空速
FW_AIRSPD_MIN|0.5|?|10.0|m/s||固定翼 · 最低空速
FW_AIRSPD_STALL|0.5|?|7.0|m/s||固定翼失速空速
FW_AIRSPD_TRIM|0.5|?|15.0|m/s||固定翼 · 特立姆(克鲁伊斯) 空中高速
FW_ARSP_SCALE_EN|||Enabled (1)||I|固定翼 · 使空速缩放成为可能
FW_AT_APPLY|||2||I|固定翼 · 控制何时应用新收益
FW_AT_AXES|1|7|3||I|固定翼 · 调试轴选择
FW_AT_MAN_AUX|0|6|0||I|固定翼 · 启用/禁用使用 RC AUX 输入的自动调试
FW_AT_START|||Disabled (0)||I|固定翼 · 启动自动调试程序
FW_AT_SYSID_AMP|0.1|6.0|1.0|||固定翼 · 注射信号的放大度
FW_AT_SYSID_F0|0.1|30.0|1.|Hz||固定翼 · 启动注射信号的频率
FW_AT_SYSID_F1|0.1|30.0|20.|Hz||固定翼 · 注射信号的结束频率
FW_AT_SYSID_TIME|5|120|10.|s||固定翼 · 每个轴的操作时间
FW_AT_SYSID_TYPE|||0||I|固定翼 · 输入信号型号
FW_BAT_SCALE_EN|||Disabled (0)||I|固定翼 · 使用电池级的油门比例
FW_DTRIM_P_VMAX|-0.5|0.5|0.0|||固定翼 · 最大速度的速率 精细修剪增速
FW_DTRIM_P_VMIN|-0.5|0.5|0.0|||固定翼 · 最短速度的速率 修剪补丁额
FW_DTRIM_R_VMAX|-0.5|0.5|0.0|||固定翼 · 最大速度的减速增速
FW_DTRIM_R_VMIN|-0.5|0.5|0.0|||固定翼 · 减速减速, 最低速度的减速
FW_DTRIM_Y_VMAX|-0.5|0.5|0.0|||固定翼 · 以最大速度调整亚乌增速
FW_DTRIM_Y_VMIN|-0.5|0.5|0.0|||固定翼 · 以最低速度减速减速
FW_FLAPS_LND_SCL|0.0|1.0|1.0|norm||固定翼 · 降落时设置了斜坡
FW_FLAPS_TO_SCL|0.0|1.0|0.0|norm||固定翼 · 起飞时设置了灯塔
FW_GND_SPD_MIN|0.0|40|5.0|m/s||固定翼 · 最低地面速度
FW_GPSF_LT|0|3600|30|s|I|固定翼 · GPS失效时间
FW_GPSF_R|0.0|30.0|15.0|deg||固定翼 · GPS故障固定横滚角度
FW_LAUN_AC_T|0.0|5.0|0.05|s||固定翼 · 触发时间
FW_LAUN_AC_THLD|0|?|30.0|m/s^2||固定翼 · 触发加速临界值
FW_LAUN_DETCN_ON|||Disabled (0)||I|固定翼 · 固定翼发射探测仪
FW_LAUN_MOT_DEL|0.0|10.0|0.0|s||固定翼 · 汽车延误
FW_LND_ABORT|0|3|3||I|固定翼 · 设置自动着陆中止条件的比特面罩
FW_LND_AIRSPD|-1.0|?|-1.|m/s||固定翼 · 降落的空中飞速
FW_LND_ANG|1.0|15.0|5.0|deg||固定翼 · 最大倾斜斜角
FW_LND_EARLYCFG|||Disabled (0)||I|固定翼 · 及早部署着陆配置部署
FW_LND_FLALT|0.0|?|0.5|m||固定翼 · 着陆照明弹高度(与着陆高度相对)
FW_LND_FL_PMAX|0|45.0|15.0|deg||固定翼 · 火力,最大火力发射
FW_LND_FL_PMIN|-5|15.0|2.5|deg||固定翼 · 火力,最低投射
FW_LND_FL_SINK|0.0|2|0.25|m/s||固定翼 · 照明弹下沉率
FW_LND_FL_TIME|0.1|5.0|1.0|s||固定翼 · 登陆照明弹时间
FW_LND_NUDGE|0|2|2||I|固定翼 · 着陆触地得分裸体选项
FW_LND_TD_OFF|0.0|10.0|3.0|m||固定翼 · 触地得分点最大横向位置
FW_LND_TD_TIME|-1.0|5.0|-1.0|s||固定翼 · 着陆触地时间(自照明开始)
FW_LND_THRTC_SC|0.2|1.0|1.0|||固定翼 · 着陆高度时间常数系数
FW_LND_USETER|0|2|1||I|固定翼 · 着陆时使用地形估计
FW_MAN_P_MAX|0.0|90.0|30.0|deg||固定翼 · 手动最大投球角度
FW_MAN_P_SC|0.0|?|1.0|norm||固定翼 · 手动音量比例
FW_MAN_R_MAX|0.0|90.0|45.0|deg||固定翼 · 手动最大横滚角度
FW_MAN_R_SC|0.0|1.0|1.0|norm||固定翼 · 手工横滚比例表
FW_MAN_YR_MAX|0|?|30.|deg/s||固定翼 · 手工添加的最大超速值
FW_MAN_Y_SC|0.0|?|1.0|norm||固定翼 · 手工的 雅乌比例
FW_PN_R_SLEW_MAX|0|?|90.0|deg/s||固定翼 · 路径导航行驶车道横滚率限制
FW_POS_STK_CONF|0|3|2||I|固定翼 · RC 棒式固定翼配置
FW_PR_D|0.0|10|0.|%/rad/s||固定翼 · 以贷款利率来计算衍生收益
FW_PR_FF|0.0|10.0|0.5|%/rad/s||固定翼 · 预先提供切入率反馈
FW_PR_I|0.0|10|0.1|%/rad||固定翼 · 积分增益
FW_PR_IMAX|0.0|1.0|0.4|||固定翼 · 切合速率集成器限值
FW_PR_P|0.0|10|0.08|%/rad/s||固定翼 · 按比例收益的贷款利率
FW_PSP_OFF|-90.0|90.0|0.0|deg||固定翼 · 切片定点数(平级飞行的切片)
FW_P_LIM_MAX|0.0|60.0|30.0|deg||固定翼 · 最大投球角度
FW_P_LIM_MIN|-60.0|0.0|-30.0|deg||固定翼 · 最低投球角度
FW_P_RMAX_NEG|0.0|180|60.0|deg/s||固定翼 · 最大负/下方投球速率设定点
FW_P_RMAX_POS|0.0|180|60.0|deg/s||固定翼 · 最大正/上升投球速率设定点
FW_P_TC|0.2|1.0|0.4|s||固定翼 · 姿态投球时间常数
FW_RLL_TO_YAW_FF|0.0|?|0.0|||固定翼 · 横滚控制到 yaw 控制种子向后增益
FW_RR_D|0.0|10|0.0|%/rad/s||固定翼 · 滚率衍生收益
FW_RR_FF|0.0|10.0|0.5|%/rad/s||固定翼 · 滚速率反馈向前
FW_RR_I|0.0|10|0.1|%/rad||固定翼 · 滚速集成器收益
FW_RR_IMAX|0.0|1.0|0.2|||固定翼 · 横滚集成器限制
FW_RR_P|0.0|10|0.05|%/rad/s||固定翼 · 横滚率比例收益
FW_R_LIM|35.0|65.0|50.0|deg||固定翼 · 最大横滚角度
FW_R_RMAX|0.0|180|70.0|deg/s||固定翼 · 最大横滚率设定点
FW_R_TC|0.2|1.0|0.4|s||固定翼 · 姿态横滚时间常数
FW_SERVICE_CEIL|-1.0|?|-1.0|m||固定翼 · 服务上限
FW_SPOILERS_DESC|0.0|1.0|0.|norm||固定翼 · 破坏者降级
FW_SPOILERS_LND|0.0|1.0|0.|norm||固定翼 · 沉降场的设置很糟
FW_SPOILERS_MAN|||0||I|固定翼 · 人工飞行中的扰动器输入
FW_THR_ASPD_MAX|0|1|0.|||固定翼 · 最大速度的喉咙
FW_THR_ASPD_MIN|0|1|0.|||固定翼 · 微速的空气中发热
FW_THR_IDLE|0.0|0.4|0.0|norm||固定翼 · 轻轻的油门
FW_THR_MAX|0.0|1.0|1.0|norm||固定翼 · 最大限量的喉咙
FW_THR_MIN|0.0|1.0|0.0|norm||固定翼 · 限量限量分钟
FW_THR_SLEW_MAX|0.0|1.0|0.0|||固定翼 · 最大耗氧率
FW_THR_TRIM|0.0|1.0|0.6|norm||固定翼 · 调气器
FW_TKO_AIRSPD|-1.0|?|-1.0|m/s||固定翼 · 起飞 空中飞速
FW_TKO_PITCH_MIN|-5.0|30.0|10.0|deg||固定翼 · 起飞时最低球速
FW_T_ALT_TC|2.0|?|5.0|||固定翼 · 高度误差时间常数
FW_T_CLMB_MAX|1.0|15.0|5.0|m/s||固定翼 · 最高攀登率
FW_T_CLMB_R_SP|0.5|15|3.0|m/s||固定翼 · 默认目标攀登率
FW_T_HRATE_FF|0.0|1.0|0.3|||固定翼 · 高度向前传递电源
FW_T_I_GAIN_PIT|0.0|2.0|0.1|||固定翼 · 集成者获得投球
FW_T_PTCH_DAMP|0.0|2.0|0.1|||固定翼 · 切断因素
FW_T_RLL2THR|0.0|20.0|15.0|||固定翼 · - 喉咙喂食向前
FW_T_SEB_R_FF|0.5|3|1.0|||固定翼 · 具体能源平衡总总增益
FW_T_SINK_MAX|1.0|15.0|5.0|m/s||固定翼 · 最大降水率
FW_T_SINK_MIN|1.0|5.0|2.0|m/s||固定翼 · 最低血统率
FW_T_SINK_R_SP|0.5|15|2.0|m/s||固定翼 · 默认目标汇合率
FW_T_SPDWEIGHT|0.0|2.0|1.0|||固定翼 · 速度 < - > 高度优先级
FW_T_SPD_DEV_STD|0.01|10.0|0.2|m/s^2||固定翼 · 速度测量速度标准差,用于空气滤波器
FW_T_SPD_PRC_STD|0.01|10.0|0.2|m/s^2||固定翼 · 速度滤波器中飞行速度的超速速度的超速过程噪音标准偏差
FW_T_SPD_STD|0.01|10.0|0.07|m/s||固定翼 · 速度滤波器的空速测量标准偏差
FW_T_STE_R_TC|0.0|2|0.4|||固定翼 · 特定总能量率第一订单过滤时间常数
FW_T_TAS_TC|2.0|?|5.0|||固定翼 · 真正的空速误差时间常数
FW_T_THR_DAMPING|0.0|1.0|0.05|||固定翼 · 喉管阻塞因子
FW_T_THR_INTEG|0.0|1.0|0.02|||固定翼 · 集成者得到的油气
FW_T_VERT_ACC|1.0|10.0|7.0|m/s^2||固定翼 · 最大垂直加速度
FW_USE_AIRSPD|||Enabled (1)||I|固定翼 · 使用空速来控制
FW_WIND_ARSP_SC|0|?|0.|||固定翼 · 风力空速缩放因数
FW_WING_HEIGHT|0.0|?|0.5|m||固定翼 · 飞机在地面时翅膀的高度
FW_WING_SPAN|0.1|?|3.0|m||固定翼 · 飞机的机翼间距(从端到端至端)
FW_WR_FF|0.0|10|0.2|%/rad/s||固定翼 · 轮式导航速率前进
FW_WR_I|0.0|10|0.1|%/rad||固定翼 · 轮式驾驶率集成商收益
FW_WR_IMAX|0.0|1.0|0.4|||固定翼 · 轮式驾驶率集成器限值
FW_WR_P|0.0|10|0.5|%/rad/s||固定翼 · 轮式方向盘率按比例增益
FW_W_EN|||Disabled (0)||I|固定翼 · 启用轮式方向盘控制器
FW_W_RMAX|0.0|90.0|30.0|deg/s||起落轮最大转向速率
FW_YR_D|0.0|10|0.0|%/rad/s||固定翼 · 雅乌利率衍生收益
FW_YR_FF|0.0|10.0|0.3|%/rad/s||固定翼 · 电速反馈向前
FW_YR_I|0.0|10|0.1|%/rad||固定翼 · 雅华加工厂的收益
FW_YR_IMAX|0.0|1.0|0.2|||固定翼 · 雅华速加工业限制
FW_YR_P|0.0|10|0.05|%/rad/s||固定翼 · 以亚乌率成比例的增益
FW_Y_RMAX|0.0|180|50.0|deg/s||固定翼 · 最大雅速率设定点
GF_ACTION|0|5|2||I|破坏地球行动
GF_MAX_HOR_DIST|0|10000|0.0|m||与家的高度距离 最大水平距离
GF_MAX_VER_DIST|0|10000|0.0|m||与家的垂直距离最大
GF_PREDICT|||Disabled (0)||I|使用先发制人地栅触发装置
GF_SOURCE|0|1|0||I|地球源
GND_L1_DAMPING|0.6|0.9|0.75|||L1 拖车
GND_L1_DIST|1.0|50.0|1.0|m||L1距离
GND_L1_PERIOD|0.5|50.0|5.0|m||L1期
GND_MAN_Y_MAX|0.0|400|150.0|deg/s||最大手工乌龟速率
GND_MAX_ANG|0.0|3.14159|0.7854|rad||Ackerman 方向的最大转角
GND_SPEED_D|0.00|50.0|0.001|%m/s||速度比例收益
GND_SPEED_I|0.00|50.0|3.0|%m/s||速度综合收益
GND_SPEED_IMAX|0.005|50.0|1.0|%m/s||速度整体最大值
GND_SPEED_MAX|0.0|40|10.0|m/s||最大地面速度
GND_SPEED_P|0.005|50.0|2.0|%m/s||速度比例收益
GND_SPEED_THR_SC|0.005|50.0|1.0|%m/s||地速到油门比例
GND_SPEED_TRIM|0.0|40|3.0|m/s||地速配平值
GND_SP_CTRL_MODE|0|1|1||I|速度控制模式
GND_THR_CRUISE|0.0|1.0|0.1|norm||巡航油门
GND_THR_MAX|0.0|1.0|0.3|norm||最大限量的喉咙
GND_THR_MIN|0.0|1.0|0.0|norm||限量限量分钟
GND_WHEEL_BASE|0.0|?|0.31|m||从前轴到后轴的距离
GPS_1_CONFIG|||201||IB|定位 · 主GPS的序列配置
GPS_1_GNSS|0|63|0||IB|定位 · 用于初级全球定位系统(整数位像浆)的全球导航卫星系统系统
GPS_1_PROTOCOL|0|7|1||IB|定位 · 主全球定位系统议定书
GPS_2_CONFIG|||0||IB|定位 · 二级全球定位系统的序列配置
GPS_2_GNSS|0|63|0||IB|定位 · 二级全球定位系统(英特格比特玛斯克)全球导航卫星系统系统
GPS_2_PROTOCOL|0|6|1||IB|定位 · 二级全球定位系统议定书
GPS_DUMP_COMM|0|2|0||I|定位 · 定位定位数据
GPS_SAT_INFO|||Disabled (0)||IB|定位 · 启用 sat info( 如果可用的话)
GPS_UBX_BAUD2|0|?|230400|B/s|IB|定位 · u-blox F9P UART2 Baudrate 的F9PUART2 包拉特
GPS_UBX_CFG_INTF|0|32|0||IB|定位 · 界面的 u- blox 协议配置
GPS_UBX_DYNMODEL|0|9|7||IB|定位 · u-blox全球定位系统动态平台模型
GPS_UBX_MODE|0|1|0||IB|定位 · u-blox全球定位系统模式
GPS_YAW_OFFSET|0|360|0.|deg|B|定位 · 双天线全球定位系统,标题/Yaw
HTE_ACC_GATE|1.0|10.0|3.0|SD||加速聚变的门尺寸
HTE_HT_ERR_INIT|0.0|1.0|0.1|normalized_thrust||1 -西格玛最初的悬浮推进不确定
HTE_HT_NOISE|0.0001|1.0|0.0036|normalized_thrust/s||超速推力过程噪音
HTE_THR_RANGE|0.01|0.4|0.2|normalized_thrust||最大偏差 MPC_ THR_ Hover
HTE_VXY_THR|1.0|20.0|10.0|m/s||降低敏感度的水平速度阈值
HTE_VZ_THR|1.0|10.0|2.0|m/s||降低敏感度的垂直速度阈值
IMU_ACCEL_CUTOFF|0|1000|30.0|Hz|B|低过屏滤波器连接器的断开频率
IMU_DGYRO_CUTOFF|0|1000|30.0|Hz|B|角加速度的截断频率( D- 长期滤波器)
IMU_GYRO_CAL_EN|||Enabled (1)||IB|IMU 陀螺仪自动校准功能
IMU_GYRO_CUTOFF|0|1000|40.0|Hz|B|陀螺仪低通过过滤断开频率
IMU_GYRO_DNF_BW|5|30|15.|Hz||IMU 陀螺仪 ESC 滤波带宽
IMU_GYRO_DNF_EN|0|3|0||I|IMU 陀螺旋动力元件滤波器
IMU_GYRO_DNF_HMC|1|7|3||I|IMU 陀螺仪动态非色滤波器 口琴
IMU_GYRO_DNF_MIN|||25.|Hz||IMU 陀螺旋动力非赫滤波器最低频率
IMU_GYRO_FFT_EN|||Disabled (0)||IB|IMU 陀螺FFT 启用
IMU_GYRO_FFT_LEN|||512|Hz|IB|长长的木卫一
IMU_GYRO_FFT_MAX|1|1000|150.|Hz|B|最大频率IMU 陀螺FFT
IMU_GYRO_FFT_MIN|1|1000|30.|Hz|B|最低频率
IMU_GYRO_FFT_SNR|1|30|10.|||铁金刚FFTSNR
IMU_GYRO_NF0_BW|0|100|20.0|Hz|B|陀螺仪的Notch过滤带宽
IMU_GYRO_NF0_FRQ|0|1000|0.0|Hz|B|陀螺罗的Notch过滤频率
IMU_GYRO_NF1_BW|0|100|20.0|Hz|B|陀螺仪的Notch滤波器1带宽
IMU_GYRO_NF1_FRQ|0|1000|0.0|Hz|B|陀螺仪的Notch滤波器 2 频率
IMU_GYRO_RATEMAX|100|2000|400|Hz|IB|Gyro控制数据的最大公布率(内环率)
IMU_INTEG_RATE|100|1000|200|Hz|IB|IMU的融合率
INA220_CONFIG|0|65535|8607||I|INA220 电源监视器配置
INA220_CUR_BAT|0.1|500.0|164.0|||INA220 电监视电池 Max Rent
INA220_CUR_REG|0.1|500.0|164.0|||INA220 电监监管最大电流
INA220_SHUNT_BAT|0.000000001|0.1|0.0005|||INA220 电磁监测电池气流
INA220_SHUNT_REG|0.000000001|0.1|0.0005|||INA220 电力监测控制系统
INA226_CONFIG|0|65535|18139||I|INA226 电源监视器配置
INA226_CURRENT|0.1|200.0|164.0|||INA226 电监视器 Max Rent
INA226_SHUNT|0.000000001|0.1|0.0005|||INA226 电源监测器路图
INA228_CONFIG|0|65535|63779||I|INA228 电源监视器配置
INA228_CURRENT|0.1|327.68|327.68|||INA228 电磁监测 Max Rent
INA228_SHUNT|0.000000001|0.1|0.0005|||INA228 电源监测器路图
INA238_CURRENT|0.1|327.68|327.68|||INA238 电源监测器 Max Rent
INA238_SHUNT|0.000000001|0.1|0.0003|||INA238 电源监测器路图
ISBD_CONFIG|||0||IB|卫星短报文端口配置
ISBD_READ_INT|0|5000|0|s|I|卫星无线电读取间隔
ISBD_SBD_TIMEOUT|0|300|60|s|I|SBD会话超时
ISBD_STACK_TIME|0|500|0|ms|I|短报文合并等待时间
LNDFW_AIRSPD_MAX|2|20|6.00|m/s||固定翼地面探测器:最大空速
LNDFW_TRIG_TIME|0.1|?|2.|s|B|固定翼土地探测触发时间
LNDFW_VEL_XY_MAX|0.5|10|5.0|m/s||固定翼地面探测器:最大水平速度阈值
LNDFW_VEL_Z_MAX|0.1|20|1.0|m/s||固定翼陆地探测器:最大脊椎速度临界值
LNDFW_XYACC_MAX|2|15|8.0|m/s^2||固定翼土地探测器:最大水平加速度
LNDMC_ALT_GND|-1|?|2.|m||多机地面效应高度
LNDMC_ROT_MAX|||20.0|deg/s||多复印机最大旋转
LNDMC_TRIG_TIME|0.1|10.0|1.0|s||多机地面探测触发时间
LNDMC_XY_VEL_MAX|||1.5|m/s||多机组最高水平速度
LNDMC_Z_VEL_MAX|0|?|0.25|m/s||多机垂直速度临界值
LND_FLIGHT_T_HI|0|?|0||I|以微秒计的总飞行时间
LND_FLIGHT_T_LO|0|?|0||I|以微秒计的总飞行时间
LPE_ACC_XY|0.00001|2|0.012|m/s^2/sqrt(Hz)||加速度计Xy噪音密度
LPE_ACC_Z|0.00001|2|0.02|m/s^2/sqrt(Hz)||加速度计 z 噪音密度
LPE_BAR_Z|0.01|100|3.0|m||压力压强 z标准偏差
LPE_EN|||Disabled (0)||I|启用本地位置估计器( 不支持)
LPE_EPH_MAX|1.0|5.0|3.0|m||最大 EPH 允许进行全球定位系统初始化
LPE_EPV_MAX|1.0|5.0|5.0|m||最大 EPV 允许进行 GPS 初始化
LPE_FAKE_ORIGIN|0|1|0||I|能够发布假的全球位置(例如,用于使用光流的AUTO飞行任务)
LPE_FGYRO_HP|0|2|0.001|Hz||高通电滤波器切断频率
LPE_FLW_OFF_Z|-1|1|0.0|m||中央的光学流z
LPE_FLW_QMIN|0|255|150||I|光学流动最低质量门槛
LPE_FLW_R|0.1|10.0|7.0|m/s/rad||光学流动旋转(横滚/切入)噪音增益
LPE_FLW_RR|0.0|10.0|7.0|m/rad||光学流动角速度噪音增加
LPE_FLW_SCALE|0.1|10.0|1.3|m||光学流缩放
LPE_FUSION|0|255|145||I|整数比特玛斯克控制数据聚合
LPE_GPS_DELAY|0|0.4|0.29|s||全球定位系统延迟补偿
LPE_GPS_VXY|0.01|2|0.25|m/s||GPS Xy 速度标准偏差
LPE_GPS_VZ|0.01|2|0.25|m/s||全球定位系统 z 速度标准差
LPE_GPS_XY|0.01|5|1.0|m||最低全球定位系统xy标准差,报告使用的最低有害个人健康标准值(如果更大的话)
LPE_GPS_Z|0.01|200|3.0|m||最低全球定位系统z标准差,报告使用电子光电池的值如果更大的话
LPE_LAND_VXY|0.01|10.0|0.05|m/s||地面探测器Xy速度标准偏差
LPE_LAND_Z|0.001|10.0|0.03|m||测地器 z标准差
LPE_LAT|-90|90|47.397742|deg||导航卫星/o全球定位系统的当地源纬度
LPE_LDR_OFF_Z|-1|1|0.00|m||车中心 +Down 的Lidar z 冲抵
LPE_LDR_Z|0.01|1|0.03|m||里达兹标准偏差
LPE_LON|-180|180|8.545594|deg||导航网络/o GPS的本地端经度
LPE_LT_COV|0.0|10|0.0001|m^2||最低着陆目标标准共变率,使用报告共变率如果更大,则使用
LPE_PN_B|0|1|1e-3|m/s^3/sqrt(Hz)||传播噪音密度
LPE_PN_P|0|1|0.1|m/s/sqrt(Hz)||传播性噪音密度
LPE_PN_T|0|1|0.001|m/s/sqrt(Hz)||土架随机步行噪音密度,山/户外(0.1),平板/门内(0.001)
LPE_PN_V|0|1|0.1|m/s^2/sqrt(Hz)||快速传播噪音密度
LPE_SNR_OFF_Z|-1|1|0.00|m||声纳兹从车中键键倒下
LPE_SNR_Z|0.01|1|0.05|m||声纳z标准偏差
LPE_T_MAX_GRADE|0|100|1.0|%||最高级、山丘/户外(100=45度),平板/户内(0=0度)
LPE_VIC_P|0.0001|1|0.001|m||方位标准偏差
LPE_VIS_DELAY|0|0.1|0.1|s||设想延迟赔偿
LPE_VIS_XY|0.01|1|0.1|m||愿景xx标准差
LPE_VIS_Z|0.01|100|0.5|m||愿景z标准差
LPE_VXY_PUB|0.01|1.0|0.3|m/s||发布位置所需的速度xy标准偏差
LPE_X_LP|5|1000|5.0|Hz||国家出版物的剪断频率
LPE_Z_PUB|0.3|5.0|1.0|m||需要按z标准差来发布高度/地形
LTEST_ACC_UNC|0.01|?|10.0|(m/s^2)^2||加速不确定性
LTEST_MEAS_UNC|||0.005|tan(rad)^2||目标定点测量不确定性
LTEST_MODE|0|1|0||I|目标着陆模式
LTEST_POS_UNC_IN|0.001|?|0.1|m^2||初始着陆目标位置不确定
LTEST_SCALE_X|0.01|?|1.0|||传感器轴中传感器测量的尺度系数
LTEST_SCALE_Y|0.01|?|1.0|||传感器 Y 轴中的传感器测量比例系数
LTEST_SENS_POS_X|||0.0|m|B|右侧框( 向前) 的 IRLOCK X 位置
LTEST_SENS_POS_Y|||0.0|m|B|右侧身框中的 IRLOCK 位置 Y
LTEST_SENS_POS_Z|||0.0|m|B|IRLLOCK 在身体框架( 向下) 的 Z 位置
LTEST_SENS_ROT|-1|40|2||IB|IRLOCK传感器相对于机体的旋转
LTEST_VEL_UNC_IN|0.001|?|0.1|(m/s)^2||初始着陆目标速度不确定
MAN_ARM_GESTURE|||Enabled (1)||I|启用手臂/解除棒手势
MAN_KILL_GEST_T|-1|15|-1.|s||触发杀戮棒手势的时间
MAV_0_BROADCAST|||1||I|通信 · 当地网络上播放的MAVLink 实例0的心跳
MAV_0_CONFIG|||101||IB|通信 · MAVLink 序列配置( 连接 0 )
MAV_0_FLOW_CTRL|||2||I|通信 · 启用序列流量控制, 例如 0
MAV_0_FORWARD|||Enabled (1)||I|通信 · 启用 MaVLink 信件转发, 例如 0
MAV_0_MODE|||0||I|通信 · MAVLink 模式, 例如 0
MAV_0_RADIO_CTL|||Enabled (1)||I|通信 · 启用例 0 上的软件油门
MAV_0_RATE|0|?|1200|B/s|I|通信 · 最大 MAVLink 发送率, 例如 0
MAV_0_REMOTE_PRT|||14550||I|通信 · 例如,MAVLink远程端口 0
MAV_0_UDP_PRT|||14556||I|通信 · 例如,MAVLink网络端口 0
MAV_1_BROADCAST|||0||I|通信 · 当地网络广播的心跳 用于MAVLink一例
MAV_1_CONFIG|||0||IB|通信 · MAVLink 的序列配置(第1段)
MAV_1_FLOW_CTRL|||2||I|通信 · 启用序列流量控制, 例如 1
MAV_1_FORWARD|||Disabled (0)||I|通信 · 启用 MAVLink 信件转发, 例如 1
MAV_1_MODE|||2||I|通信 · MAVLink 模式,例如 1
MAV_1_RADIO_CTL|||Enabled (1)||I|通信 · 启用例1的软件油门
MAV_1_RATE|0|?|0|B/s|I|通信 · 最大 MAVLink 发送率,例如 1
MAV_1_REMOTE_PRT|||0||I|通信 · 例如,MAVLink远程端口,1
MAV_1_UDP_PRT|||0||I|通信 · 例如,MAVLink网络端口, 1
MAV_2_BROADCAST|||0||I|通信 · 当地网络广播的心跳 用于MAVLink 实例2
MAV_2_CONFIG|||0||IB|通信 · MAVLink 的序列配置(第2段)
MAV_2_FLOW_CTRL|||2||I|通信 · 启用序列流量控制, 例如 2
MAV_2_FORWARD|||Disabled (0)||I|通信 · 启用 MAVLink 信件转发, 例如 2
MAV_2_MODE|||0||I|通信 · MAVLink 模式,例如 2
MAV_2_RADIO_CTL|||Enabled (1)||I|通信 · 启用例2的软件油门
MAV_2_RATE|0|?|0|B/s|I|通信 · 最大MAVLink发送率,例如2
MAV_2_REMOTE_PRT|||0||I|通信 · 例如,MAVLink远程端口,例如2
MAV_2_UDP_PRT|||0||I|通信 · 例如,MAVLink网络端口,例如2
MAV_COMP_ID|1|250|1||IB|通信 · MAVLink 部件识别码
MAV_FWDEXTSP|||Enabled (1)||I|通信 · 转发外部设置信息
MAV_HASH_CHK_EN|||Enabled (1)||I|通信 · 检查参数散列
MAV_HB_FORW_EN|||Enabled (1)||I|通信 · 心跳消息传递
MAV_PROTO_VER|||0||I|通信 · MAVLink协议版本
MAV_RADIO_TOUT|1|250|5|s|I|通信 · 无线电通讯系统报告在几秒内超时
MAV_SIK_RADIO_ID|-1|240|0||I|通信 · 麦克林克电台ID
MAV_SYS_ID|1|250|1||IB|通信 · MAVLink系统识别码
MAV_TYPE|0|22|0||I|通信 · 摩弗林机身型
MAV_USEHILGPS|||Disabled (0)||I|通信 · 使用/接受 HIL 全球定位系统信息,即使不是 HIL 模式
MBE_ENABLE|||Enabled (1)||IB|启用在线弹出偏差校准
MBE_LEARN_GAIN|0.1|100|18.|||学习成绩
MC_ACRO_EXPO|0|1|0.|||多旋翼 · 轴模式横滚, 投影博物系数
MC_ACRO_EXPO_Y|0|1|0.|||多旋翼 · 亚乌探险系数
MC_ACRO_P_MAX|0.0|1800.0|100.|deg/s||多旋翼 · 亚克罗模式最大投球率
MC_ACRO_R_MAX|0.0|1800.0|100.|deg/s||多旋翼 · 亚克罗模式最大横滚率
MC_ACRO_SUPEXPO|0|0.95|0.|||多旋翼 · 亚克罗模式横滚, 投出超强博物系数
MC_ACRO_SUPEXPOY|0|0.95|0.|||多旋翼 · 亚克罗模式超博物系数
MC_ACRO_Y_MAX|0.0|1800.0|100.|deg/s||多旋翼 · 亚克罗模式最大极速值
MC_AIRMODE|||0||I|空中姿态控制模式
MC_AT_APPLY|||1||I|多旋翼 · 控制何时应用新收益
MC_AT_EN|||Disabled (0)||I|多旋翼 · 多机自动自动模块启用
MC_AT_RISE_TIME|0.01|0.5|0.14|s||多旋翼 · 期望有角速率闭环上升时间
MC_AT_START|||Disabled (0)||I|多旋翼 · 启动自动调试程序
MC_AT_SYSID_AMP|0.1|6.0|0.7|||多旋翼 · 注射信号的放大度
MC_BAT_SCALE_EN|||Disabled (0)||I|多旋翼 · 电池电源级压梯
MC_MAN_TILT_TAU|0.0|2.0|0.0|s||手动倾角指令时间常数
MC_ORBIT_RAD_MAX|1.0|10000.0|1000.0|m||多旋翼 · 轨道最大半径
MC_PITCHRATE_D|0.0|?|0.003|||多旋翼 · 购入率D收益
MC_PITCHRATE_FF|0.0|?|0.0|||多旋翼 · 卖出率 饲料前进
MC_PITCHRATE_I|0.0|?|0.2|||多旋翼 · 我赚到的卖钱率
MC_PITCHRATE_K|0.01|5.0|1.0|||多旋翼 · 切换率控制器收益
MC_PITCHRATE_MAX|0.0|1800.0|220.0|deg/s||多旋翼 · 最大投球率
MC_PITCHRATE_P|0.01|0.6|0.15|||多旋翼 · 购货费率 购货收益
MC_PITCH_P|0.0|12|6.5|||多旋翼 · 买入
MC_PR_INT_LIM|0.0|?|0.30|||多旋翼 · 切合速率集成器限值
MC_ROLLRATE_D|0.0|0.01|0.003|||多旋翼 · 滚速率D收益
MC_ROLLRATE_FF|0.0|?|0.0|||多旋翼 · 滚速前进
MC_ROLLRATE_I|0.0|?|0.2|||多旋翼 · 滚速率我赚
MC_ROLLRATE_K|0.01|5.0|1.0|||多旋翼 · 滚速控制器收益
MC_ROLLRATE_MAX|0.0|1800.0|220.0|deg/s||多旋翼 · 最大横滚率
MC_ROLLRATE_P|0.01|0.5|0.15|||多旋翼 · P收益率横滚率
MC_ROLL_P|0.0|12|6.5|||多旋翼 · 滚球P增益
MC_RR_INT_LIM|0.0|?|0.30|||多旋翼 · 滚速集成器限制
MC_SLOW_DEF_HVEL|0.1|?|3.|m/s||多旋翼 · 默认水平速度限制
MC_SLOW_DEF_VVEL|0.1|?|1.|m/s||多旋翼 · 默认垂直速度限制
MC_SLOW_DEF_YAWR|1|?|45.|deg/s||多旋翼 · 默认的 yaw 利率限制
MC_SLOW_MAP_HVEL|||0||I|多旋翼 · 手工输入, 以移动速度的水平速度在位置慢模式下进行比例化
MC_SLOW_MAP_VVEL|||0||I|多旋翼 · 手工输入,以移动速度缩放垂直速度, 以移动速度速度进行定位慢模式
MC_SLOW_MAP_YAWR|||0||I|多旋翼 · 手工输入, 以移动速度慢模式 缩放 yaw 率
MC_SLOW_MIN_HVEL|0.1|?|.3|m/s||多旋翼 · 水平速度下限
MC_SLOW_MIN_VVEL|0.1|?|.3|m/s||多旋翼 · 垂直速度下限
MC_SLOW_MIN_YAWR|1|?|3.|deg/s||多旋翼 · 低薪低薪限额
MC_YAWRATE_D|0.0|?|0.0|||多旋翼 · 亚华率D增益
MC_YAWRATE_FF|0.0|?|0.0|||多旋翼 · 电速向前进
MC_YAWRATE_I|0.0|?|0.1|||多旋翼 · 我赚到的回扣率
MC_YAWRATE_K|0.0|5.0|1.0|||多旋翼 · 低速控制器收益
MC_YAWRATE_MAX|0.0|1800.0|200.0|deg/s||多旋翼 · 最大雅速率
MC_YAWRATE_P|0.0|0.6|0.2|||多旋翼 · 以P增益为优
MC_YAW_P|0.0|5|2.8|||多旋翼 · 亚普得利
MC_YAW_WEIGHT|0.0|1.0|0.4|||偏航控制权重
MC_YR_INT_LIM|0.0|?|0.30|||多旋翼 · 雅华速加工业限制
MIS_DIST_1WP|-1|10000|900|m||从当前位置到第一个路径点的最大水平距离
MIS_LND_ABRT_ALT|0|?|30|m|I|坠毁时速高度
MIS_MNT_YAW_CTL|0|1|0||I|启用对挂载的 yaw 控制
MIS_PD_TO|0|?|5.0|s||成功有效载荷部署确认超时
MIS_TAKEOFF_ALT|0|?|2.5|m||默认起飞高度
MIS_TKO_LAND_REQ|||0||I|任务起飞/着陆所需
MIS_YAW_ERR|0|90|12.0|deg||接受路标方向时需要最大 yaw 度错误
MIS_YAW_TMT|-1|20|-1.0|s||等待目标到达时 目标在被逼迫时 向一个路口方向前进
MNT_DO_STAB|0|2|0||I|云台 · 稳定山峰
MNT_LND_P_MAX|-90.0|90.0|90.0|deg||云台 · 着陆时尽量多出
MNT_LND_P_MIN|-90.0|90.0|-90.0|deg||云台 · 着陆时至少要投放
MNT_MAN_PITCH|0|6|0||I|云台 · 控制投手的辅助通道(以 AUX 输入或手动模式)
MNT_MAN_ROLL|0|6|0||I|云台 · 控制横滚的辅助通道(以 AUX 输入或手动模式)
MNT_MAN_YAW|0|6|0||I|云台 · 用于控制 yaw 的辅助通道( AUX 输入或手动模式)
MNT_MAV_COMPID|||154||I|云台 · 马林号元件 登机号的识别号
MNT_MAV_SYSID|||1||I|云台 · 挂载的马弗林系统 ID
MNT_MODE_IN|-1|4|-1||IB|云台 · 挂载输入模式
MNT_MODE_OUT|0|2|0||IB|云台 · 挂载输出模式
MNT_OFF_PITCH|-360.0|360.0|0.0|deg||云台 · 音频频道输出偏移度
MNT_OFF_ROLL|-360.0|360.0|0.0|deg||云台 · 以度表示横滚频道输出偏移
MNT_OFF_YAW|-360.0|360.0|0.0|deg||云台 · 偏移 yaw 频道输出以度计
MNT_RANGE_PITCH|1.0|720.0|90.0|deg||云台 · 投影频道输出范围以度为单位( 仅以 AUX 输出模式)
MNT_RANGE_ROLL|1.0|720.0|90.0|deg||云台 · 横滚频道输出范围以度计( 仅以 AUX 输出模式)
MNT_RANGE_YAW|1.0|720.0|360.0|deg||云台 · 亚湿频道输出范围以度计( 仅以 AUX 输出模式)
MNT_RATE_PITCH|1.0|90.0|30.0|deg/s||云台 · 人工输入的角投放率( 度/ 秒)
MNT_RATE_YAW|1.0|90.0|30.0|deg/s||云台 · 人工输入角亚湿率(度/秒)
MNT_RC_IN_MODE|0|1|1||I|云台 · RC gimbal 输入输入模式
MODALAI_CONFIG|||0||I|摩达利无人机的自定义配置
MOT_POLE_COUNT|||14||I|电机 · 电动机磁极的数目
MOT_SLEW_MAX|0.0|?|0.0|s/(1000*PWM)||电机 · 运动起速最低时间(滑动率最低限)
MPC_ACC_DECOUPLE|||Enabled (1)||I|多旋翼位置控制 · 加速到倾斜连接
MPC_ACC_DOWN_MAX|2|15|3.|m/s^2||多旋翼位置控制 · 受控的攀升率模式下调加速度最高
MPC_ACC_HOR|2|15|3.|m/s^2||多旋翼位置控制 · 自动和手工模式加速
MPC_ACC_HOR_MAX|2|15|5.|m/s^2||多旋翼位置控制 · 最大水平加速度
MPC_ACC_UP_MAX|2|15|4.|m/s^2||多旋翼位置控制 · 受控的攀升率模式向上加速度最高
MPC_ALT_MODE|0|2|2||I|多旋翼位置控制 · 高度参考模式
MPC_HOLD_DZ|0|1|0.1|||多旋翼位置控制 · 手动试验模式的木棍死区
MPC_HOLD_MAX_XY|0|3|0.8|m/s||多旋翼位置控制 · 允许位置持有的最大水平速度( 使用 0 来禁用检查)
MPC_HOLD_MAX_Z|0|3|0.6|m/s||多旋翼位置控制 · 允许位置持有的最大垂直速度( 使用 0 来禁用检查)
MPC_JERK_AUTO|1|80|4.|m/s^3||多旋翼位置控制 · 以自主模式限制使用
MPC_JERK_MAX|0.5|500|8.|m/s^3||多旋翼位置控制 · 位置/高度模式中最大水平和垂直的 erg
MPC_LAND_ALT1|0|122|10.|m||多旋翼位置控制 · 1度高度为1度
MPC_LAND_ALT2|0|122|5.|m||多旋翼位置控制 · 2度高度
MPC_LAND_ALT3|0|122|1.|m||多旋翼位置控制 · 3度高度为3度
MPC_LAND_CRWL|0.1|?|0.3|m/s||多旋翼位置控制 · 土地爬行率下降
MPC_LAND_RADIUS|0|?|1000.|m||多旋翼位置控制 · 用户协助着陆半径
MPC_LAND_RC_HELP|0|1|0||I|多旋翼位置控制 · 在自有土地常规期间, 启用基于用户输入的裸体
MPC_LAND_SPEED|0.6|?|0.7|m/s||多旋翼位置控制 · 着陆率下降率
MPC_MANTHR_MIN|0|1|0.08|norm||多旋翼位置控制 · 稳定模式下的最低集体力
MPC_MAN_TILT_MAX|1|70|35.|deg||多旋翼位置控制 · 稳定或高度模式中最大倾斜角
MPC_MAN_Y_MAX|0|400|150.|deg/s||多旋翼位置控制 · 稳定、 高度、 位置模式的 最大手工 雅乌 率
MPC_MAN_Y_TAU|0|5|0.08|s||多旋翼位置控制 · 手工使用 yaw 速度输入滤波器时间常数
MPC_POS_MODE|||4||I|多旋翼位置控制 · 位置/高度模式变量
MPC_THR_CURVE|||0||I|多旋翼位置控制 · 稳定模式下的 色标曲线映射
MPC_THR_HOVER|0.1|0.8|0.5|norm||悬停推力
MPC_THR_MAX|0|1|1.|norm||多旋翼位置控制 · 最高集体推力,以控制升降率模式
MPC_THR_MIN|0.05|0.5|0.12|norm||多旋翼位置控制 · 最低集体动力,以控制升息模式
MPC_THR_XY_MARG|0|0.5|0.3|norm||多旋翼位置控制 · 水平推力边距
MPC_TILTMAX_AIR|20|89|45.|deg||多旋翼位置控制 · 空气中最大倾斜角度
MPC_TILTMAX_LND|5|89|12.|deg||多旋翼位置控制 · 起降时最大倾斜度
MPC_TKO_RAMP_T|0|5|3.|s||多旋翼位置控制 · 平滑起飞坡道时间常数
MPC_TKO_SPEED|1|5|1.5|m/s||多旋翼位置控制 · 起飞升空率
MPC_USE_HTE|||Enabled (1)||I|多旋翼位置控制 · 胡佛推进测量仪
MPC_VELD_LP|0|10|5.0|Hz||多旋翼位置控制 · 数字速度衍生物 低过关频率
MPC_VEL_MANUAL|3|20|10.|m/s||多旋翼位置控制 · 位置模式中的最大水平速度设定点
MPC_VEL_MAN_BACK|-1|20|-1.|m/s||多旋翼位置控制 · 位置模式中的最大后向速度
MPC_VEL_MAN_SIDE|-1|20|-1.|m/s||多旋翼位置控制 · 位置模式中的最大侧向速度
MPC_XY_CRUISE|3|20|5.|m/s||多旋翼位置控制 · 默认水平速度, 以自动模式显示
MPC_XY_ERR_MAX|0.1|10|2.|||多旋翼位置控制 · 轨道生成器允许的最大水平错误
MPC_XY_MAN_EXPO|0|1|0.6|||多旋翼位置控制 · 手动位置控制棒指数曲线敏感度
MPC_XY_P|0|2|0.95|||多旋翼位置控制 · 水平位置错误的成比例增益
MPC_XY_TRAJ_P|0.1|1|0.5|||多旋翼位置控制 · 水平轨道位置错误的成比例增益
MPC_XY_VEL_ALL|-20|20|-10.|||多旋翼位置控制 · 总体水平速率限制
MPC_XY_VEL_D_ACC|0.1|2|0.2|||多旋翼位置控制 · 水平速度错误的差益
MPC_XY_VEL_I_ACC|0|60|0.4|||多旋翼位置控制 · 水平速度错误的内存收益
MPC_XY_VEL_MAX|0|20|12.|m/s||多旋翼位置控制 · 最大水平速度
MPC_XY_VEL_P_ACC|1.2|5|1.8|||多旋翼位置控制 · 水平速度错误的成比例增益
MPC_YAWRAUTO_ACC|5|360|60.|deg/s^2||多旋翼位置控制 · 以自主模式最大超速
MPC_YAWRAUTO_MAX|5|360|45.|deg/s||多旋翼位置控制 · 自动模式中的最大 yaw 率
MPC_YAW_EXPO|0|1|0.6|||偏航摇杆指数曲线
MPC_YAW_MODE|0|4|0||I|多旋翼位置控制 · 自主模式中的头型行为
MPC_Z_MAN_EXPO|0|1|0.6|||多旋翼位置控制 · 手工控制棒 垂直指数曲线
MPC_Z_P|0.1|1.5|1.|||多旋翼位置控制 · 垂直位置错误的成比例增益
MPC_Z_VEL_ALL|-3|8|-3.|||多旋翼位置控制 · 总体垂直速率限制
MPC_Z_VEL_D_ACC|0|2|0.|||多旋翼位置控制 · 垂直速度错误的差值收益
MPC_Z_VEL_I_ACC|0.2|3|2.|||多旋翼位置控制 · 垂直速度错误的内存收益
MPC_Z_VEL_MAX_DN|0.5|4|1.5|m/s||多旋翼位置控制 · 最大下降速度
MPC_Z_VEL_MAX_UP|0.5|8|3.|m/s||多旋翼位置控制 · 最大升华速度
MPC_Z_VEL_P_ACC|2|15|4.|||多旋翼位置控制 · 垂直速度错误的成比例增益
MPC_Z_V_AUTO_DN|0.5|4|1.5|m/s||多旋翼位置控制 · 以自主模式的后裔速度
MPC_Z_V_AUTO_UP|0.5|8|3.|m/s||多旋翼位置控制 · 以自动模式加速升速
MSP_OSD_CONFIG|||0||IB|MSP OSD 的序列配置
MXS_EXT_CFG|||Disabled (0)||IB|施格特外在配置模式
MXS_OP_MODE|0|3|0||I|斯科奇MXS模式配置
MXS_SER_CFG|||0||IB|Sagetech MXS 系列港口的序列配置
MXS_TARG_PORT|0|2|1||I|Sagetech MXS 参与配置
NAV_ACC_RAD|0.05|200.0|10.0|m||接受半径
NAV_DLL_ACT|0|6|0||I|设定 GSS 连接损失安全模式
NAV_FORCE_VT|||Enabled (1)||I|空降机模式起飞和着陆
NAV_FW_ALTL_RAD|0.05|200.0|5.0|m||着陆前接受半径
NAV_FW_ALT_RAD|0.05|200.0|10.0|m||FW 高度接受半径
NAV_LOITER_RAD|25|1000|80.0|m||轨道半径(仅限FW)
NAV_MC_ALT_RAD|0.05|200.0|0.8|m||MC 高度接受半径
NAV_MIN_LTR_ALT|-1|?|-1.|m||最低低海拔高度
NAV_RCL_ACT|1|6|2||I|设定 RC 损失安全模式
NAV_TRAFF_AVOID|||1||I|设定交通避免模式
NAV_TRAFF_A_HOR|500|?|500|m||设定NAV 贩运 自动移动水平距离
NAV_TRAFF_A_VER|10|500|500|m||设定NAV 贩运的垂直距离
NAV_TRAFF_COLL_T|1|900000000|60|s|I|估计到碰撞前的时间
NPFG_DAMPING|0.10|1.00|0.7|||国家PFG 阻断率
NPFG_EN_MIN_GSP|||Enabled (1)||I|允许最小前方地面速度 保持超量风力处理逻辑
NPFG_GSP_MAX_TK|0.0|10.0|5.0|m/s||最大,最低前方地面速度 以保持轨道超风
NPFG_LB_PERIOD|||Enabled (1)||I|在核生化集团时期启用自动下拉约束
NPFG_PERIOD|1.0|100.0|10.0|s||国家计划生育和计划生育计划时期
NPFG_PERIOD_SF|1.0|10.0|1.5|||期间安全系数
NPFG_ROLL_TC|0.00|2.00|0.5|s||横滚时间常数
NPFG_SW_DST_MLT|0.1|1.0|0.32|||国家PFG开关距离乘数
NPFG_TRACK_KEEP|||Enabled (1)||I|能够追踪超量风力处理逻辑
NPFG_UB_PERIOD|||Enabled (1)||I|在核生化集团时期自动设定上限
NPFG_WIND_REG|||Enabled (1)||I|使风力过剩调节成为可能
OSD_ATXXXX_CFG|||0||IB|屏显芯片配置
OSD_CH_HEIGHT|-8|8|0||I|屏显 · OSD十字架高度
OSD_DWELL_TIME|100|10000|500||I|屏显 · OSD 居住时间
OSD_LOG_LEVEL|||3||I|屏显 · OSD 警告级别
OSD_SCROLL_RATE|100|1000|125||I|屏显 · OSD 横滚率(毫升)
OSD_SYMBOLS|0|4194303|16383||I|屏显 · OSD 符号选择
PCA9685_DIS1|800|2200|1000||I| 通道1 · 锁定输出值
PCA9685_DIS10|800|2200|1000||I| 通道10 · 锁定输出值
PCA9685_DIS11|800|2200|1000||I| 通道11 · 锁定输出值
PCA9685_DIS12|800|2200|1000||I| 通道12 · 锁定输出值
PCA9685_DIS13|800|2200|1000||I| 通道13 · 锁定输出值
PCA9685_DIS14|800|2200|1000||I| 通道14 · 锁定输出值
PCA9685_DIS15|800|2200|1000||I| 通道15 · 锁定输出值
PCA9685_DIS16|800|2200|1000||I| 通道16 · 锁定输出值
PCA9685_DIS2|800|2200|1000||I| 通道2 · 锁定输出值
PCA9685_DIS3|800|2200|1000||I| 通道3 · 锁定输出值
PCA9685_DIS4|800|2200|1000||I| 通道4 · 锁定输出值
PCA9685_DIS5|800|2200|1000||I| 通道5 · 锁定输出值
PCA9685_DIS6|800|2200|1000||I| 通道6 · 锁定输出值
PCA9685_DIS7|800|2200|1000||I| 通道7 · 锁定输出值
PCA9685_DIS8|800|2200|1000||I| 通道8 · 锁定输出值
PCA9685_DIS9|800|2200|1000||I| 通道9 · 锁定输出值
PCA9685_DUTY_EN|0|65535|0||I|将选定频道安装到任务循环输出模式
PCA9685_FAIL1|-1|2200|-1||I| 通道1 · 失效保护值
PCA9685_FAIL10|-1|2200|-1||I| 通道10 · 失效保护值
PCA9685_FAIL11|-1|2200|-1||I| 通道11 · 失效保护值
PCA9685_FAIL12|-1|2200|-1||I| 通道12 · 失效保护值
PCA9685_FAIL13|-1|2200|-1||I| 通道13 · 失效保护值
PCA9685_FAIL14|-1|2200|-1||I| 通道14 · 失效保护值
PCA9685_FAIL15|-1|2200|-1||I| 通道15 · 失效保护值
PCA9685_FAIL16|-1|2200|-1||I| 通道16 · 失效保护值
PCA9685_FAIL2|-1|2200|-1||I| 通道2 · 失效保护值
PCA9685_FAIL3|-1|2200|-1||I| 通道3 · 失效保护值
PCA9685_FAIL4|-1|2200|-1||I| 通道4 · 失效保护值
PCA9685_FAIL5|-1|2200|-1||I| 通道5 · 失效保护值
PCA9685_FAIL6|-1|2200|-1||I| 通道6 · 失效保护值
PCA9685_FAIL7|-1|2200|-1||I| 通道7 · 失效保护值
PCA9685_FAIL8|-1|2200|-1||I| 通道8 · 失效保护值
PCA9685_FAIL9|-1|2200|-1||I| 通道9 · 失效保护值
PCA9685_FUNC1|||0||I| 通道1 · 功能分配
PCA9685_FUNC10|||0||I| 通道10 · 功能分配
PCA9685_FUNC11|||0||I| 通道11 · 功能分配
PCA9685_FUNC12|||0||I| 通道12 · 功能分配
PCA9685_FUNC13|||0||I| 通道13 · 功能分配
PCA9685_FUNC14|||0||I| 通道14 · 功能分配
PCA9685_FUNC15|||0||I| 通道15 · 功能分配
PCA9685_FUNC16|||0||I| 通道16 · 功能分配
PCA9685_FUNC2|||0||I| 通道2 · 功能分配
PCA9685_FUNC3|||0||I| 通道3 · 功能分配
PCA9685_FUNC4|||0||I| 通道4 · 功能分配
PCA9685_FUNC5|||0||I| 通道5 · 功能分配
PCA9685_FUNC6|||0||I| 通道6 · 功能分配
PCA9685_FUNC7|||0||I| 通道7 · 功能分配
PCA9685_FUNC8|||0||I| 通道8 · 功能分配
PCA9685_FUNC9|||0||I| 通道9 · 功能分配
PCA9685_MAX1|1600|2200|1900||I| 通道1 · 最大值
PCA9685_MAX10|1600|2200|1900||I| 通道10 · 最大值
PCA9685_MAX11|1600|2200|1900||I| 通道11 · 最大值
PCA9685_MAX12|1600|2200|1900||I| 通道12 · 最大值
PCA9685_MAX13|1600|2200|1900||I| 通道13 · 最大值
PCA9685_MAX14|1600|2200|1900||I| 通道14 · 最大值
PCA9685_MAX15|1600|2200|1900||I| 通道15 · 最大值
PCA9685_MAX16|1600|2200|1900||I| 通道16 · 最大值
PCA9685_MAX2|1600|2200|1900||I| 通道2 · 最大值
PCA9685_MAX3|1600|2200|1900||I| 通道3 · 最大值
PCA9685_MAX4|1600|2200|1900||I| 通道4 · 最大值
PCA9685_MAX5|1600|2200|1900||I| 通道5 · 最大值
PCA9685_MAX6|1600|2200|1900||I| 通道6 · 最大值
PCA9685_MAX7|1600|2200|1900||I| 通道7 · 最大值
PCA9685_MAX8|1600|2200|1900||I| 通道8 · 最大值
PCA9685_MAX9|1600|2200|1900||I| 通道9 · 最大值
PCA9685_MIN1|800|1400|1100||I| 通道1 · 最小值
PCA9685_MIN10|800|1400|1100||I| 通道10 · 最小值
PCA9685_MIN11|800|1400|1100||I| 通道11 · 最小值
PCA9685_MIN12|800|1400|1100||I| 通道12 · 最小值
PCA9685_MIN13|800|1400|1100||I| 通道13 · 最小值
PCA9685_MIN14|800|1400|1100||I| 通道14 · 最小值
PCA9685_MIN15|800|1400|1100||I| 通道15 · 最小值
PCA9685_MIN16|800|1400|1100||I| 通道16 · 最小值
PCA9685_MIN2|800|1400|1100||I| 通道2 · 最小值
PCA9685_MIN3|800|1400|1100||I| 通道3 · 最小值
PCA9685_MIN4|800|1400|1100||I| 通道4 · 最小值
PCA9685_MIN5|800|1400|1100||I| 通道5 · 最小值
PCA9685_MIN6|800|1400|1100||I| 通道6 · 最小值
PCA9685_MIN7|800|1400|1100||I| 通道7 · 最小值
PCA9685_MIN8|800|1400|1100||I| 通道8 · 最小值
PCA9685_MIN9|800|1400|1100||I| 通道9 · 最小值
PCA9685_PWM_FREQ|23.8|1525.87|50.0|||PWM 循环频率
PCA9685_REV|0|65535|0||I|CHA9685 输出逆向输出区域
PCA9685_SCHD_HZ|50.0|400.0|50.0|||PWM更新率
PCF8583_MAGNET|1|?|2||IB|PCF8583 转折(i2c)脉冲计
PCF8583_POOL|||1000000|us|IB|PCF8583 转角(i2c)池间距
PCF8583_RESET|||500000||IB|PCF8583 旋折质(i2c)脉冲重置值
PD_GRIPPER_EN|||Disabled (0)||I|启用 Payload 投递器中的 Gripper 激活
PD_GRIPPER_TO|0|?|3|s||成功控制引爆确认时间已过
PD_GRIPPER_TYPE|-1|0|0||I|Gripper 类型( 服务等)
PLD_BTOUT|0.0|50|5.0|s||目标着陆超时
PLD_FAPPR_ALT|0.0|10|0.1|m||最终接近高度
PLD_HACC_RAD|0.0|10|0.2|m||水平接受半径
PLD_MAX_SRCH|0|100|3||I|搜索最大尝试次数
PLD_SRCH_ALT|0.0|100|10.0|m||搜索高度 搜索高度
PLD_SRCH_TOUT|0.0|100|10.0|s||搜索超时
PPS_CAP_ENABLE|||Disabled (0)||IB|PPS 抓取启用
PWM_AUX_DIS1|800|2200|1000||I|AUX 通道1 · 锁定输出值
PWM_AUX_DIS10|800|2200|1000||I|AUX 通道10 · 锁定输出值
PWM_AUX_DIS11|800|2200|1000||I|AUX 通道11 · 锁定输出值
PWM_AUX_DIS2|800|2200|1000||I|AUX 通道2 · 锁定输出值
PWM_AUX_DIS3|800|2200|1000||I|AUX 通道3 · 锁定输出值
PWM_AUX_DIS4|800|2200|1000||I|AUX 通道4 · 锁定输出值
PWM_AUX_DIS5|800|2200|1000||I|AUX 通道5 · 锁定输出值
PWM_AUX_DIS6|800|2200|1000||I|AUX 通道6 · 锁定输出值
PWM_AUX_DIS7|800|2200|1000||I|AUX 通道7 · 锁定输出值
PWM_AUX_DIS8|800|2200|1000||I|AUX 通道8 · 锁定输出值
PWM_AUX_DIS9|800|2200|1000||I|AUX 通道9 · 锁定输出值
PWM_AUX_FAIL1|-1|2200|-1||I|AUX 通道1 · 失效保护值
PWM_AUX_FAIL10|-1|2200|-1||I|AUX 通道10 · 失效保护值
PWM_AUX_FAIL11|-1|2200|-1||I|AUX 通道11 · 失效保护值
PWM_AUX_FAIL2|-1|2200|-1||I|AUX 通道2 · 失效保护值
PWM_AUX_FAIL3|-1|2200|-1||I|AUX 通道3 · 失效保护值
PWM_AUX_FAIL4|-1|2200|-1||I|AUX 通道4 · 失效保护值
PWM_AUX_FAIL5|-1|2200|-1||I|AUX 通道5 · 失效保护值
PWM_AUX_FAIL6|-1|2200|-1||I|AUX 通道6 · 失效保护值
PWM_AUX_FAIL7|-1|2200|-1||I|AUX 通道7 · 失效保护值
PWM_AUX_FAIL8|-1|2200|-1||I|AUX 通道8 · 失效保护值
PWM_AUX_FAIL9|-1|2200|-1||I|AUX 通道9 · 失效保护值
PWM_AUX_FUNC1|||0||I|AUX 通道1 · 功能分配
PWM_AUX_FUNC10|||0||I|AUX 通道10 · 功能分配
PWM_AUX_FUNC11|||0||I|AUX 通道11 · 功能分配
PWM_AUX_FUNC2|||0||I|AUX 通道2 · 功能分配
PWM_AUX_FUNC3|||0||I|AUX 通道3 · 功能分配
PWM_AUX_FUNC4|||0||I|AUX 通道4 · 功能分配
PWM_AUX_FUNC5|||0||I|AUX 通道5 · 功能分配
PWM_AUX_FUNC6|||0||I|AUX 通道6 · 功能分配
PWM_AUX_FUNC7|||0||I|AUX 通道7 · 功能分配
PWM_AUX_FUNC8|||0||I|AUX 通道8 · 功能分配
PWM_AUX_FUNC9|||0||I|AUX 通道9 · 功能分配
PWM_AUX_MAX1|1600|2200|2000||I|AUX 通道1 · 最大值
PWM_AUX_MAX10|1600|2200|2000||I|AUX 通道10 · 最大值
PWM_AUX_MAX11|1600|2200|2000||I|AUX 通道11 · 最大值
PWM_AUX_MAX2|1600|2200|2000||I|AUX 通道2 · 最大值
PWM_AUX_MAX3|1600|2200|2000||I|AUX 通道3 · 最大值
PWM_AUX_MAX4|1600|2200|2000||I|AUX 通道4 · 最大值
PWM_AUX_MAX5|1600|2200|2000||I|AUX 通道5 · 最大值
PWM_AUX_MAX6|1600|2200|2000||I|AUX 通道6 · 最大值
PWM_AUX_MAX7|1600|2200|2000||I|AUX 通道7 · 最大值
PWM_AUX_MAX8|1600|2200|2000||I|AUX 通道8 · 最大值
PWM_AUX_MAX9|1600|2200|2000||I|AUX 通道9 · 最大值
PWM_AUX_MIN1|800|1400|1000||I|AUX 通道1 · 最小值
PWM_AUX_MIN10|800|1400|1000||I|AUX 通道10 · 最小值
PWM_AUX_MIN11|800|1400|1000||I|AUX 通道11 · 最小值
PWM_AUX_MIN2|800|1400|1000||I|AUX 通道2 · 最小值
PWM_AUX_MIN3|800|1400|1000||I|AUX 通道3 · 最小值
PWM_AUX_MIN4|800|1400|1000||I|AUX 通道4 · 最小值
PWM_AUX_MIN5|800|1400|1000||I|AUX 通道5 · 最小值
PWM_AUX_MIN6|800|1400|1000||I|AUX 通道6 · 最小值
PWM_AUX_MIN7|800|1400|1000||I|AUX 通道7 · 最小值
PWM_AUX_MIN8|800|1400|1000||I|AUX 通道8 · 最小值
PWM_AUX_MIN9|800|1400|1000||I|AUX 通道9 · 最小值
PWM_AUX_REV|0|2047|0||I|脉宽输出 · PWM AUX 逆向输出区域
PWM_AUX_TIM0|||400||I|脉宽输出 · PWM Aux 1-4 输出协议配置
PWM_AUX_TIM1|||400||I|脉宽输出 · PWM Aux 5-6输出协议配置
PWM_AUX_TIM2|||400||I|脉宽输出 · PWM Aux 7-8 输出协议配置
PWM_AUX_TIM3|||400||I|脉宽输出 · PWM 抓取 1-3 的输出协议配置
PWM_MAIN_DIS1|800|2200|1000||I|MAIN 通道1 · 锁定输出值
PWM_MAIN_DIS2|800|2200|1000||I|MAIN 通道2 · 锁定输出值
PWM_MAIN_DIS3|800|2200|1000||I|MAIN 通道3 · 锁定输出值
PWM_MAIN_DIS4|800|2200|1000||I|MAIN 通道4 · 锁定输出值
PWM_MAIN_DIS5|800|2200|1000||I|MAIN 通道5 · 锁定输出值
PWM_MAIN_DIS6|800|2200|1000||I|MAIN 通道6 · 锁定输出值
PWM_MAIN_DIS7|800|2200|1000||I|MAIN 通道7 · 锁定输出值
PWM_MAIN_DIS8|800|2200|1000||I|MAIN 通道8 · 锁定输出值
PWM_MAIN_FAIL1|-1|2200|-1||I|MAIN 通道1 · 失效保护值
PWM_MAIN_FAIL2|-1|2200|-1||I|MAIN 通道2 · 失效保护值
PWM_MAIN_FAIL3|-1|2200|-1||I|MAIN 通道3 · 失效保护值
PWM_MAIN_FAIL4|-1|2200|-1||I|MAIN 通道4 · 失效保护值
PWM_MAIN_FAIL5|-1|2200|-1||I|MAIN 通道5 · 失效保护值
PWM_MAIN_FAIL6|-1|2200|-1||I|MAIN 通道6 · 失效保护值
PWM_MAIN_FAIL7|-1|2200|-1||I|MAIN 通道7 · 失效保护值
PWM_MAIN_FAIL8|-1|2200|-1||I|MAIN 通道8 · 失效保护值
PWM_MAIN_FUNC1|||0||I|MAIN 通道1 · 功能分配
PWM_MAIN_FUNC2|||0||I|MAIN 通道2 · 功能分配
PWM_MAIN_FUNC3|||0||I|MAIN 通道3 · 功能分配
PWM_MAIN_FUNC4|||0||I|MAIN 通道4 · 功能分配
PWM_MAIN_FUNC5|||0||I|MAIN 通道5 · 功能分配
PWM_MAIN_FUNC6|||0||I|MAIN 通道6 · 功能分配
PWM_MAIN_FUNC7|||0||I|MAIN 通道7 · 功能分配
PWM_MAIN_FUNC8|||0||I|MAIN 通道8 · 功能分配
PWM_MAIN_MAX1|1600|2200|2000||I|MAIN 通道1 · 最大值
PWM_MAIN_MAX2|1600|2200|2000||I|MAIN 通道2 · 最大值
PWM_MAIN_MAX3|1600|2200|2000||I|MAIN 通道3 · 最大值
PWM_MAIN_MAX4|1600|2200|2000||I|MAIN 通道4 · 最大值
PWM_MAIN_MAX5|1600|2200|2000||I|MAIN 通道5 · 最大值
PWM_MAIN_MAX6|1600|2200|2000||I|MAIN 通道6 · 最大值
PWM_MAIN_MAX7|1600|2200|2000||I|MAIN 通道7 · 最大值
PWM_MAIN_MAX8|1600|2200|2000||I|MAIN 通道8 · 最大值
PWM_MAIN_MIN1|800|1400|1000||I|MAIN 通道1 · 最小值
PWM_MAIN_MIN2|800|1400|1000||I|MAIN 通道2 · 最小值
PWM_MAIN_MIN3|800|1400|1000||I|MAIN 通道3 · 最小值
PWM_MAIN_MIN4|800|1400|1000||I|MAIN 通道4 · 最小值
PWM_MAIN_MIN5|800|1400|1000||I|MAIN 通道5 · 最小值
PWM_MAIN_MIN6|800|1400|1000||I|MAIN 通道6 · 最小值
PWM_MAIN_MIN7|800|1400|1000||I|MAIN 通道7 · 最小值
PWM_MAIN_MIN8|800|1400|1000||I|MAIN 通道8 · 最小值
PWM_MAIN_REV|0|255|0||I|脉宽输出 · PWMMAM MAIN 逆向输出区域
PWM_MAIN_TIM0|||400||I|脉宽输出 · MAIN 1-2的输出协议配置
PWM_MAIN_TIM1|||400||I|脉宽输出 · MAIN 3-4的产出协议配置
PWM_MAIN_TIM2|||400||I|脉宽输出 · MAIN 5-8 输出协议配置
PWM_SBUS_MODE|||Disabled (0)||I|脉宽输出 · 停止行动
RBCLW_ADDRESS|128|135|128||I|巴士上ESC的地址
RBCLW_COUNTS_REV|1|?|1200||I|单轮革命的编码器数
RBCLW_DIS1|128|128|128||I|机械手驱动频道1 解除了价值
RBCLW_DIS2|128|128|128||I|机械手驱动频道2 解除了价值
RBCLW_FAIL1|-1|257|-1||I|机械手驱动频道1 安全无保障值
RBCLW_FAIL2|-1|257|-1||I|机械手驱动2频道 安全无虞值
RBCLW_FUNC1|||0||I|Roboclaw 驱动器频道1输出功能
RBCLW_FUNC2|||0||I|Roboclaw 驱动2频道输出功能
RBCLW_MAX1|128|256|256||I|机械驱动频道1最大值
RBCLW_MAX2|128|256|256||I|机械驱动2频道最大值
RBCLW_MIN1|1|128|1||I|机械驱动频道1最低价值
RBCLW_MIN2|1|128|1||I|机械手驱动2频道最低价值
RBCLW_REV|0|3|0||I|Roboclaw 驱动程序逆向输出区域
RBCLW_SER_CFG|||0||IB|Roboclaw司机的序列配置
RC10_DZ|0.0|100.0|0.0|||遥控通道10 · 死区
RC10_MAX|1500.0|2200.0|2000|us||遥控通道10 · 最大脉宽
RC10_MIN|800.0|1500.0|1000|us||遥控通道10 · 最小脉宽
RC10_REV|-1.0|1.0|1.0|||遥控器10 · RC 频道10倒转
RC10_TRIM|800.0|2200.0|1500|us||遥控通道10 · 中立点
RC11_DZ|0.0|100.0|0.0|||遥控通道11 · 死区
RC11_MAX|1500.0|2200.0|2000|us||遥控通道11 · 最大脉宽
RC11_MIN|800.0|1500.0|1000|us||遥控通道11 · 最小脉宽
RC11_REV|-1.0|1.0|1.0|||遥控器11 · RC频道11倒转
RC11_TRIM|800.0|2200.0|1500|us||遥控通道11 · 中立点
RC12_DZ|0.0|100.0|0.0|||遥控通道12 · 死区
RC12_MAX|1500.0|2200.0|2000|us||遥控通道12 · 最大脉宽
RC12_MIN|800.0|1500.0|1000|us||遥控通道12 · 最小脉宽
RC12_REV|-1.0|1.0|1.0|||遥控器12 · RC频道12倒转
RC12_TRIM|800.0|2200.0|1500|us||遥控通道12 · 中立点
RC13_DZ|0.0|100.0|0.0|||遥控通道13 · 死区
RC13_MAX|1500.0|2200.0|2000|us||遥控通道13 · 最大脉宽
RC13_MIN|800.0|1500.0|1000|us||遥控通道13 · 最小脉宽
RC13_REV|-1.0|1.0|1.0|||遥控器13 · RC频道13倒转
RC13_TRIM|800.0|2200.0|1500|us||遥控通道13 · 中立点
RC14_DZ|0.0|100.0|0.0|||遥控通道14 · 死区
RC14_MAX|1500.0|2200.0|2000|us||遥控通道14 · 最大脉宽
RC14_MIN|800.0|1500.0|1000|us||遥控通道14 · 最小脉宽
RC14_REV|-1.0|1.0|1.0|||遥控器14 · RC 14频道倒转
RC14_TRIM|800.0|2200.0|1500|us||遥控通道14 · 中立点
RC15_DZ|0.0|100.0|0.0|||遥控通道15 · 死区
RC15_MAX|1500.0|2200.0|2000|us||遥控通道15 · 最大脉宽
RC15_MIN|800.0|1500.0|1000|us||遥控通道15 · 最小脉宽
RC15_REV|-1.0|1.0|1.0|||遥控器15 · RC频道15倒转
RC15_TRIM|800.0|2200.0|1500|us||遥控通道15 · 中立点
RC16_DZ|0.0|100.0|0.0|||遥控通道16 · 死区
RC16_MAX|1500.0|2200.0|2000|us||遥控通道16 · 最大脉宽
RC16_MIN|800.0|1500.0|1000|us||遥控通道16 · 最小脉宽
RC16_REV|-1.0|1.0|1.0|||遥控器16 · RC16频道倒转
RC16_TRIM|800.0|2200.0|1500|us||遥控通道16 · 中立点
RC17_DZ|0.0|100.0|0.0|||遥控通道17 · 死区
RC17_MAX|1500.0|2200.0|2000|us||遥控通道17 · 最大脉宽
RC17_MIN|800.0|1500.0|1000|us||遥控通道17 · 最小脉宽
RC17_REV|-1.0|1.0|1.0|||遥控器17 · RC17频道倒转
RC17_TRIM|800.0|2200.0|1500|us||遥控通道17 · 中立点
RC18_DZ|0.0|100.0|0.0|||遥控通道18 · 死区
RC18_MAX|1500.0|2200.0|2000|us||遥控通道18 · 最大脉宽
RC18_MIN|800.0|1500.0|1000|us||遥控通道18 · 最小脉宽
RC18_REV|-1.0|1.0|1.0|||遥控器18 · RC频道18倒转
RC18_TRIM|800.0|2200.0|1500|us||遥控通道18 · 中立点
RC1_DZ|0.0|100.0|10.0|us||遥控通道1 · 死区
RC1_MAX|1500.0|2200.0|2000.0|us||遥控通道1 · 最大脉宽
RC1_MIN|800.0|1500.0|1000.0|us||遥控通道1 · 最小脉宽
RC1_REV|-1.0|1.0|1.0|||遥控器1 · RC频道1倒转
RC1_TRIM|800.0|2200.0|1500.0|us||遥控通道1 · 中立点
RC2_DZ|0.0|100.0|10.0|us||遥控通道2 · 死区
RC2_MAX|1500.0|2200.0|2000.0|us||遥控通道2 · 最大脉宽
RC2_MIN|800.0|1500.0|1000.0|us||遥控通道2 · 最小脉宽
RC2_REV|-1.0|1.0|1.0|||遥控器2 · RC频道2倒转
RC2_TRIM|800.0|2200.0|1500.0|us||遥控通道2 · 中立点
RC3_DZ|0.0|100.0|10.0|us||遥控通道3 · 死区
RC3_MAX|1500.0|2200.0|2000|us||遥控通道3 · 最大脉宽
RC3_MIN|800.0|1500.0|1000|us||遥控通道3 · 最小脉宽
RC3_REV|-1.0|1.0|1.0|||遥控器3 · RC频道3倒转
RC3_TRIM|800.0|2200.0|1500|us||遥控通道3 · 中立点
RC4_DZ|0.0|100.0|10.0|us||遥控通道4 · 死区
RC4_MAX|1500.0|2200.0|2000|us||遥控通道4 · 最大脉宽
RC4_MIN|800.0|1500.0|1000|us||遥控通道4 · 最小脉宽
RC4_REV|-1.0|1.0|1.0|||遥控器4 · RC频道4倒转
RC4_TRIM|800.0|2200.0|1500|us||遥控通道4 · 中立点
RC5_DZ|0.0|100.0|10.0|||遥控通道5 · 死区
RC5_MAX|1500.0|2200.0|2000|us||遥控通道5 · 最大脉宽
RC5_MIN|800.0|1500.0|1000|us||遥控通道5 · 最小脉宽
RC5_REV|-1.0|1.0|1.0|||遥控器5 · RC频道5倒转
RC5_TRIM|800.0|2200.0|1500|us||遥控通道5 · 中立点
RC6_DZ|0.0|100.0|10.0|||遥控通道6 · 死区
RC6_MAX|1500.0|2200.0|2000|us||遥控通道6 · 最大脉宽
RC6_MIN|800.0|1500.0|1000|us||遥控通道6 · 最小脉宽
RC6_REV|-1.0|1.0|1.0|||遥控器6 · RC频道6倒转
RC6_TRIM|800.0|2200.0|1500|us||遥控通道6 · 中立点
RC7_DZ|0.0|100.0|10.0|||遥控通道7 · 死区
RC7_MAX|1500.0|2200.0|2000|us||遥控通道7 · 最大脉宽
RC7_MIN|800.0|1500.0|1000|us||遥控通道7 · 最小脉宽
RC7_REV|-1.0|1.0|1.0|||遥控器7 · RC 7频道倒转
RC7_TRIM|800.0|2200.0|1500|us||遥控通道7 · 中立点
RC8_DZ|0.0|100.0|10.0|||遥控通道8 · 死区
RC8_MAX|1500.0|2200.0|2000|us||遥控通道8 · 最大脉宽
RC8_MIN|800.0|1500.0|1000|us||遥控通道8 · 最小脉宽
RC8_REV|-1.0|1.0|1.0|||遥控器8 · RC8频道倒转
RC8_TRIM|800.0|2200.0|1500|us||遥控通道8 · 中立点
RC9_DZ|0.0|100.0|0.0|||遥控通道9 · 死区
RC9_MAX|1500.0|2200.0|2000|us||遥控通道9 · 最大脉宽
RC9_MIN|800.0|1500.0|1000|us||遥控通道9 · 最小脉宽
RC9_REV|-1.0|1.0|1.0|||遥控器9 · RC频道9倒转
RC9_TRIM|800.0|2200.0|1500|us||遥控通道9 · 中立点
RC_ARMSWITCH_TH|-1|1|0.75|||遥控器 · 手臂开关的临界值
RC_CHAN_CNT|0|18|0||I|遥控器 · RC 频道计数
RC_CRSF_PRT_CFG|||0||IB|遥控器 · CRSF RC 输入驱动器的序列配置
RC_CRSF_TEL_EN|||Disabled (0)||I|遥控器 · 交叉射击 RC 遥测启动
RC_ENG_MOT_TH|-1|1|0.75|||遥控器 · 选择主要机动车辆的临界值
RC_FAILS_THR|0|2200|0|us|I|遥控器 · 安全频道PWM临界值
RC_GEAR_TH|-1|1|0.75|||遥控器 · 起落架开关的门槛值
RC_INPUT_PROTO|-1|7|-1||I|遥控器 · RC投入议定书
RC_KILLSWITCH_TH|-1|1|0.75|||遥控器 · 切换开关的临界值
RC_LOITER_TH|-1|1|0.75|||遥控器 · 选择游荡模式的阈值
RC_MAP_ACRO_SW|0|18|0||I|遥控器 · 缩写开关频道( 折旧)
RC_MAP_ARM_SW|0|18|0||I|遥控器 · 手臂开关频道
RC_MAP_AUX1|0|18|0||I|遥控器 · AUX1 过路RC频道
RC_MAP_AUX2|0|18|0||I|遥控器 · AUX2 过路RC频道
RC_MAP_AUX3|0|18|0||I|遥控器 · 过路RC频道
RC_MAP_AUX4|0|18|0||I|遥控器 · 过路RC频道
RC_MAP_AUX5|0|18|0||I|遥控器 · ER频道
RC_MAP_AUX6|0|18|0||I|遥控器 · AC频道
RC_MAP_ENG_MOT|0|18|0||I|遥控器 · RC频道使用主发动机(直升机)
RC_MAP_FAILSAFE|0|18|0||I|遥控器 · 安全无虞的频道制图
RC_MAP_FLAPS|0|18|0||I|遥控器 · 平板频道
RC_MAP_FLTMODE|0|18|0||I|遥控器 · 选择单一频道飞行模式
RC_MAP_FLTM_BTN|0|258048|0||I|遥控器 · 按钮飞行模式选择
RC_MAP_GEAR_SW|0|18|0||I|遥控器 · 着陆装置开关频道
RC_MAP_KILL_SW|0|18|0||I|遥控器 · 紧急断电频道
RC_MAP_LOITER_SW|0|18|0||I|遥控器 · 路特开关频道
RC_MAP_MAN_SW|0|18|0||I|遥控器 · 手工开关频道绘图(折旧)
RC_MAP_MODE_SW|0|18|0||I|遥控器 · 模式开关频道映射( 折旧)
RC_MAP_OFFB_SW|0|18|0||I|遥控器 · 离机开关频道
RC_MAP_PARAM1|0|18|0||I|遥控器 · 计算机1调频频道
RC_MAP_PARAM2|0|18|0||I|遥控器 · 帕拉姆2调频频道
RC_MAP_PARAM3|0|18|0||I|遥控器 · 计算机3调频频道
RC_MAP_PITCH|0|18|0||I|遥控器 · 管道控制频道制图
RC_MAP_POSCTL_SW|0|18|0||I|遥控器 · 位置控制开关通道( 折旧)
RC_MAP_RATT_SW|0|18|0||I|遥控器 · 流度开关通道( 衰变)
RC_MAP_RETURN_SW|0|18|0||I|遥控器 · 返回开关频道
RC_MAP_ROLL|0|18|0||I|遥控器 · 控制系统频道的制图
RC_MAP_STAB_SW|0|18|0||I|遥控器 · 稳定开关频道映射( 折旧)
RC_MAP_THROTTLE|0|18|0||I|遥控器 · 喉管控制频道的测绘
RC_MAP_TRANS_SW|0|18|0||I|遥控器 · VTOL 过渡开关频道制图
RC_MAP_YAW|0|18|0||I|遥控器 · 亚乌控制频道的制图
RC_OFFB_TH|-1|1|0.75|||遥控器 · 选择离机模式的阈值
RC_PORT_CONFIG|||300||IB|遥控器 · RC 输入驱动器的序列配置
RC_RETURN_TH|-1|1|0.75|||遥控器 · 选择返回发射模式的阈值
RC_RSSI_PWM_CHAN|0|18|0||I|遥控器 · PWM 提供RSSI的输入频道
RC_RSSI_PWM_MAX|0|2000|2000||I|遥控器 · RSSI 读取的最大输入值
RC_RSSI_PWM_MIN|0|2000|1000||I|遥控器 · RSSI 读取的最小输入值
RC_TRANS_TH|-1|1|0.75|||遥控器 · VTOL过渡转换开关的门槛值
RDD_ANG_SCALE|0|1|1|||手动角速度比例尺
RDD_I_ANG_VEL|0|100|0|||角速度控制器的集成收益
RDD_I_SPEED|0|100|0|||地面速度控制器的全元收益
RDD_MAX_ACCEL|0|100|0.5|m/s^2||最大加速度
RDD_MAX_JERK|0|100|0.5|m/s^3||最大个屁
RDD_P_ANG_VEL|0|100|1|||角速度控制器的成比例增益
RDD_P_HEADING|0|100|1|||标题控制器的按比例收益
RDD_P_SPEED|0|100|1|||速度控制器的比例增益
RDD_SPEED_SCALE|0|1|1|||手工速度缩放
RDD_WHEEL_BASE|0.001|100|0.5|m||轮式基地
RDD_WHEEL_RADIUS|0.001|100|0.1|m||轮半径
RDD_WHEEL_SPEED|0|100|0.3|rad/s||最大轮速
RTL_APPR_FORCE|||Disabled (0)||I|RTL部队接近着陆
RTL_CONE_ANG|0|90|45|deg|I|返回模式高度锥形半角形
RTL_DESCEND_ALT|0|?|30.|m||返回模式游荡高度
RTL_LAND_DELAY|-1|?|0.0|s||返回模式延迟
RTL_LOITER_RAD|25|?|80.0|m||极地降下时的 低端半径
RTL_MIN_DIST|0.5|?|10.0|m||从返回点开始的水平半径, 适用于返回模式的特殊规则
RTL_PLD_MD|||0||I|RTL 精确地面模式
RTL_RETURN_ALT|0|?|60.|m||返回模式返回高度
RTL_TIME_FACTOR|1.0|2.0|1.1|||RTL 估计时间安全比值系数
RTL_TIME_MARGIN|0|3600|100|s|I|RTL 估计安全差额(减)
RTL_TYPE|||0||I|返回类型
RWTO_HDG|0|1|0||I|指定跑道起飞时应保持哪个航向
RWTO_MAX_THR|0.0|1.0|1.0|norm||滑跑起飞油门上限
RWTO_NPFG_PERIOD|1.0|100.0|5.0|s||国家PFG在跑道上时段
RWTO_NUDGE|||Enabled (1)||I|启用 yaw 棍在跑道的地滚期间 使用 yaw 棍来给方向盘打转
RWTO_PSP|-10.0|20.0|0.0|deg||到达起飞前的旋转飞行速度之前,出租车/出租车期间的切片定点
RWTO_RAMP_TIME|1.0|15.0|2.0|s||托勒特加速跑道起飞时间
RWTO_ROT_AIRSPD|-1.0|?|-1.0|m/s||起飞旋转空速
RWTO_ROT_TIME|0.1|?|1.0|s||起飞轮调时间
RWTO_TKOFF|||Disabled (0)||I|起跑跑道上起落架
SDLOG_ALGORITHM|||2||I|日志文件加密算法
SDLOG_BOOT_BAT|||Disabled (0)||I|电池专用测井
SDLOG_DIRS_MAX|0|1000|0||IB|要保存的最大日志目录数
SDLOG_EXCH_KEY|0|255|1||I|日志文件加密密钥交换密钥
SDLOG_KEY|0|255|2||I|日志文件加密密钥索引
SDLOG_MISSION|||0||IB|任务日志
SDLOG_MODE|||0||IB|测井模式
SDLOG_PROFILE|0|2047|1||IB|日志主题配置( 整数位位图)
SDLOG_UTC_OFFSET|-1000|1000|0|min|I|通勤时
SDLOG_UUID|||Enabled (1)||I|日志用户UUID
SENS_AFBR_HYSTER|1|10|1|m|I|传感器 · AFBR 射线短距离/长距离阈值
SENS_AFBR_L_RATE|1|100|25||I|传感器 · AFBR 远程射程率
SENS_AFBR_MODE|0|3|0||IB|传感器 · AFBR 射线仪模式
SENS_AFBR_S_RATE|1|100|50||I|传感器 · AFBR 射线短距离速率
SENS_AFBR_THRESH|1|50|4|m|I|传感器 · AFBR 射线短距离/长距离阈值
SENS_BARO_QNH|500|1500|1013.25|hPa||传感器 · 气压计的QNH
SENS_BARO_RATE|1|200|20.0|Hz||传感器 · 最高烧烤率
SENS_BOARD_ROT|-1|40|0||IB|传感器 · 董事会轮换
SENS_BOARD_X_OFF|||0.0|deg||传感器 · 执行委员会(经常预算)
SENS_BOARD_Y_OFF|||0.0|deg||传感器 · 轮流 Y(惠给金)
SENS_BOARD_Z_OFF|||0.0|deg||传感器 · 轮流委员会Z
SENS_CM8JL65_CFG|||0||IB|传感器 · Lanbao PSK-CM8JL65-CC5的序列配置
SENS_CM8JL65_R_0|||25||I|传感器 · 远距离感应器旋转
SENS_DPRES_ANSC|||0|||传感器 · 不同压力传感器模拟缩放
SENS_DPRES_OFF|||0.0|||传感器 · 差异压力传感器偏移
SENS_EN_ADIS164X|0|1|0||IB|传感器 · 模拟设备 ASDIS16448 IMU(外部 SPI)
SENS_EN_ADIS165X|||Disabled (0)||IB|传感器 · 模拟设备 ASDIS16507 IMU(外部 SPI)
SENS_EN_ARSPDSIM|0|1|0||IB|传感器 · 启用模拟的空气速度传感器实例
SENS_EN_ASP5033|||Disabled (0)||IB|传感器 · ASP5033 差分压力传感器(外部I2C)
SENS_EN_BAROSIM|0|1|0||IB|传感器 · 启用模拟气压计传感器实例
SENS_EN_BATT|||Disabled (0)||IB|传感器 · SMBUS 智能电池驱动器BQ40Z50和BQ40Z80
SENS_EN_ETSASPD|||Disabled (0)||IB|传感器 · 鹰树空速传感器(I2C外部)
SENS_EN_GPSSIM|0|1|0||IB|传感器 · 启用模拟GPS定时
SENS_EN_INA220|||Disabled (0)||IB|传感器 · 启用 INA220 电源监视器
SENS_EN_INA226|||Disabled (0)||IB|传感器 · 启用 INA226 电源监视器
SENS_EN_INA228|||Disabled (0)||IB|传感器 · 启用 INA228 电源监视器
SENS_EN_INA238|||Disabled (0)||IB|传感器 · 启用 INA238 电源监视器
SENS_EN_IRLOCK|||Disabled (0)||IB|传感器 · IR-Lockk传感器(外部I2C)
SENS_EN_LL40LS|0|2|0||IB|传感器 · 利达尔-利特(LL40LS)
SENS_EN_MAGSIM|0|1|0||IB|传感器 · 启用模拟磁力计传感器实例
SENS_EN_MB12XX|||Disabled (0)||IB|超声测距开关
SENS_EN_MPDT|0|1|0||IB|传感器 · 启用 Mappydot 区域范围显示器 (i2c)
SENS_EN_MS4515|||Disabled (0)||IB|传感器 · STO4515 差分压力传感器(外部I2C)
SENS_EN_MS4525DO|||Disabled (0)||IB|传感器 · TE MS4525DO 差分压力传感器(外部I2C)
SENS_EN_MS5525DS|||Disabled (0)||IB|传感器 · MS5525DSO 差分压力传感器(外部I2C)
SENS_EN_PAA3905|||Disabled (0)||IB|传感器 · PAA3905 光学流动
SENS_EN_PAW3902|||Disabled (0)||IB|传感器 · PAW3902/PAW3903 光学流动
SENS_EN_PCF8583|0|1|0||IB|传感器 · PCF8583 耐用驱动器
SENS_EN_PGA460|||Disabled (0)||IB|传感器 · PGA460 超声波驱动器(PGA460)
SENS_EN_PMW3901|||Disabled (0)||IB|传感器 · PMW3901 光学流动
SENS_EN_PX4FLOW|||Disabled (0)||IB|传感器 · PX4 流动光学流动
SENS_EN_SDP3X|||Disabled (0)||IB|传感器 · SDP3X差分压力传感器(外部I2C)
SENS_EN_SF0X|||1||IB|激光测距开关
SENS_EN_SF1XX|0|6|0||IB|传感器 · 轻型SF1xx/SF20/LW20激光测距仪(i2c)
SENS_EN_SF45_CFG|||102||IB|传感器 · 轻型SF45射线仪(序列)的系列配置
SENS_EN_SHT3X|||Disabled (0)||IB|传感器 · 温度和湿度
SENS_EN_SPL06|||Disabled (0)||IB|传感器 · Goertek SPL06 气压计(外部I2C)
SENS_EN_SR05|||Disabled (0)||IB|超声测距开关
SENS_EN_TF02PRO|||Disabled (0)||IB|传感器 · TF02 Pro 远程感应器(i2c)
SENS_EN_THERMAL|||-1||I|传感器 · 感应温度的热控制
SENS_EN_TRANGER|0|3|0||IB|传感器 · Teraranger 射线射线闪光灯(i2c)
SENS_EN_VL53L0X|||Disabled (0)||IB|传感器 · VL53L0X 远程传感器
SENS_EN_VL53L1X|||Disabled (0)||IB|传感器 · VL53L1X远程传感器
SENS_EXT_I2C_PRB|||Enabled (1)||I|传感器 · 外部 I2C 探测器
SENS_FLOW_MAXHGT|1.0|100.0|100.|m||传感器 · 依靠光学流时,最大高度在地面上
SENS_FLOW_MAXR|1.0|?|8.|rad/s||传感器 · 最大角流速的磁度,由光学流感应器可靠测量
SENS_FLOW_MINHGT|0.0|1.0|0.08|m||传感器 · 依靠光学流时,地面上的最低高度
SENS_FLOW_RATE|1|200|70.0|Hz|B|传感器 · 光流最大速率
SENS_FLOW_ROT|||0||I|传感器 · 光学流动旋转
SENS_FTX_CFG|||0||IB|传感器 · FT技术数字风感应器(序列)的序列配置
SENS_GPS_MASK|0|7|7||I|传感器 · 多功能全球定位系统混合控制面具
SENS_GPS_PRIME|-1|1|0||I|传感器 · 多全球定位系统初级实例
SENS_GPS_TAU|1.0|100.0|10.0|s||传感器 · 多全球定位系统混合时间常数
SENS_IMU_AUTOCAL|||Enabled (1)||I|传感器 · IMU 自动校准
SENS_IMU_CLPNOTI|||Enabled (1)||I|传感器 · IMU通知剪报
SENS_IMU_MODE|||1||IB|传感器 · 传感器中枢IMU模式
SENS_IMU_TEMP|0|85.0|55.0|celcius||传感器 · 目标温度
SENS_IMU_TEMP_FF|0|1.0|0.05|%||传感器 · IMU 热器控制器进料向前值
SENS_IMU_TEMP_I|0|1.0|0.025|us/C||传感器 · IMU 热器控制器集成器增益值
SENS_IMU_TEMP_P|0|2.0|1.0|us/C||传感器 · IMU 热器控制器按比例收益值
SENS_INT_BARO_EN|||Enabled (1)||IB|传感器 · 启用内部气压计
SENS_LEDDAR1_CFG|||0||IB|传感器 · 里达·奥内射线员的序列配置
SENS_MAG_AUTOCAL|||Enabled (1)||I|传感器 · 磁力计自动校准
SENS_MAG_AUTOROT|||Enabled (1)||I|传感器 · 自动设置外部旋转
SENS_MAG_MODE|||1||IB|传感器 · 传感器枢纽磁共模式
SENS_MAG_RATE|1|200|15.0|Hz|B|传感器 · 最高电压
SENS_MAG_SIDES|34|63|63||I|传感器 · 选择弹夹边进行校准
SENS_MB12_0_ROT|0|7|0||IB|传感器 · 最大波星 MB12XX 传感器 0 旋转
SENS_MB12_10_ROT|0|7|0||IB|传感器 · 马克思波提克斯 MB12XX 传感器 10 旋转
SENS_MB12_11_ROT|0|7|0||IB|传感器 · MaxBotix MB12XX 传感器12 旋转
SENS_MB12_1_ROT|0|7|0||IB|传感器 · 最大波星 MB12XX 传感器 1 旋转
SENS_MB12_2_ROT|0|7|0||IB|传感器 · 最大波星 MB12XX 传感器 2 旋转
SENS_MB12_3_ROT|0|7|0||IB|传感器 · 最大波星 MB12XX 传感器 3 旋转
SENS_MB12_4_ROT|0|7|0||IB|传感器 · 最大波星 MB12XX 传感器 4 旋转
SENS_MB12_5_ROT|0|7|0||IB|传感器 · 最大波星 MB12XX 传感器 5 旋转
SENS_MB12_6_ROT|0|7|0||IB|传感器 · 马克斯波提克斯 MB12XX 传感器 6 旋转
SENS_MB12_7_ROT|0|7|0||IB|传感器 · 最大波星MB12XX传感器 7旋转
SENS_MB12_8_ROT|0|7|0||IB|传感器 · 最大波星MB12XX传感器 8轮转
SENS_MB12_9_ROT|0|7|0||IB|传感器 · MaxBotix MB12XX 传感器 9 旋转
SENS_MPDT0_ROT|0|7|0||IB|传感器 · 旋转
SENS_MPDT10_ROT|0|7|0||IB|传感器 · 10号旋转
SENS_MPDT11_ROT|0|7|0||IB|传感器 · 12号旋转
SENS_MPDT1_ROT|0|7|0||IB|传感器 · 麦克多传感器1旋转
SENS_MPDT2_ROT|0|7|0||IB|传感器 · 麦克多传感器2旋转
SENS_MPDT3_ROT|0|7|0||IB|传感器 · 麦克多感应器3旋转
SENS_MPDT4_ROT|0|7|0||IB|传感器 · 旋转四号麦皮点感应器
SENS_MPDT5_ROT|0|7|0||IB|传感器 · 旋转5号磁点传感器
SENS_MPDT6_ROT|0|7|0||IB|传感器 · 6号麦小点传感器旋转
SENS_MPDT7_ROT|0|7|0||IB|传感器 · 7号麦皮多传感器旋转
SENS_MPDT8_ROT|0|7|0||IB|传感器 · 麦克多传感器8旋转
SENS_MPDT9_ROT|0|7|0||IB|传感器 · 麦克多感应器9旋转
SENS_OR_ADIS164X|0|101|0||IB|传感器 · 模拟设备 ATIS16448 IMU 方向(外部 SPI)
SENS_SF0X_CFG|||0||IB|传感器 · 轻型软件激光射线成像器(序列)的序列配置
SENS_TEMP_ID|||0||I|传感器 · 目标IMU设备ID 以调节温度
SENS_TFLOW_CFG|||0||IB|传感器 · ThoneFlow-3901U光学流感应器的序列配置
SENS_TFMINI_CFG|||0||IB|传感器 · Benewake TFMIN 射程定位器的序列配置
SENS_ULAND_CFG|||0||IB|传感器 · uLanding雷达的序列配置
SENS_VN_CFG|||0||IB|传感器 · 矢量Nav的序列配置(VN-100、VN-200、VN-300)
SEP_AUTO_CONFIG|||Enabled (1)||I|切换自动接收器配置
SEP_CONST_USAGE|0|63|0||I|使用不同的星座
SEP_DUMP_COMM|0|3|0||I|定位定位数据
SEP_HARDW_SETUP|0|1|0||I|硬件的设置和预期使用
SEP_LOG_FORCE|||Disabled (0)||I|是否覆盖或添加到现有的日志中
SEP_LOG_HZ|0|10|0||I|接收器的测距频率
SEP_LOG_LEVEL|0|3|2||I|接收器的登录级别
SEP_OUTP_HZ|0|3|1||I|空间生物基金主要区块输出频率
SEP_PITCH_OFFS|-90|90|0|deg||双天线全球定位系统冲销
SEP_PORT1_CFG|||0||IB|GPS港口的序列配置
SEP_PORT2_CFG|||0||IB|二级全球定位系统港口的序列配置
SEP_SAT_INFO|||Disabled (0)||I|启用 sat info
SEP_STREAM_LOG|1|10|2||I|自动配置期间使用的测序流
SEP_STREAM_MAIN|1|10|1||I|自动配置时使用的主流
SEP_YAW_OFFS|-360|360|0|deg||双天线全球定位系统,标题/Yaw
SER_EXT2_BAUD|||57600||IB|包纳特为EXT2序列港口
SER_GPS1_BAUD|||0||IB|包德格拉德为GPS 1 连流港口
SER_GPS2_BAUD|||0||IB|包德格拉底为GPS 2序列港口
SER_GPS3_BAUD|||0||IB|包德格拉特为GPS3连流港口
SER_MXS_BAUD|0|10|5||IB|MXS 连续通信包德费率
SER_RC_BAUD|||0||IB|无线电控制中心连港的包拉德瑞特
SER_TEL1_BAUD|||57600||IB|包拉特为TELEM 1 连流港口
SER_TEL2_BAUD|||921600||IB|包拉特为TELEM 2 连流港口
SER_TEL3_BAUD|||57600||IB|包拉特为TELEM 3 连流港口
SER_TEL4_BAUD|||57600||IB|TELEM/SERIAL 4 连续港口的包拉特
SER_URT6_BAUD|||57600||IB|包拉德拉特为UART 6 中继港口
SER_WIFI_BAUD|||1||IB|鲍德拉特为维菲港中途港服务
SF1XX_MODE|0|2|1||I|灯具SF1xx/SF20/LW20操作模式
SF45_ORIENT_CFG|||0||I|直直方向或向下方向
SF45_UPDATE_CFG|||1||I|Hz更新费率
SF45_YAW_CFG|||0||I|向前或向后 向后的感官
SIH_DISTSNSR_MAX|0.0|1000.0|100.0|m||距离感应器最大射程
SIH_DISTSNSR_MIN|0.0|10.0|0.0|m||远距离传感器最低射程
SIH_DISTSNSR_OVR|||-1.0|m||如果 0 表示远感应测量值将被此值覆盖
SIH_IXX|0.0|?|0.025|kg m^2||车辆惯性大约X轴
SIH_IXY|||0.0|kg m^2||车辆交叉性惯性xy
SIH_IXZ|||0.0|kg m^2||车辆交叉术语惯性xz
SIH_IYY|0.0|?|0.025|kg m^2||车辆关于Y轴的惰性
SIH_IYZ|||0.0|kg m^2||车辆跨术语惯性YZ
SIH_IZZ|0.0|?|0.030|kg m^2||车辆对Z轴的惰性
SIH_KDV|0.0|?|1.0|N/(m/s)||最先点的拖动系数
SIH_KDW|0.0|?|0.025|Nm/(rad/s)||角达姆伯系数第一顺序
SIH_LOC_H0|-420.0|8848.0|32.34|m||初始AMSL地面高度
SIH_LOC_LAT0|-850000000|850000000|454671160|deg*1e7|I|初始大地测量纬度
SIH_LOC_LON0|-1800000000|1800000000|-737578370|deg*1e7|I|初始大地测量经度
SIH_L_PITCH|0.0|?|0.2|m||切开臂
SIH_L_ROLL|0.0|?|0.2|m||平滑的绳索
SIH_MASS|0.0|?|1.0|kg||车质量
SIH_Q_MAX|0.0|?|0.1|Nm||麦克斯螺旋桨式扭扭力
SIH_T_MAX|0.0|?|5.0|N||最大螺旋桨推进力
SIH_T_TAU|||0.05|s||常数陶尔时值
SIH_VEHICLE_TYPE|||0||IB|车辆类型
SIM_ARSPD_FAIL|0|1|0||IB|仿真 · 动态模拟速度传感器实例的故障
SIM_BARO_OFF_P|||0.0|||仿真 · 模拟气压计压力偏移
SIM_BARO_OFF_T|||0.0|celcius||仿真 · 模拟气压计温度偏移
SIM_BAT_DRAIN|1|86400|60|s||仿真 · 电池抽水间隙
SIM_BAT_ENABLE|||Enabled (1)||I|仿真 · 模拟电池已启用
SIM_BAT_MIN_PCT|0|100|50.0|%||仿真 · 电池模拟器最小百分比
SIM_GPS_USED|0|50|10||I|仿真 · 使用的卫星模拟全球定位系统数目
SIM_GZ_EC_DIS1|0|1000|0||I|仿真 · SIM_GZ ESC 1 解除了价值
SIM_GZ_EC_DIS2|0|1000|0||I|仿真 · SIM_GZ ESC 2 解除了价值
SIM_GZ_EC_DIS3|0|1000|0||I|仿真 · SIM_GZ ESC 3 解除了价值
SIM_GZ_EC_DIS4|0|1000|0||I|仿真 · SIM_GZ ESC 4 解除了价值
SIM_GZ_EC_DIS5|0|1000|0||I|仿真 · SIM_GZ ESC 5 解除了价值
SIM_GZ_EC_DIS6|0|1000|0||I|仿真 · SIM_GZ ESC 6 解除了价值
SIM_GZ_EC_DIS7|0|1000|0||I|仿真 · SIM_GZ ESC 7 解除了价值
SIM_GZ_EC_DIS8|0|1000|0||I|仿真 · SIM_GZ ESC 8 解除价值
SIM_GZ_EC_FAIL1|-1|1000|-1||I|仿真 · SIM_GZ ESC 1 救生系统1 安全价值
SIM_GZ_EC_FAIL2|-1|1000|-1||I|仿真 · SIM_GZ ESC 2 救生系统2 安全价值
SIM_GZ_EC_FAIL3|-1|1000|-1||I|仿真 · SIM_GZ ESC 3 安全无虞值
SIM_GZ_EC_FAIL4|-1|1000|-1||I|仿真 · SIM_GZ ESC 4 安全无虞值
SIM_GZ_EC_FAIL5|-1|1000|-1||I|仿真 · SIM_GZ ESC 5 安全无虞值
SIM_GZ_EC_FAIL6|-1|1000|-1||I|仿真 · SIM_GZ ESC 6 安全无虞值
SIM_GZ_EC_FAIL7|-1|1000|-1||I|仿真 · SIM_GZ ESC 7 安全无虞值
SIM_GZ_EC_FAIL8|-1|1000|-1||I|仿真 · SIM_GZ ESC 8 救生系统8 安全价值
SIM_GZ_EC_FUNC1|||0||I|仿真 · SIM_GZ ESC 1 输出函数
SIM_GZ_EC_FUNC2|||0||I|仿真 · SIM_GZ ESC 2 输出函数
SIM_GZ_EC_FUNC3|||0||I|仿真 · SIM_GZ ESC 3 输出函数
SIM_GZ_EC_FUNC4|||0||I|仿真 · SIM_GZ ESC 4 输出函数
SIM_GZ_EC_FUNC5|||0||I|仿真 · SIM_GZ ESC 5 输出功能
SIM_GZ_EC_FUNC6|||0||I|仿真 · SIM_GZ ESC 6 输出功能
SIM_GZ_EC_FUNC7|||0||I|仿真 · SIM_GZ ESC 7 输出功能
SIM_GZ_EC_FUNC8|||0||I|仿真 · SIM_GZ ESC 8 输出功能
SIM_GZ_EC_MAX1|0|1000|1000||I|仿真 · SIM_GZ ESC 1 最高值
SIM_GZ_EC_MAX2|0|1000|1000||I|仿真 · SIM_GZ ESC 2 最高值
SIM_GZ_EC_MAX3|0|1000|1000||I|仿真 · SIM_GZ ESC 3 最高值
SIM_GZ_EC_MAX4|0|1000|1000||I|仿真 · SIM_GZ ESC 4 最大值
SIM_GZ_EC_MAX5|0|1000|1000||I|仿真 · SIM_GZ ESC 5 最高值
SIM_GZ_EC_MAX6|0|1000|1000||I|仿真 · SIM_GZ ESC 6 最大值
SIM_GZ_EC_MAX7|0|1000|1000||I|仿真 · SIM_GZ ESC 7 最高值
SIM_GZ_EC_MAX8|0|1000|1000||I|仿真 · SIM_GZ ESC 8 最高值
SIM_GZ_EC_MIN1|0|1000|0||I|仿真 · SIM_GZ ESC 1 最低价值
SIM_GZ_EC_MIN2|0|1000|0||I|仿真 · SIM_GZ ESC 2 最低价值
SIM_GZ_EC_MIN3|0|1000|0||I|仿真 · SIM_GZ ESC 3 最低价值
SIM_GZ_EC_MIN4|0|1000|0||I|仿真 · SIM_GZ ESC 4 最低价值
SIM_GZ_EC_MIN5|0|1000|0||I|仿真 · SIM_GZ ESC 5 最低价值
SIM_GZ_EC_MIN6|0|1000|0||I|仿真 · SIM_GZ ESC 6 最低价值
SIM_GZ_EC_MIN7|0|1000|0||I|仿真 · SIM_GZ ESC 7 最低价值
SIM_GZ_EC_MIN8|0|1000|0||I|仿真 · SIM_GZ ESC 8 最低价值
SIM_GZ_EC_REV|0|255|0||I|仿真 · SIM_GZ 的反向输出区域
SIM_GZ_EN|||Disabled (0)||IB|仿真 · 模拟加泽博桥启动
SIM_GZ_SV_DIS1|0|1000|500||I|仿真 · SIM_GZ Servo 1 解除了价值
SIM_GZ_SV_DIS2|0|1000|500||I|仿真 · SIM_GZ Servo 2 解除了价值
SIM_GZ_SV_DIS3|0|1000|500||I|仿真 · SIM_GZ Servo 3 解除了价值
SIM_GZ_SV_DIS4|0|1000|500||I|仿真 · SIM_GZ Servo 4 解除价值
SIM_GZ_SV_DIS5|0|1000|500||I|仿真 · SIM_GZ Servo 5 解除价值
SIM_GZ_SV_DIS6|0|1000|500||I|仿真 · SIM_GZ Servo 6 解除价值
SIM_GZ_SV_DIS7|0|1000|500||I|仿真 · SIM_GZ Servo 7 解除了价值
SIM_GZ_SV_DIS8|0|1000|500||I|仿真 · SIM_GZ Servo 8 解除了价值
SIM_GZ_SV_FAIL1|-1|1000|-1||I|仿真 · SIM_GZ Servo 1 安全值
SIM_GZ_SV_FAIL2|-1|1000|-1||I|仿真 · SIM_GZ Servo 2 救生价值
SIM_GZ_SV_FAIL3|-1|1000|-1||I|仿真 · SIM_GZ Servo 3 安全价值
SIM_GZ_SV_FAIL4|-1|1000|-1||I|仿真 · SIM_GZ Servo 4 不安全值
SIM_GZ_SV_FAIL5|-1|1000|-1||I|仿真 · SIM_GZ Servo 5 安全无虞值
SIM_GZ_SV_FAIL6|-1|1000|-1||I|仿真 · SIM_GZ Servo 6 安全无虞值
SIM_GZ_SV_FAIL7|-1|1000|-1||I|仿真 · SIM_GZ Servo 7 安全无虞值
SIM_GZ_SV_FAIL8|-1|1000|-1||I|仿真 · SIM_GZ Servo 8 救生价值
SIM_GZ_SV_FUNC1|||0||I|仿真 · SIM_GZ Servo 1 输出函数
SIM_GZ_SV_FUNC2|||0||I|仿真 · SIM_GZ Servo 2 输出函数
SIM_GZ_SV_FUNC3|||0||I|仿真 · SIM_GZ Servo 3 输出函数
SIM_GZ_SV_FUNC4|||0||I|仿真 · SIM_GZ Servo 4 输出函数
SIM_GZ_SV_FUNC5|||0||I|仿真 · SIM_GZ Servo 5 输出函数
SIM_GZ_SV_FUNC6|||0||I|仿真 · SIM_GZ Servo 6 输出函数
SIM_GZ_SV_FUNC7|||0||I|仿真 · SIM_GZ Servo 7 输出函数
SIM_GZ_SV_FUNC8|||0||I|仿真 · SIM_GZ Servo 8 输出函数
SIM_GZ_SV_MAX1|0|1000|1000||I|仿真 · SIM_GZ Servo 1 最大值
SIM_GZ_SV_MAX2|0|1000|1000||I|仿真 · SIM_GZ Servo 2 最高值
SIM_GZ_SV_MAX3|0|1000|1000||I|仿真 · SIM_GZ Servo 3 最大值
SIM_GZ_SV_MAX4|0|1000|1000||I|仿真 · SIM_GZ Servo 4 最大值
SIM_GZ_SV_MAX5|0|1000|1000||I|仿真 · SIM_GZ Servo 5 最高值
SIM_GZ_SV_MAX6|0|1000|1000||I|仿真 · SIM_GZ Servo 6 最大值 6
SIM_GZ_SV_MAX7|0|1000|1000||I|仿真 · SIM_GZ Servo 7 最高值
SIM_GZ_SV_MAX8|0|1000|1000||I|仿真 · SIM_GZ Servo 8 最高值
SIM_GZ_SV_MIN1|0|1000|0||I|仿真 · SIM_GZ Servo 1 最低价值
SIM_GZ_SV_MIN2|0|1000|0||I|仿真 · SIM_GZ Servo 2 最低价值
SIM_GZ_SV_MIN3|0|1000|0||I|仿真 · SIM_GZ Servo 3 最低价值
SIM_GZ_SV_MIN4|0|1000|0||I|仿真 · SIM_GZ Servo 4 最低价值
SIM_GZ_SV_MIN5|0|1000|0||I|仿真 · SIM_GZ Servo 5 最低价值
SIM_GZ_SV_MIN6|0|1000|0||I|仿真 · SIM_GZ Servo 6 最低价值
SIM_GZ_SV_MIN7|0|1000|0||I|仿真 · SIM_GZ Servo 7 最低价值
SIM_GZ_SV_MIN8|0|1000|0||I|仿真 · SIM_GZ Servo 8 最低价值
SIM_GZ_SV_REV|0|255|0||I|仿真 · SIM_GZ 的反向输出区域
SIM_GZ_WH_DIS1|0|200|100||I|仿真 · SIM_GZ 1 轮解除了价值
SIM_GZ_WH_DIS2|0|200|100||I|仿真 · SIM_GZ 2 号重力解除
SIM_GZ_WH_FAIL1|-1|200|-1||I|仿真 · SIM_GZ 1 安全无虞值
SIM_GZ_WH_FAIL2|-1|200|-1||I|仿真 · SIM_GZ 2 安全无虞值
SIM_GZ_WH_FUNC1|||0||I|仿真 · SIM_GZ 轮1输出函数
SIM_GZ_WH_FUNC2|||0||I|仿真 · SIM_GZ 轮2 输出函数
SIM_GZ_WH_MAX1|0|200|200||I|仿真 · SIM_GZ 1 最大轮值
SIM_GZ_WH_MAX2|0|200|200||I|仿真 · SIM_GZ 2 最大值
SIM_GZ_WH_MIN1|0|200|0||I|仿真 · SIM_GZ 1 最低值
SIM_GZ_WH_MIN2|0|200|0||I|仿真 · SIM_GZ 2 最低值
SIM_GZ_WH_REV|0|3|0||I|仿真 · SIM_GZ 的反向输出区域
SIM_MAG_OFFSET_X|||0.0|gauss||仿真 · 模拟磁力计X
SIM_MAG_OFFSET_Y|||0.0|gauss||仿真 · 模拟磁力计Y
SIM_MAG_OFFSET_Z|||0.0|gauss||仿真 · 模拟磁力计Z
SYS_AUTOCONFIG|||0||I|自动配置默认值
SYS_AUTOSTART|0|9999999|0||IB|自动启动脚本索引
SYS_BL_UPDATE|||Disabled (0)||IB|启动装载器更新
SYS_CAL_ACCEL|0|1|0||I|启用在下一个电源上自动启动加速度计热校准
SYS_CAL_BARO|0|1|0||I|启用自动启动下个电源的气压计热校准
SYS_CAL_GYRO|0|1|0||I|启用自动启动 速率 陀螺仪热校准
SYS_CAL_TDEL|10|?|24|celcius|I|热校准期间所需温度上升
SYS_CAL_TMAX|||10|celcius|I|热校准的最大起始温度
SYS_CAL_TMIN|||5|celcius|I|热校准的最低起温
SYS_DM_BACKEND|||Disabled (0)||IB|数据仪存储后端
SYS_FAC_CAL_MODE|||0||I|启用工厂校准模式
SYS_FAILURE_EN|||Disabled (0)||I|启用失败注射
SYS_HAS_BARO|||Enabled (1)||IB|控制器,如果车辆有气压计
SYS_HAS_GPS|||Enabled (1)||IB|控制器,如果车辆有全球定位系统
SYS_HAS_MAG|||1||IB|车辆是否有磁力计控制器
SYS_HAS_NUM_ASPD|0|1|0||I|控制器,如果车辆有高速传感器
SYS_HAS_NUM_DIST|0|4|0||I|用于检查现有远程传感器的数量
SYS_HITL|||0||IB|在下一个启动时启用 HITL/ SIH 模式
SYS_RGB_MAXBRT|||1.|%||RGB Led亮度限制
SYS_STCK_EN|||Enabled (1)||I|启用堆叠检查
SYS_USB_AUTO|||2||IB|启用 USB 自动启动
SYS_VEHICLE_RESP|-1|1|-0.4|||反应的灵敏度
TAP_ESC_FUNC1|||0||I|TAP ESC 输出 ESC 1 输出功能
TAP_ESC_FUNC2|||0||I|TAP ESC 输出 ESC 2 输出功能
TAP_ESC_FUNC3|||0||I|TAP ESC 输出 ESC 3 输出功能
TAP_ESC_FUNC4|||0||I|TAP ESC 输出 ESC 4 输出功能
TAP_ESC_FUNC5|||0||I|TAP ESC 输出 ESC 5 输出功能
TAP_ESC_FUNC6|||0||I|TAP ESC 输出 ESC 6 输出功能
TAP_ESC_FUNC7|||0||I|TAP ESC 输出 ESC 7 输出功能
TAP_ESC_FUNC8|||0||I|TAP ESC 输出 ESC 8 输出功能
TAP_ESC_REV|0|255|0||I|TAP ESC 输出逆向输出区域
TC_A0_ID|||0||I|加速度计0温补 · 设备编号
TC_A0_TMAX|||100.0|||加速度计0温补 · 温度上限
TC_A0_TMIN|||0.0|||加速度计0温补 · 温度下限
TC_A0_TREF|||25.0|||加速度计0温补 · 参考温度
TC_A0_X0_0|||0.0|||加速度计0温补 · 多项式系数 X0_0
TC_A0_X0_1|||0.0|||加速度计0温补 · 多项式系数 X0_1
TC_A0_X0_2|||0.0|||加速度计0温补 · 多项式系数 X0_2
TC_A0_X1_0|||0.0|||加速度计0温补 · 多项式系数 X1_0
TC_A0_X1_1|||0.0|||加速度计0温补 · 多项式系数 X1_1
TC_A0_X1_2|||0.0|||加速度计0温补 · 多项式系数 X1_2
TC_A0_X2_0|||0.0|||加速度计0温补 · 多项式系数 X2_0
TC_A0_X2_1|||0.0|||加速度计0温补 · 多项式系数 X2_1
TC_A0_X2_2|||0.0|||加速度计0温补 · 多项式系数 X2_2
TC_A0_X3_0|||0.0|||加速度计0温补 · 多项式系数 X3_0
TC_A0_X3_1|||0.0|||加速度计0温补 · 多项式系数 X3_1
TC_A0_X3_2|||0.0|||加速度计0温补 · 多项式系数 X3_2
TC_A1_ID|||0||I|加速度计1温补 · 设备编号
TC_A1_TMAX|||100.0|||加速度计1温补 · 温度上限
TC_A1_TMIN|||0.0|||加速度计1温补 · 温度下限
TC_A1_TREF|||25.0|||加速度计1温补 · 参考温度
TC_A1_X0_0|||0.0|||加速度计1温补 · 多项式系数 X0_0
TC_A1_X0_1|||0.0|||加速度计1温补 · 多项式系数 X0_1
TC_A1_X0_2|||0.0|||加速度计1温补 · 多项式系数 X0_2
TC_A1_X1_0|||0.0|||加速度计1温补 · 多项式系数 X1_0
TC_A1_X1_1|||0.0|||加速度计1温补 · 多项式系数 X1_1
TC_A1_X1_2|||0.0|||加速度计1温补 · 多项式系数 X1_2
TC_A1_X2_0|||0.0|||加速度计1温补 · 多项式系数 X2_0
TC_A1_X2_1|||0.0|||加速度计1温补 · 多项式系数 X2_1
TC_A1_X2_2|||0.0|||加速度计1温补 · 多项式系数 X2_2
TC_A1_X3_0|||0.0|||加速度计1温补 · 多项式系数 X3_0
TC_A1_X3_1|||0.0|||加速度计1温补 · 多项式系数 X3_1
TC_A1_X3_2|||0.0|||加速度计1温补 · 多项式系数 X3_2
TC_A2_ID|||0||I|加速度计2温补 · 设备编号
TC_A2_TMAX|||100.0|||加速度计2温补 · 温度上限
TC_A2_TMIN|||0.0|||加速度计2温补 · 温度下限
TC_A2_TREF|||25.0|||加速度计2温补 · 参考温度
TC_A2_X0_0|||0.0|||加速度计2温补 · 多项式系数 X0_0
TC_A2_X0_1|||0.0|||加速度计2温补 · 多项式系数 X0_1
TC_A2_X0_2|||0.0|||加速度计2温补 · 多项式系数 X0_2
TC_A2_X1_0|||0.0|||加速度计2温补 · 多项式系数 X1_0
TC_A2_X1_1|||0.0|||加速度计2温补 · 多项式系数 X1_1
TC_A2_X1_2|||0.0|||加速度计2温补 · 多项式系数 X1_2
TC_A2_X2_0|||0.0|||加速度计2温补 · 多项式系数 X2_0
TC_A2_X2_1|||0.0|||加速度计2温补 · 多项式系数 X2_1
TC_A2_X2_2|||0.0|||加速度计2温补 · 多项式系数 X2_2
TC_A2_X3_0|||0.0|||加速度计2温补 · 多项式系数 X3_0
TC_A2_X3_1|||0.0|||加速度计2温补 · 多项式系数 X3_1
TC_A2_X3_2|||0.0|||加速度计2温补 · 多项式系数 X3_2
TC_A3_ID|||0||I|加速度计3温补 · 设备编号
TC_A3_TMAX|||100.0|||加速度计3温补 · 温度上限
TC_A3_TMIN|||0.0|||加速度计3温补 · 温度下限
TC_A3_TREF|||25.0|||加速度计3温补 · 参考温度
TC_A3_X0_0|||0.0|||加速度计3温补 · 多项式系数 X0_0
TC_A3_X0_1|||0.0|||加速度计3温补 · 多项式系数 X0_1
TC_A3_X0_2|||0.0|||加速度计3温补 · 多项式系数 X0_2
TC_A3_X1_0|||0.0|||加速度计3温补 · 多项式系数 X1_0
TC_A3_X1_1|||0.0|||加速度计3温补 · 多项式系数 X1_1
TC_A3_X1_2|||0.0|||加速度计3温补 · 多项式系数 X1_2
TC_A3_X2_0|||0.0|||加速度计3温补 · 多项式系数 X2_0
TC_A3_X2_1|||0.0|||加速度计3温补 · 多项式系数 X2_1
TC_A3_X2_2|||0.0|||加速度计3温补 · 多项式系数 X2_2
TC_A3_X3_0|||0.0|||加速度计3温补 · 多项式系数 X3_0
TC_A3_X3_1|||0.0|||加速度计3温补 · 多项式系数 X3_1
TC_A3_X3_2|||0.0|||加速度计3温补 · 多项式系数 X3_2
TC_A_ENABLE|||Disabled (0)||IB|温度补偿 · 加速度计传感器的热补偿
TC_B0_ID|||0||I|气压计0温补 · 设备编号
TC_B0_TMAX|||75.0|||气压计0温补 · 温度上限
TC_B0_TMIN|||5.0|||气压计0温补 · 温度下限
TC_B0_TREF|||40.0|||气压计0温补 · 参考温度
TC_B0_X0|||0.0|||气压计0温补 · 多项式系数 X0
TC_B0_X1|||0.0|||气压计0温补 · 多项式系数 X1
TC_B0_X2|||0.0|||气压计0温补 · 多项式系数 X2
TC_B0_X3|||0.0|||气压计0温补 · 多项式系数 X3
TC_B0_X4|||0.0|||气压计0温补 · 多项式系数 X4
TC_B0_X5|||0.0|||气压计0温补 · 多项式系数 X5
TC_B1_ID|||0||I|气压计1温补 · 设备编号
TC_B1_TMAX|||75.0|||气压计1温补 · 温度上限
TC_B1_TMIN|||5.0|||气压计1温补 · 温度下限
TC_B1_TREF|||40.0|||气压计1温补 · 参考温度
TC_B1_X0|||0.0|||气压计1温补 · 多项式系数 X0
TC_B1_X1|||0.0|||气压计1温补 · 多项式系数 X1
TC_B1_X2|||0.0|||气压计1温补 · 多项式系数 X2
TC_B1_X3|||0.0|||气压计1温补 · 多项式系数 X3
TC_B1_X4|||0.0|||气压计1温补 · 多项式系数 X4
TC_B1_X5|||0.0|||气压计1温补 · 多项式系数 X5
TC_B2_ID|||0||I|气压计2温补 · 设备编号
TC_B2_TMAX|||75.0|||气压计2温补 · 温度上限
TC_B2_TMIN|||5.0|||气压计2温补 · 温度下限
TC_B2_TREF|||40.0|||气压计2温补 · 参考温度
TC_B2_X0|||0.0|||气压计2温补 · 多项式系数 X0
TC_B2_X1|||0.0|||气压计2温补 · 多项式系数 X1
TC_B2_X2|||0.0|||气压计2温补 · 多项式系数 X2
TC_B2_X3|||0.0|||气压计2温补 · 多项式系数 X3
TC_B2_X4|||0.0|||气压计2温补 · 多项式系数 X4
TC_B2_X5|||0.0|||气压计2温补 · 多项式系数 X5
TC_B3_ID|||0||I|气压计3温补 · 设备编号
TC_B3_TMAX|||75.0|||气压计3温补 · 温度上限
TC_B3_TMIN|||5.0|||气压计3温补 · 温度下限
TC_B3_TREF|||40.0|||气压计3温补 · 参考温度
TC_B3_X0|||0.0|||气压计3温补 · 多项式系数 X0
TC_B3_X1|||0.0|||气压计3温补 · 多项式系数 X1
TC_B3_X2|||0.0|||气压计3温补 · 多项式系数 X2
TC_B3_X3|||0.0|||气压计3温补 · 多项式系数 X3
TC_B3_X4|||0.0|||气压计3温补 · 多项式系数 X4
TC_B3_X5|||0.0|||气压计3温补 · 多项式系数 X5
TC_B_ENABLE|||Disabled (0)||IB|温度补偿 · 气压传感器的热补偿
TC_G0_ID|||0||I|陀螺仪0温补 · 设备编号
TC_G0_TMAX|||100.0|||陀螺仪0温补 · 温度上限
TC_G0_TMIN|||0.0|||陀螺仪0温补 · 温度下限
TC_G0_TREF|||25.0|||陀螺仪0温补 · 参考温度
TC_G0_X0_0|||0.0|||陀螺仪0温补 · 多项式系数 X0_0
TC_G0_X0_1|||0.0|||陀螺仪0温补 · 多项式系数 X0_1
TC_G0_X0_2|||0.0|||陀螺仪0温补 · 多项式系数 X0_2
TC_G0_X1_0|||0.0|||陀螺仪0温补 · 多项式系数 X1_0
TC_G0_X1_1|||0.0|||陀螺仪0温补 · 多项式系数 X1_1
TC_G0_X1_2|||0.0|||陀螺仪0温补 · 多项式系数 X1_2
TC_G0_X2_0|||0.0|||陀螺仪0温补 · 多项式系数 X2_0
TC_G0_X2_1|||0.0|||陀螺仪0温补 · 多项式系数 X2_1
TC_G0_X2_2|||0.0|||陀螺仪0温补 · 多项式系数 X2_2
TC_G0_X3_0|||0.0|||陀螺仪0温补 · 多项式系数 X3_0
TC_G0_X3_1|||0.0|||陀螺仪0温补 · 多项式系数 X3_1
TC_G0_X3_2|||0.0|||陀螺仪0温补 · 多项式系数 X3_2
TC_G1_ID|||0||I|陀螺仪1温补 · 设备编号
TC_G1_TMAX|||100.0|||陀螺仪1温补 · 温度上限
TC_G1_TMIN|||0.0|||陀螺仪1温补 · 温度下限
TC_G1_TREF|||25.0|||陀螺仪1温补 · 参考温度
TC_G1_X0_0|||0.0|||陀螺仪1温补 · 多项式系数 X0_0
TC_G1_X0_1|||0.0|||陀螺仪1温补 · 多项式系数 X0_1
TC_G1_X0_2|||0.0|||陀螺仪1温补 · 多项式系数 X0_2
TC_G1_X1_0|||0.0|||陀螺仪1温补 · 多项式系数 X1_0
TC_G1_X1_1|||0.0|||陀螺仪1温补 · 多项式系数 X1_1
TC_G1_X1_2|||0.0|||陀螺仪1温补 · 多项式系数 X1_2
TC_G1_X2_0|||0.0|||陀螺仪1温补 · 多项式系数 X2_0
TC_G1_X2_1|||0.0|||陀螺仪1温补 · 多项式系数 X2_1
TC_G1_X2_2|||0.0|||陀螺仪1温补 · 多项式系数 X2_2
TC_G1_X3_0|||0.0|||陀螺仪1温补 · 多项式系数 X3_0
TC_G1_X3_1|||0.0|||陀螺仪1温补 · 多项式系数 X3_1
TC_G1_X3_2|||0.0|||陀螺仪1温补 · 多项式系数 X3_2
TC_G2_ID|||0||I|陀螺仪2温补 · 设备编号
TC_G2_TMAX|||100.0|||陀螺仪2温补 · 温度上限
TC_G2_TMIN|||0.0|||陀螺仪2温补 · 温度下限
TC_G2_TREF|||25.0|||陀螺仪2温补 · 参考温度
TC_G2_X0_0|||0.0|||陀螺仪2温补 · 多项式系数 X0_0
TC_G2_X0_1|||0.0|||陀螺仪2温补 · 多项式系数 X0_1
TC_G2_X0_2|||0.0|||陀螺仪2温补 · 多项式系数 X0_2
TC_G2_X1_0|||0.0|||陀螺仪2温补 · 多项式系数 X1_0
TC_G2_X1_1|||0.0|||陀螺仪2温补 · 多项式系数 X1_1
TC_G2_X1_2|||0.0|||陀螺仪2温补 · 多项式系数 X1_2
TC_G2_X2_0|||0.0|||陀螺仪2温补 · 多项式系数 X2_0
TC_G2_X2_1|||0.0|||陀螺仪2温补 · 多项式系数 X2_1
TC_G2_X2_2|||0.0|||陀螺仪2温补 · 多项式系数 X2_2
TC_G2_X3_0|||0.0|||陀螺仪2温补 · 多项式系数 X3_0
TC_G2_X3_1|||0.0|||陀螺仪2温补 · 多项式系数 X3_1
TC_G2_X3_2|||0.0|||陀螺仪2温补 · 多项式系数 X3_2
TC_G3_ID|||0||I|陀螺仪3温补 · 设备编号
TC_G3_TMAX|||100.0|||陀螺仪3温补 · 温度上限
TC_G3_TMIN|||0.0|||陀螺仪3温补 · 温度下限
TC_G3_TREF|||25.0|||陀螺仪3温补 · 参考温度
TC_G3_X0_0|||0.0|||陀螺仪3温补 · 多项式系数 X0_0
TC_G3_X0_1|||0.0|||陀螺仪3温补 · 多项式系数 X0_1
TC_G3_X0_2|||0.0|||陀螺仪3温补 · 多项式系数 X0_2
TC_G3_X1_0|||0.0|||陀螺仪3温补 · 多项式系数 X1_0
TC_G3_X1_1|||0.0|||陀螺仪3温补 · 多项式系数 X1_1
TC_G3_X1_2|||0.0|||陀螺仪3温补 · 多项式系数 X1_2
TC_G3_X2_0|||0.0|||陀螺仪3温补 · 多项式系数 X2_0
TC_G3_X2_1|||0.0|||陀螺仪3温补 · 多项式系数 X2_1
TC_G3_X2_2|||0.0|||陀螺仪3温补 · 多项式系数 X2_2
TC_G3_X3_0|||0.0|||陀螺仪3温补 · 多项式系数 X3_0
TC_G3_X3_1|||0.0|||陀螺仪3温补 · 多项式系数 X3_1
TC_G3_X3_2|||0.0|||陀螺仪3温补 · 多项式系数 X3_2
TC_G_ENABLE|||Disabled (0)||IB|温度补偿 · 高温陀螺仪传感器的热补偿
TC_M0_ID|||0||I|磁力计0温补 · 设备编号
TC_M0_TMAX|||100.0|||磁力计0温补 · 温度上限
TC_M0_TMIN|||0.0|||磁力计0温补 · 温度下限
TC_M0_TREF|||25.0|||磁力计0温补 · 参考温度
TC_M0_X0_0|||0.0|||磁力计0温补 · 多项式系数 X0_0
TC_M0_X0_1|||0.0|||磁力计0温补 · 多项式系数 X0_1
TC_M0_X0_2|||0.0|||磁力计0温补 · 多项式系数 X0_2
TC_M0_X1_0|||0.0|||磁力计0温补 · 多项式系数 X1_0
TC_M0_X1_1|||0.0|||磁力计0温补 · 多项式系数 X1_1
TC_M0_X1_2|||0.0|||磁力计0温补 · 多项式系数 X1_2
TC_M0_X2_0|||0.0|||磁力计0温补 · 多项式系数 X2_0
TC_M0_X2_1|||0.0|||磁力计0温补 · 多项式系数 X2_1
TC_M0_X2_2|||0.0|||磁力计0温补 · 多项式系数 X2_2
TC_M0_X3_0|||0.0|||磁力计0温补 · 多项式系数 X3_0
TC_M0_X3_1|||0.0|||磁力计0温补 · 多项式系数 X3_1
TC_M0_X3_2|||0.0|||磁力计0温补 · 多项式系数 X3_2
TC_M1_ID|||0||I|磁力计1温补 · 设备编号
TC_M1_TMAX|||100.0|||磁力计1温补 · 温度上限
TC_M1_TMIN|||0.0|||磁力计1温补 · 温度下限
TC_M1_TREF|||25.0|||磁力计1温补 · 参考温度
TC_M1_X0_0|||0.0|||磁力计1温补 · 多项式系数 X0_0
TC_M1_X0_1|||0.0|||磁力计1温补 · 多项式系数 X0_1
TC_M1_X0_2|||0.0|||磁力计1温补 · 多项式系数 X0_2
TC_M1_X1_0|||0.0|||磁力计1温补 · 多项式系数 X1_0
TC_M1_X1_1|||0.0|||磁力计1温补 · 多项式系数 X1_1
TC_M1_X1_2|||0.0|||磁力计1温补 · 多项式系数 X1_2
TC_M1_X2_0|||0.0|||磁力计1温补 · 多项式系数 X2_0
TC_M1_X2_1|||0.0|||磁力计1温补 · 多项式系数 X2_1
TC_M1_X2_2|||0.0|||磁力计1温补 · 多项式系数 X2_2
TC_M1_X3_0|||0.0|||磁力计1温补 · 多项式系数 X3_0
TC_M1_X3_1|||0.0|||磁力计1温补 · 多项式系数 X3_1
TC_M1_X3_2|||0.0|||磁力计1温补 · 多项式系数 X3_2
TC_M2_ID|||0||I|磁力计2温补 · 设备编号
TC_M2_TMAX|||100.0|||磁力计2温补 · 温度上限
TC_M2_TMIN|||0.0|||磁力计2温补 · 温度下限
TC_M2_TREF|||25.0|||磁力计2温补 · 参考温度
TC_M2_X0_0|||0.0|||磁力计2温补 · 多项式系数 X0_0
TC_M2_X0_1|||0.0|||磁力计2温补 · 多项式系数 X0_1
TC_M2_X0_2|||0.0|||磁力计2温补 · 多项式系数 X0_2
TC_M2_X1_0|||0.0|||磁力计2温补 · 多项式系数 X1_0
TC_M2_X1_1|||0.0|||磁力计2温补 · 多项式系数 X1_1
TC_M2_X1_2|||0.0|||磁力计2温补 · 多项式系数 X1_2
TC_M2_X2_0|||0.0|||磁力计2温补 · 多项式系数 X2_0
TC_M2_X2_1|||0.0|||磁力计2温补 · 多项式系数 X2_1
TC_M2_X2_2|||0.0|||磁力计2温补 · 多项式系数 X2_2
TC_M2_X3_0|||0.0|||磁力计2温补 · 多项式系数 X3_0
TC_M2_X3_1|||0.0|||磁力计2温补 · 多项式系数 X3_1
TC_M2_X3_2|||0.0|||磁力计2温补 · 多项式系数 X3_2
TC_M3_ID|||0||I|磁力计3温补 · 设备编号
TC_M3_TMAX|||100.0|||磁力计3温补 · 温度上限
TC_M3_TMIN|||0.0|||磁力计3温补 · 温度下限
TC_M3_TREF|||25.0|||磁力计3温补 · 参考温度
TC_M3_X0_0|||0.0|||磁力计3温补 · 多项式系数 X0_0
TC_M3_X0_1|||0.0|||磁力计3温补 · 多项式系数 X0_1
TC_M3_X0_2|||0.0|||磁力计3温补 · 多项式系数 X0_2
TC_M3_X1_0|||0.0|||磁力计3温补 · 多项式系数 X1_0
TC_M3_X1_1|||0.0|||磁力计3温补 · 多项式系数 X1_1
TC_M3_X1_2|||0.0|||磁力计3温补 · 多项式系数 X1_2
TC_M3_X2_0|||0.0|||磁力计3温补 · 多项式系数 X2_0
TC_M3_X2_1|||0.0|||磁力计3温补 · 多项式系数 X2_1
TC_M3_X2_2|||0.0|||磁力计3温补 · 多项式系数 X2_2
TC_M3_X3_0|||0.0|||磁力计3温补 · 多项式系数 X3_0
TC_M3_X3_1|||0.0|||磁力计3温补 · 多项式系数 X3_1
TC_M3_X3_2|||0.0|||磁力计3温补 · 多项式系数 X3_2
TC_M_ENABLE|||Disabled (0)||IB|温度补偿 · 磁力计传感器的热补偿
TEL_BST_EN|||Disabled (0)||IB|黑石遥测功能
TEL_FRSKY_CONFIG|||0||IB|FrSky遥测的序列配置
TEL_HOTT_CONFIG|||0||IB|HoTT遥测的序列配置
TEST_1|||2||I|固件测试项1
TEST_2|||4||I|固件测试项2
TEST_3|||5.0|||固件测试项3
TEST_D|||0.01|||固件测试 · 微分增益
TEST_DEV|||2.0|||测试偏差
TEST_D_LP|||10.0|||微分低通测试
TEST_HP|||10.0|||高通测试
TEST_I|||0.1|||固件测试 · 积分增益
TEST_I_MAX|||1.0|||固件测试 · 上限
TEST_LP|||10.0|||低通测试
TEST_MAX|||1.0|||固件测试 · 上限
TEST_MEAN|||1.0|||均值测试
TEST_MIN|||-1.0|||固件测试 · 下限
TEST_P|||0.2|||固件测试 · 比例增益
TEST_PARAMS|||12345678||I|固件参数测试
TEST_RC2_X|||16||I|固件测试 · 横向分量
TEST_RC_X|||8||I|固件测试 · 横向分量
TEST_TRIM|||0.5|||配平测试
THR_MDL_FAC|0.0|1.0|0.0|||推进到运动控制信号模型参数
TRIG_ACT_TIME|0.1|3000|40.0|ms|B|启动相机的时间
TRIG_DISTANCE|0|?|25.0|m|B|摄像头触发距离
TRIG_INTERFACE|||4||IB|相机触发接口
TRIG_INTERVAL|4.0|10000.0|40.0|ms|B|相机触发间隔
TRIG_MIN_INTERVA|1.0|10000.0|1.0|ms|B|最低摄像头触发间隔
TRIG_MODE|0|4|0||IB|启动相机模式
TRIG_POLARITY|0|1|0||IB|相机触发极性
TRIG_PWM_NEUTRAL|1000|2000|1500|us|IB|PWM 中性输出在触发针上
TRIG_PWM_SHOOT|1000|2000|1900|us|IB|启动点火的PWM输出
TRIM_PITCH|-0.5|0.5|0.0|||修剪剪补丁
TRIM_ROLL|-0.5|0.5|0.0|||横滚曲子
TRIM_YAW|-0.5|0.5|0.0|||偏航角
UAVCAN_BITRATE|20000|1000000|1000000|bit/s|IB|总线 · 无人机能能搭乘巴士比特速速率
UAVCAN_EC_FAIL1|-1|8191|-1||I|EC 通道1 · 失效保护值
UAVCAN_EC_FAIL2|-1|8191|-1||I|EC 通道2 · 失效保护值
UAVCAN_EC_FAIL3|-1|8191|-1||I|EC 通道3 · 失效保护值
UAVCAN_EC_FAIL4|-1|8191|-1||I|EC 通道4 · 失效保护值
UAVCAN_EC_FAIL5|-1|8191|-1||I|EC 通道5 · 失效保护值
UAVCAN_EC_FAIL6|-1|8191|-1||I|EC 通道6 · 失效保护值
UAVCAN_EC_FAIL7|-1|8191|-1||I|EC 通道7 · 失效保护值
UAVCAN_EC_FAIL8|-1|8191|-1||I|EC 通道8 · 失效保护值
UAVCAN_EC_FUNC1|||0||I|EC 通道1 · 功能分配
UAVCAN_EC_FUNC2|||0||I|EC 通道2 · 功能分配
UAVCAN_EC_FUNC3|||0||I|EC 通道3 · 功能分配
UAVCAN_EC_FUNC4|||0||I|EC 通道4 · 功能分配
UAVCAN_EC_FUNC5|||0||I|EC 通道5 · 功能分配
UAVCAN_EC_FUNC6|||0||I|EC 通道6 · 功能分配
UAVCAN_EC_FUNC7|||0||I|EC 通道7 · 功能分配
UAVCAN_EC_FUNC8|||0||I|EC 通道8 · 功能分配
UAVCAN_EC_MAX1|0|8191|8191||I|EC 通道1 · 最大值
UAVCAN_EC_MAX2|0|8191|8191||I|EC 通道2 · 最大值
UAVCAN_EC_MAX3|0|8191|8191||I|EC 通道3 · 最大值
UAVCAN_EC_MAX4|0|8191|8191||I|EC 通道4 · 最大值
UAVCAN_EC_MAX5|0|8191|8191||I|EC 通道5 · 最大值
UAVCAN_EC_MAX6|0|8191|8191||I|EC 通道6 · 最大值
UAVCAN_EC_MAX7|0|8191|8191||I|EC 通道7 · 最大值
UAVCAN_EC_MAX8|0|8191|8191||I|EC 通道8 · 最大值
UAVCAN_EC_MIN1|0|8191|1||I|EC 通道1 · 最小值
UAVCAN_EC_MIN2|0|8191|1||I|EC 通道2 · 最小值
UAVCAN_EC_MIN3|0|8191|1||I|EC 通道3 · 最小值
UAVCAN_EC_MIN4|0|8191|1||I|EC 通道4 · 最小值
UAVCAN_EC_MIN5|0|8191|1||I|EC 通道5 · 最小值
UAVCAN_EC_MIN6|0|8191|1||I|EC 通道6 · 最小值
UAVCAN_EC_MIN7|0|8191|1||I|EC 通道7 · 最小值
UAVCAN_EC_MIN8|0|8191|1||I|EC 通道8 · 最小值
UAVCAN_EC_REV|0|255|0||I|总线 · UAVCAN 逆向输出区域
UAVCAN_ENABLE|0|3|0||IB|总线 · 无人机模式
UAVCAN_LGT_ANTCL|0|3|2||IB|总线 · 乌亚文安提奥科里西亚光操作模式
UAVCAN_LGT_LAND|0|3|0||IB|总线 · 乌瓦冈 Light_ID_降落 轻操作模式
UAVCAN_LGT_NAV|0|3|3||IB|总线 · 无人机右侧 轻操作模式
UAVCAN_LGT_STROB|0|3|1||IB|总线 · 无人机的轻操作模式
UAVCAN_NODE_ID|1|125|1||IB|总线 · 无人机节点识别号
UAVCAN_PUB_ARM|||Disabled (0)||IB|总线 · 出版《武装状态流》
UAVCAN_PUB_MBD|||Disabled (0)||IB|总线 · 公布移动的基准数据 RTCM流
UAVCAN_PUB_RTCM|||Disabled (0)||IB|总线 · 发布 RTCM 流
UAVCAN_RNG_MAX|||200.0|m||总线 · UAVCAN 射电发射场最大射程
UAVCAN_RNG_MIN|||0.3|m||总线 · UAVCAN 射线员最小射程
UAVCAN_SUB_ASPD|||Disabled (0)||IB|总线 · 订书机速度
UAVCAN_SUB_BARO|||Disabled (0)||IB|总线 · 订阅晴雨表
UAVCAN_SUB_BAT|0|2|0||IB|总线 · 订阅电池
UAVCAN_SUB_BTN|||Disabled (0)||IB|总线 · 订阅按钮
UAVCAN_SUB_DPRES|||Disabled (0)||IB|总线 · 用户使用差分压力
UAVCAN_SUB_FLOW|||Disabled (0)||IB|总线 · 订阅流量
UAVCAN_SUB_GPS|||Enabled (1)||IB|总线 · 全球定位系统
UAVCAN_SUB_GPS_R|||Enabled (1)||IB|总线 · 订阅全球定位系统
UAVCAN_SUB_HYGRO|||Disabled (0)||IB|总线 · 订阅湿度计
UAVCAN_SUB_ICE|||Disabled (0)||IB|总线 · ICE。 订阅
UAVCAN_SUB_IMU|||Disabled (0)||IB|总线 · 加入IMU
UAVCAN_SUB_MAG|||Enabled (1)||IB|总线 · 订阅磁力计
UAVCAN_SUB_RNG|||Disabled (0)||IB|总线 · 订阅区域查找器
UAVCAN_SV_DIS1|0|1000|500||I|SV 通道1 · 锁定输出值
UAVCAN_SV_DIS2|0|1000|500||I|SV 通道2 · 锁定输出值
UAVCAN_SV_DIS3|0|1000|500||I|SV 通道3 · 锁定输出值
UAVCAN_SV_DIS4|0|1000|500||I|SV 通道4 · 锁定输出值
UAVCAN_SV_DIS5|0|1000|500||I|SV 通道5 · 锁定输出值
UAVCAN_SV_DIS6|0|1000|500||I|SV 通道6 · 锁定输出值
UAVCAN_SV_DIS7|0|1000|500||I|SV 通道7 · 锁定输出值
UAVCAN_SV_DIS8|0|1000|500||I|SV 通道8 · 锁定输出值
UAVCAN_SV_FAIL1|-1|1000|-1||I|SV 通道1 · 失效保护值
UAVCAN_SV_FAIL2|-1|1000|-1||I|SV 通道2 · 失效保护值
UAVCAN_SV_FAIL3|-1|1000|-1||I|SV 通道3 · 失效保护值
UAVCAN_SV_FAIL4|-1|1000|-1||I|SV 通道4 · 失效保护值
UAVCAN_SV_FAIL5|-1|1000|-1||I|SV 通道5 · 失效保护值
UAVCAN_SV_FAIL6|-1|1000|-1||I|SV 通道6 · 失效保护值
UAVCAN_SV_FAIL7|-1|1000|-1||I|SV 通道7 · 失效保护值
UAVCAN_SV_FAIL8|-1|1000|-1||I|SV 通道8 · 失效保护值
UAVCAN_SV_FUNC1|||0||I|SV 通道1 · 功能分配
UAVCAN_SV_FUNC2|||0||I|SV 通道2 · 功能分配
UAVCAN_SV_FUNC3|||0||I|SV 通道3 · 功能分配
UAVCAN_SV_FUNC4|||0||I|SV 通道4 · 功能分配
UAVCAN_SV_FUNC5|||0||I|SV 通道5 · 功能分配
UAVCAN_SV_FUNC6|||0||I|SV 通道6 · 功能分配
UAVCAN_SV_FUNC7|||0||I|SV 通道7 · 功能分配
UAVCAN_SV_FUNC8|||0||I|SV 通道8 · 功能分配
UAVCAN_SV_MAX1|0|1000|1000||I|SV 通道1 · 最大值
UAVCAN_SV_MAX2|0|1000|1000||I|SV 通道2 · 最大值
UAVCAN_SV_MAX3|0|1000|1000||I|SV 通道3 · 最大值
UAVCAN_SV_MAX4|0|1000|1000||I|SV 通道4 · 最大值
UAVCAN_SV_MAX5|0|1000|1000||I|SV 通道5 · 最大值
UAVCAN_SV_MAX6|0|1000|1000||I|SV 通道6 · 最大值
UAVCAN_SV_MAX7|0|1000|1000||I|SV 通道7 · 最大值
UAVCAN_SV_MAX8|0|1000|1000||I|SV 通道8 · 最大值
UAVCAN_SV_MIN1|0|1000|0||I|SV 通道1 · 最小值
UAVCAN_SV_MIN2|0|1000|0||I|SV 通道2 · 最小值
UAVCAN_SV_MIN3|0|1000|0||I|SV 通道3 · 最小值
UAVCAN_SV_MIN4|0|1000|0||I|SV 通道4 · 最小值
UAVCAN_SV_MIN5|0|1000|0||I|SV 通道5 · 最小值
UAVCAN_SV_MIN6|0|1000|0||I|SV 通道6 · 最小值
UAVCAN_SV_MIN7|0|1000|0||I|SV 通道7 · 最小值
UAVCAN_SV_MIN8|0|1000|0||I|SV 通道8 · 最小值
UAVCAN_SV_REV|0|255|0||I|总线 · UAVCAN 逆向输出区域
UCAN1_ACTR_PUB|-1|6143|-1||I|辛普勒发布端口 ID 上的 uORB 的 活性程序_ 输出
UCAN1_BMS_BP_SUB|-1|6143|-1||I|铀辐射实验室电池参数 订阅港口识别号
UCAN1_BMS_BS_SUB|-1|6143|-1||I|UDRAL电池状态 注册端口识别号码
UCAN1_BMS_ES_SUB|-1|6143|-1||I|UDRAL电池能源用户端点识别号
UCAN1_ESC0_SUB|-1|6143|-1||I|ESC 0 订阅港口身份证
UCAN1_ESC_FAIL1|-1|8191|-1||I|乌阿夫强尼1 ESC 1 救生系统1 安全价值
UCAN1_ESC_FAIL10|-1|8191|-1||I|UAVCANV1 ESC 10 救生系统10 安全价值
UCAN1_ESC_FAIL11|-1|8191|-1||I|UAVCANV1 ES 11 安全无虞值
UCAN1_ESC_FAIL12|-1|8191|-1||I|UAVCANV1 ESC 12 救生系统12 安全价值
UCAN1_ESC_FAIL13|-1|8191|-1||I|UAVCANV1 ESC 13 救生系统13 安全值
UCAN1_ESC_FAIL14|-1|8191|-1||I|UAVCANV1 ESC 14 救生系统14 救生系统价值
UCAN1_ESC_FAIL15|-1|8191|-1||I|UAVCANV1 ESC 15 救生系统 安全价值
UCAN1_ESC_FAIL16|-1|8191|-1||I|UAVCANV1 ESC 16 救生系统 安全价值
UCAN1_ESC_FAIL2|-1|8191|-1||I|UAVCANV1 ESC 2 安全无虞值
UCAN1_ESC_FAIL3|-1|8191|-1||I|UAVCANV1 ESC 3 不安全值
UCAN1_ESC_FAIL4|-1|8191|-1||I|UAVCANV1 ESC 4 安全无虞值
UCAN1_ESC_FAIL5|-1|8191|-1||I|UAVCANV1 ESC 5 救生物价值
UCAN1_ESC_FAIL6|-1|8191|-1||I|UAVCANV1 ESC 6 安全无虞值
UCAN1_ESC_FAIL7|-1|8191|-1||I|UAVCANV1 ESC 7 安全无虞值
UCAN1_ESC_FAIL8|-1|8191|-1||I|UAVCANV1 ESC 8 安全无虞值
UCAN1_ESC_FAIL9|-1|8191|-1||I|UAVCANV1 ESC 9 安全无虞值
UCAN1_ESC_FUNC1|||0||I|UAVCANV1 ESC 1 输出功能
UCAN1_ESC_FUNC10|||0||I|UAVCANV1 ESC 10 输出功能
UCAN1_ESC_FUNC11|||0||I|UAVCANV1 ESC 11 输出功能
UCAN1_ESC_FUNC12|||0||I|UAVCANV1 ESC 12 输出功能
UCAN1_ESC_FUNC13|||0||I|UAVCANV1 ESC 13 输出功能
UCAN1_ESC_FUNC14|||0||I|UAVCANV1 ESC 14 输出功能
UCAN1_ESC_FUNC15|||0||I|UAVCANV1 ESC 15 输出功能
UCAN1_ESC_FUNC16|||0||I|UAVCANV1 ESC 16 输出功能
UCAN1_ESC_FUNC2|||0||I|UAVCANV1 ESC 2 输出函数
UCAN1_ESC_FUNC3|||0||I|UAVCANV1 ESC 3 输出功能
UCAN1_ESC_FUNC4|||0||I|UAVCANV1 ESC 4 输出功能
UCAN1_ESC_FUNC5|||0||I|UAVCANV1 ESC 5 输出功能
UCAN1_ESC_FUNC6|||0||I|UAVCANV1 ESC 6 输出功能
UCAN1_ESC_FUNC7|||0||I|UAVCANV1 ESC 7 输出功能
UCAN1_ESC_FUNC8|||0||I|UAVCANV1 ESC 8 输出功能
UCAN1_ESC_FUNC9|||0||I|UAVCANV1 ESC 9 输出功能
UCAN1_ESC_MAX1|0|8191|8191||I|乌阿夫强诺夫1 ESC 1 最高值
UCAN1_ESC_MAX10|0|8191|8191||I|UAVCANV1 ESC 10 最高值
UCAN1_ESC_MAX11|0|8191|8191||I|UAVCANV1 ESC 11 最高值
UCAN1_ESC_MAX12|0|8191|8191||I|UAVCANV1 ESC 12 最高值
UCAN1_ESC_MAX13|0|8191|8191||I|UAVCANV1 ESC 13 最高值
UCAN1_ESC_MAX14|0|8191|8191||I|乌阿夫强尼1 ESC 14 最高值
UCAN1_ESC_MAX15|0|8191|8191||I|UAVCANV1 ESC 15 最高值
UCAN1_ESC_MAX16|0|8191|8191||I|UAVCANV1 ESC 16 最高值
UCAN1_ESC_MAX2|0|8191|8191||I|UAVCANV1 ESC 2 最大值
UCAN1_ESC_MAX3|0|8191|8191||I|UAVCANV1 ESC 3 最高值
UCAN1_ESC_MAX4|0|8191|8191||I|SSC 4 最高值
UCAN1_ESC_MAX5|0|8191|8191||I|乌亚夫强诺夫1 ESC 5 最高值
UCAN1_ESC_MAX6|0|8191|8191||I|乌阿夫强诺夫1 ESC 6 最高值
UCAN1_ESC_MAX7|0|8191|8191||I|UAVCANV1 ESC 7 最高值
UCAN1_ESC_MAX8|0|8191|8191||I|UAVCANV1 ESC 8 最高值
UCAN1_ESC_MAX9|0|8191|8191||I|UAVCANV1 ESC 9 最高值
UCAN1_ESC_MIN1|0|8191|1||I|SS1 最低价值
UCAN1_ESC_MIN10|0|8191|1||I|UAVCANV1 ESC 10 最低价值
UCAN1_ESC_MIN11|0|8191|1||I|UAVCANV1 ESC 11 最低价值
UCAN1_ESC_MIN12|0|8191|1||I|UAVCANV1 ESC 12 最低价值
UCAN1_ESC_MIN13|0|8191|1||I|UAVCANV1 ESC 13 最低价值
UCAN1_ESC_MIN14|0|8191|1||I|UAVCANV1 ESC 14 最低价值
UCAN1_ESC_MIN15|0|8191|1||I|UAVCANV1 ESC 15 最低价值
UCAN1_ESC_MIN16|0|8191|1||I|UAVCANV1 ESC 16 最低价值
UCAN1_ESC_MIN2|0|8191|1||I|乌亚夫康诺夫1 ESC 2 最低价值
UCAN1_ESC_MIN3|0|8191|1||I|UAVCanav1 ESC 3 最低值
UCAN1_ESC_MIN4|0|8191|1||I|4 ESC 4 最低价值
UCAN1_ESC_MIN5|0|8191|1||I|UAVCANV1 ESC 5 最低价值
UCAN1_ESC_MIN6|0|8191|1||I|6 ESC 6 最低价值
UCAN1_ESC_MIN7|0|8191|1||I|UAVCANV1 ESC 7 最低价值
UCAN1_ESC_MIN8|0|8191|1||I|UAVCANV1 ESC 8 最低价值
UCAN1_ESC_MIN9|0|8191|1||I|SS 9 最低价值
UCAN1_ESC_PUB|-1|6143|-1||I|塞浦路斯欧洲安全委员会出版物港口身份证
UCAN1_ESC_REV|0|65535|0||I|UAVCanv1 的反向输出区域
UCAN1_GPS0_SUB|-1|6143|-1||I|GPS 0 订阅港口身份证
UCAN1_GPS1_SUB|-1|6143|-1||I|1 GPS 1 订阅港口身份证
UCAN1_GPS_PUB|-1|6143|-1||I|催眠全球定位系统出版物端口识别码
UCAN1_LG_BMS_SUB|-1|6143|-1||I|催眠遗留电池端口识别码
UCAN1_SERVO_PUB|-1|6143|-1||I|希伯勒·塞尔沃出版港口身份证
UCAN1_UORB_GPS|-1|6143|-1||I|传感器_gps uORB 超过 Chyphal 订阅端口标识 ID
UCAN1_UORB_GPS_P|-1|6143|-1||I|辛巴勒发布端口ID上传到 sensor_gps uORB
USB_MAV_MODE|||2||IB|指定 USB MAVLink 模式
UUV_DIRCT_PITCH|||0.0|||直接投球输入
UUV_DIRCT_ROLL|||0.0|||直接横滚输入
UUV_DIRCT_THRUST|||0.0|||直接推进输入
UUV_DIRCT_YAW|||0.0|||直接的雅乌输入
UUV_GAIN_X_D|||0.2|||D控制器X的收益
UUV_GAIN_X_P|||1.0|||获得P控制器X
UUV_GAIN_Y_D|||0.2|||获得D控制Y
UUV_GAIN_Y_P|||1.0|||获得P控制 Y
UUV_GAIN_Z_D|||0.2|||D控制Z的收益
UUV_GAIN_Z_P|||1.0|||获得P控制Z
UUV_INPUT_MODE|||0||I|选择输入模式
UUV_PITCH_D|||2.0|||惠差差利得
UUV_PITCH_P|||4.0|||切片按比例收益
UUV_ROLL_D|||1.5|||横滚差价收益
UUV_ROLL_P|||4.0|||横滚比例收益
UUV_SKIP_CTRL|||0||I|跳过控制器
UUV_STAB_MODE|||1||I|稳定模式(1)或位置控制(0)
UUV_YAW_D|||2.0|||亚乌差分收益
UUV_YAW_P|||4.0|||亚乌比例收益
UWB_INIT_OFF_X|||0.0|m||体形内UWB传感器X除以
UWB_INIT_OFF_Y|||0.0|m||世行传感器Y在身体架上被冲抵
UWB_INIT_OFF_Z|||0.0|m||体形体中划线
UWB_PORT_CFG|||0||IB|Ultrabland 定位传感器驱动器的序列配置
UWB_SENS_ROT|||0||I|世行感应器定向
UXRCE_DDS_AG_IP|||2130706433||I|uXRCE -DDS IP代理地址
UXRCE_DDS_CFG|||0||IB|UXRCE-DDS 客户端的序列配置
UXRCE_DDS_DOM_ID|||0||I|uXRCE-DDS域号
UXRCE_DDS_KEY|||1||I|uXRCE-DDS 会话键
UXRCE_DDS_PRT|0|65535|8888||I|uXRCE-DDS UDP 港口
UXRCE_DDS_PTCFG|0|2|0||I|uXRCE-DDS 参与配置
UXRCE_DDS_SYNCC|||Disabled (0)||I|启用 uXRCE-DDS 系统时钟同步
UXRCE_DDS_SYNCT|||Enabled (1)||I|启用 uXRCE- DDS 时间戳同步
VN_MODE|||0||I|矢量纳夫驱动模式
VOXL2_IO_BAUD|||921600|bit/s|I|UART M0065 博博率
VOXL2_IO_FUNC1|||0||I|VOXL2 IO 输出 PWM 频道1 输出函数
VOXL2_IO_FUNC2|||0||I|VOXL2 IO 输出 PWM 频道 2 输出函数
VOXL2_IO_FUNC3|||0||I|VOXL2 IO 输出 PWM 频道3 输出函数
VOXL2_IO_FUNC4|||0||I|VOXL2 IO 输出 PWM 频道 4 输出函数
VOXL2_IO_MAX|0|2000|2000|us|I|M0065 PWM Max 号车
VOXL2_IO_MIN|0|2000|1000|us|I|M0065 PWM Min(菲律宾妇女运动)
VOXL2_IO_REV|0|15|0||I|VOXL2 IO 输出的逆输出区域
VOXLPM_SHUNT_BAT|0.000000001|0.1|0.00063||B|VOXL 电源监测器 散射器 电池
VOXLPM_SHUNT_REG|0.000000001|0.1|0.0056||B|VOXL 动力监测器 监管部门
VOXL_ESC_BAUD|||250000|bit/s|I|以ART ESC的保赔率
VOXL_ESC_CONFIG|0|1|0||IB|ESC配置
VOXL_ESC_FUNC1|||0||I|VOXL ESC 输出 ESC 1 输出功能
VOXL_ESC_FUNC2|||0||I|VOXL ESC输出 ESC 2 输出功能
VOXL_ESC_FUNC3|||0||I|VOXL ESC 输出 ESC 3 输出功能
VOXL_ESC_FUNC4|||0||I|VOXL ESC 输出 ESC 4 输出功能
VOXL_ESC_MODE|0|2|0||IB|中速ESC模式
VOXL_ESC_PUB_BST|0|1|1||IB|允许发布电池状态
VOXL_ESC_REV|0|15|0||I|VOXL ESC 输出逆向输出区域
VOXL_ESC_RPM_MAX|||15000|rpm|I|特级ESC 降压马克斯
VOXL_ESC_RPM_MIN|||5500|rpm|I|中央ESCRPM MIN
VOXL_ESC_SDIR1|||0||I|自动ESC1号 旋转方向旗
VOXL_ESC_SDIR2|||0||I|自动ESC2号 旋转方向旗
VOXL_ESC_SDIR3|||0||I|自动导航系统3号 旋转方向旗
VOXL_ESC_SDIR4|||0||I|自动四向定位标志
VOXL_ESC_T_COSP|0.000|1.000|0.990|||UART ESC 龟类模式科斯菲
VOXL_ESC_T_DEAD|0|100|20||I|UART ESC 龟型滑坡车道死亡带
VOXL_ESC_T_EXPO|0|100|35||I|UART ESC 龟型滑坡汽车展出
VOXL_ESC_T_MINF|0.0|100.0|0.15|||UART ESC 龟类模式崩溃翻转车手STICK_MINF
VOXL_ESC_T_OVER|0|200|0||IB|UART ESC 超温度阈值(C值)
VOXL_ESC_T_PERC|1|100|90||I|UART ESC 龟型滑坡车轮翻转占百分之一
VOXL_ESC_T_WARN|0|200|0||IB|UART ESC 温度警告临界值(C值)
VOXL_ESC_VLOG|0|1|0||IB|经济、社会、文化权利委员会的杂草伐木
VTO_LOITER_ALT|20|300|80|m||空降轨道起飞相对高度
VT_ARSP_BLEND|0.00|30.00|8.0|m/s||垂起固定翼 · 过渡混合飞行速度
VT_ARSP_TRANS|0.00|30.00|10.0|m/s||垂起固定翼 · 过渡飞行速度
VT_BT_TILT_DUR|0.1|10|1.|s||垂起固定翼 · 车轮在后向过渡时 车轮会加速加速
VT_B_DEC_I|0|0.3|0.1|rad s/m||垂起固定翼 · 后向过渡减速设定点 投球我得到
VT_B_DEC_MSS|0.5|10|2.0|m/s^2||垂起固定翼 · 后转期间的减速大概是减速
VT_B_TRANS_DUR|0.1|20.00|10.0|s||垂起固定翼 · 后向过渡的最大持续时间
VT_B_TRANS_RAMP|0.0|20.0|3.0|s||垂起固定翼 · 后回过渡MC 摩托加速时间
VT_ELEV_MC_LOCK|||Enabled (1)||I|垂起固定翼 · 锁定控制表面在悬浮中
VT_FWD_THRUST_EN|||0||I|垂起固定翼 · 使用固定翼起动在悬浮中加速前进
VT_FWD_THRUST_SC|0.0|2.0|0.7|||垂起固定翼 · 固定翼起动推进力 以悬浮前方飞行
VT_FW_DIFTHR_EN|0|7|0||I|垂起固定翼 · 向前飞行中 不同的推力
VT_FW_DIFTHR_S_P|0.0|2.0|1.|||垂起固定翼 · 远航中 切片差分推力因数
VT_FW_DIFTHR_S_R|0.0|2.0|1.|||垂起固定翼 · 前进飞行的变速分推力系数
VT_FW_DIFTHR_S_Y|0.0|2.0|0.1|||垂起固定翼 · 远航中Yaw差分推力系数
VT_FW_MIN_ALT|0.0|200.0|0.0|m||垂起固定翼 · 四方海拔高度
VT_FW_QC_HMAX|0|?|0|m|I|垂起固定翼 · 最高高度四排
VT_FW_QC_P|0|180|0|deg|I|垂起固定翼 · 最大四分位投球门槛
VT_FW_QC_R|0|180|0|deg|I|垂起固定翼 · 最大四排最大横滚阈值
VT_F_TRANS_DUR|0.1|20.00|5.0|s||垂起固定翼 · 前线过渡的持续时间
VT_F_TRANS_THR|0.0|1.0|1.0|||前向转换油门
VT_F_TR_OL_TM|1.0|30.0|6.0|s||垂起固定翼 · 无高速前端过渡时间(开放循环)
VT_LND_PITCH_MIN|-10.0|45.0|-5.0|deg||垂起固定翼 · 盘旋着陆时的最低倾角角
VT_PITCH_MIN|-10.0|45.0|-5.0|deg||垂起固定翼 · 盘旋时最小投角角
VT_PSHER_SLEW|0|?|0.33|1/s||推进电机油门变化率
VT_QC_ALT_LOSS|0.0|200.0|0.0|m||垂起固定翼 · 4-cute无指挥的下坡阈值
VT_QC_T_ALT_LOSS|0|50|20.0|m||垂起固定翼 · 四甲酸四甲酸四甲酯过渡高度损失阈值
VT_SPOILER_MC_LD|-1|1|0.|norm||垂起固定翼 · 着陆时(偏僻),在着陆时,抛锚器会起伏
VT_TILT_FW|0.0|1.0|1.0|||垂起固定翼 · 自由工党的正常倾斜
VT_TILT_MC|0.0|1.0|0.0|||垂起固定翼 · 胡佛的正常倾斜
VT_TILT_TRANS|0.0|1.0|0.4|||垂起固定翼 · 向联邦妇女过渡的正常倾斜
VT_TRANS_MIN_TM|0.0|20.0|2.0|s||垂起固定翼 · 前沿过渡最低时间
VT_TRANS_P2_DUR|0.1|5.0|0.5|s||垂起固定翼 · 第一阶段过渡阶段第二阶段的有效期
VT_TRANS_TIMEOUT|0.1|30.00|15.0|s||垂起固定翼 · 前沿过渡超时
VT_TYPE|0|2|0||IB|垂起固定翼 · VTOL 类型 (投递器= 0, 转引器= 1, 标准值= 2)
WEIGHT_BASE|||-1.0|kg||车辆基重
WEIGHT_GROSS|||-1.0|kg||车辆毛重
WV_EN|||Disabled (0)||I|启用天气车厢
WV_GAIN|0.0|3.0|1.0|Hz||以天气波流横滚角度对阵
WV_ROLL_MIN|0|5|1.0|deg||天气窗控制器要求使用 raw 率的最低横滚角度设定点
WV_YRATE_MAX|0|120|90.0|deg/s||允许最大值 rawrat 天气窗控制器需求
ZENOH_ENABLE|||0||I|泽诺点亮
ctl_bw|10|250|75|Hz|I|速度控制器带宽
ctl_dir|0|1|1||I|反向方向 向后转
ctl_gain|0.00|1.00|1|C/rad||速度控制器收益
ctl_hz_idle|0.0|100.0|3.5|Hz||空速
ctl_start_rate|5|1000|25|1/s^2|I|递增率(eHz/s)
esc_index|0|15|0||I|以油门命令信息为索引的 ESC
id_ext_status|1|1000000|20034||I|延长身份识别
int_ext_status|0|1000000|50000|us|I|扩展状态间隔( μs)
int_status|?|1000000|50000|us|I|ESC状态间隔(微克)
mot_i_max|1|80|12|A||阿姆普的机动车当前限值
mot_kv|0|4000|2300|rpm/V|I|每伏RPM的机动车Kv
mot_ls|||0.0|H||母鸡的汽车诱导
mot_num_poles|2|40|14||I|电动机杆的数量
mot_rs|||0.0|Ohm||欧姆斯的机动抵抗
mot_v_accel|0.01|1.00|0.5|V||加速度限制(五)
mot_v_max|0|?|14.8|V||电压电压限制"""
