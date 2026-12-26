extends RefCounted
const ROWS="""ACRO_BAL_PITCH|0|3||||特技模式 · 阿克罗平衡派
ACRO_BAL_ROLL|0|3||||特技模式 · 亚克罗平衡卷
ACRO_OPTIONS||||||特技模式 · Acro 模式选项
ACRO_RP_EXPO|-0.5|0.95||||特技模式 · 亚克罗·劳尔/普惠博览会
ACRO_RP_RATE|1|1080||degrees per second||特技模式 · 亚克罗滚滚和切片费率
ACRO_RP_RATE_TC|0|1||seconds||特技模式 · Acro 横滚/切片率控制速度输入时间常数
ACRO_THR_MID|0|1||||特技模式 · 亚克罗·塞姆·米德
ACRO_TRAINER||||||特技模式 · 亚克罗教练
ACRO_Y_EXPO|-1.0|0.95||||特技模式 · 亚沃博览会
ACRO_Y_RATE|1|360||degrees per second||特技模式 · 亚克罗・亚乌率
ACRO_Y_RATE_TC|0|1||seconds||特技模式 · Acro yaw 电率控制输入时间常数
ADSB_EMIT_TYPE||||||爱慕型
ADSB_ICAO_ID|-1|16777215||||国际民航组织-ID车辆识别号码
ADSB_ICAO_SPECL||||||专用车辆的编号
ADSB_LEN_WIDTH||||||飞机长度和宽度
ADSB_LIST_ALT|0|32767||meters||ADSB 车辆名单高度滤波器
ADSB_LIST_MAX|1|100|||B|ADSB 车辆名单大小
ADSB_LIST_RADIUS|0|100000||meters||ADSB 车辆清单半径滤波器
ADSB_LOG||||||ADS-B伐木作业
ADSB_OFFSET_LAT||||||平面反冲
ADSB_OFFSET_LON||||||全球定位系统天线纵向偏移
ADSB_OPTIONS||||||ADS-B选项
ADSB_RF_CAPABLE||||||区域资源中心的能力
ADSB_RF_SELECT||||||转发器RF选择
ADSB_SQUAWK|0|7777||octal||乌鸦密码
ADSB_TYPE|||||B|ADSB类型
AFS_AMSL_ERR_GPS||||meters||GPS 以 AMSL 为基础的限制错误差值
AFS_AMSL_LIMIT||||meters||AMSL 限制
AFS_DUAL_LOSS||||||使双倍损失因GCS和GPS同时失灵而终止
AFS_ENABLE||||||启用高级不保险系统
AFS_GCS_TIMEOUT||||seconds||GSS 超时
AFS_GEOFENCE||||||启用地球防御系统 高级故障保险系统
AFS_HB_PIN||||||心跳的平平
AFS_MAN_PIN||||||手动活塞
AFS_MAX_COM_LOSS||||||通信损失事件的最大数量
AFS_MAX_GPS_LOSS||||||全球定位系统损失事件的最大数量
AFS_MAX_RANGE||||kilometers||最大允许范围
AFS_OPTIONS||||||战地服务团的备选办法
AFS_QNH_PRESSURE||||hectopascal||QNH压力
AFS_RC||||||启用 RC 高级不适安全
AFS_RC_FAIL_TIME||||seconds||驻地协调员的失败时间
AFS_RC_MAN_ONLY||||||仅在手动控制模式下才允许驻地协调员终止
AFS_TERMINATE||||||力量消灭
AFS_TERM_ACTION||||||终止行动
AFS_TERM_PIN||||||终止潘氏病
AFS_WP_COMMS||||||通信路口
AFS_WP_GPS_LOSS||||||GPS 失去路标
AHRS_COMP_BETA|0.001|0.5||||AHRS 速率补充滤波器Beta系数
AHRS_CUSTOM_PIT|-180|180||degrees||董事会方向投球
AHRS_CUSTOM_ROLL|-180|180||degrees||下图
AHRS_CUSTOM_YAW|-180|180||degrees||董事会方向 yaw 部分
AHRS_EKF_TYPE||||||使用 NAVIKF Kalman 滤波器来估计姿态和位置
AHRS_GPS_GAIN|0.0|1.0||||AHRS全球定位系统的收益
AHRS_GPS_MINSATS|0|10||||AHRS GPS 最低卫星
AHRS_GPS_USE||||||姿态参考系统使用卫星定位
AHRS_OPTIONS||||||任择性AHRS行为
AHRS_ORIENTATION||||||董事会的定向
AHRS_RP_P|0.1|0.4||||HRS RPP(美国人权研究协会)
AHRS_TRIM_X|-0.1745|+0.1745||radians||AHRS 修剪卷
AHRS_TRIM_Y|-0.1745|+0.1745||radians||ATHRS 特里姆·皮奇
AHRS_TRIM_Z|-0.1745|+0.1745||radians||航向微调
AHRS_WIND_MAX|0|127||meters per second||最大风速
AHRS_YAW_P|0.1|0.4||||亚乌P
AIS_LIST_MAX|1|100||||AIS船号清单大小
AIS_LOGGING||||||AIS 伐木选项
AIS_TIME_OUT|1|2000||seconds||AIS 舰船暂停
AIS_TYPE|||||B|AIS 接收机类型
ANGLE_MAX|1000|8000||centidegrees||角度 Max
ARMING_ACCTHRESH|0.25|3.0||meters per square second||加速度计误差临界值
ARMING_CHECK||||||解锁前检查掩码
ARMING_CRSDP_IGN||||||禁用崩溃倾斜配置检查
ARMING_MAGTHRESH|0|500||milligauss||引力磁场强度误差阈值与地球磁模型
ARMING_MIS_ITEMS||||||需要特派团物品
ARMING_NEED_LOC||||||需要车辆位置
ARMING_OPTIONS||||||准备备战选项
ARMING_RUDDER||||||配备路德驱动/可失能装置
AROT_AS_ACC_MAX|30|60||centimeters per square second||前进加速限制
AROT_COL_FILT_E|0.2|0.5||hertz||进入阶段集体滤波器
AROT_COL_FILT_G|0.03|0.15||hertz||滑动阶段集体滤波器
AROT_ENABLE||||||启用 RSC 设置点的设置
AROT_FW_V_FF|0|1||||电速( 水平) 向前推进
AROT_FW_V_P|0.1|6.0||||P收益
AROT_HS_P|0.3|1||||头速控制器P收益
AROT_HS_SENSOR|0.5|3||seconds||主旋涡RPM传感器
AROT_HS_SET_PT|1000|2800||Revolutions Per Minute||目标速度
AROT_TARG_SP|800|2000||centimeters per second||目标滑坡地面速度
ARSPD2_AUTOCAL||||||此飞行器不使用此参数和函数。 总是设置为 0
ARSPD2_BUS|||||B|高速I2C巴士
ARSPD2_DEVID|||||R|高速身份证明
ARSPD2_OFFSET||||||空速(以美元计)
ARSPD2_PIN||||||高速针
ARSPD2_PSI_RANGE||||||设备PSI范围
ARSPD2_RATIO||||||空速速率
ARSPD2_SKIP_CAL||||||启动时跳过空速偏移校准
ARSPD2_TUBE_ORDR||||||控制式皮管订单
ARSPD2_TYPE||||||空速型号
ARSPD2_USE||||||使用空速
ARSPD_AUTOCAL||||||此飞行器不使用此参数和函数。 总是设置为 0
ARSPD_BUS|||||B|高速I2C巴士
ARSPD_DEVID|||||R|高速身份证明
ARSPD_ENABLE||||||空中加速装置
ARSPD_OFFSET||||||空速(以美元计)
ARSPD_OFF_PCNT|0.0|10.0||percent||最大偏移速度错误
ARSPD_OPTIONS||||||空速选项比特镜
ARSPD_PIN||||||高速针
ARSPD_PRIMARY||||||初级空中高速传感器
ARSPD_PSI_RANGE||||||设备PSI范围
ARSPD_RATIO||||||空速速率
ARSPD_SKIP_CAL||||||启动时跳过空速偏移校准
ARSPD_TUBE_ORDER||||||控制式皮管订单
ARSPD_TUBE_ORDR||||||控制式皮管订单
ARSPD_TYPE||||||空速型号
ARSPD_USE||||||使用空速
ARSPD_WIND_GATE|0.0|10.0||||重生一致检查门的大小
ARSPD_WIND_MAX||||meters per second||最大速度和地面速度差异
ARSPD_WIND_WARN||||meters per second||飞行速度和全球定位系统速度差异 警告
ATC_ACCEL_P_MAX|0|180000||centidegrees per square second||姿态控制 · 加速马克斯的切入
ATC_ACCEL_R_MAX|0|180000||centidegrees per square second||姿态控制 · 加速最大转速
ATC_ACCEL_Y_MAX|0|72000||centidegrees per square second||姿态控制 · 亚乌队加速马克斯
ATC_ANGLE_BOOST||||||姿态控制 · 角推车
ATC_ANG_LIM_TC|0.5|10.0||||姿态控制 · 角度限制( 以保持高度) 时间常数
ATC_ANG_PIT_P|3.000|12.000||||姿态控制 · 切入轴角度控制器 P 增益
ATC_ANG_RLL_P|3.000|12.000||||姿态控制 · 滚轴角度控制器 P 增益
ATC_ANG_YAW_P|3.000|12.000||||姿态控制 · 亚乌轴角控制器 P 增益
ATC_HOVR_ROL_TRM|0|1000||centidegrees||姿态控制 · 胡佛卷Trim
ATC_INPUT_TC|0|1||seconds||姿态控制 · 姿态控制输入时间常数
ATC_LAND_P_MULT|0.25|1.0||||姿态控制 · 着陆投球获得乘数
ATC_LAND_R_MULT|0.25|1.0||||姿态控制 · 着陆横滚增益乘数
ATC_LAND_Y_MULT|0.25|1.0||||姿态控制 · 落地的驼鹿会得到乘数
ATC_PIRO_COMP||||||姿态控制 · 皮罗连线启动
ATC_RATE_FF_ENAB||||||姿态控制 · 速率向前进启用
ATC_RATE_P_MAX|0|1080||degrees per second||姿态控制 · 角速速率最大为 pitch
ATC_RATE_R_MAX|0|1080||degrees per second||姿态控制 · 角速率最大号为横滚
ATC_RATE_Y_MAX|0|1080||degrees per second||姿态控制 · 亚乌的角速速最大
ATC_RAT_PIT_D|0.0|0.05||||姿态控制 · 切换轴速率控制器 D 增益
ATC_RAT_PIT_D_FF|0|0.02||||姿态控制 · 坑式衍生饲料向前进收益
ATC_RAT_PIT_FF|0|0.5||||姿态控制 · 切换轴速率控制器向前进
ATC_RAT_PIT_FLTD|5|100||hertz||姿态控制 · Hz的 pitch 轴速率控制源衍生频率
ATC_RAT_PIT_FLTE|0|100||hertz||姿态控制 · Hz 中的 pitch 轴率控制器错误频率
ATC_RAT_PIT_FLTT|5|100||hertz||姿态控制 · Hz的切片轴速率控制控制器目标频率
ATC_RAT_PIT_I|0.01|2.0||||姿态控制 · 切片轴速率控制器我得到
ATC_RAT_PIT_ILMI|0|1||||姿态控制 · 切入轴速率控制器I-期中最小泄漏
ATC_RAT_PIT_IMAX|0|1||||姿态控制 · 精密轴速率控制器我得到最大值
ATC_RAT_PIT_NEF|1|8||||姿态控制 · 切换错误记分器过滤索引
ATC_RAT_PIT_NTF|1|8||||姿态控制 · 切换目标记分过滤索引
ATC_RAT_PIT_P|0.01|0.50||||姿态控制 · 切换轴速率控制器 P 收益
ATC_RAT_PIT_PDMX|0|1||||姿态控制 · 切入轴速率控制器 PD 和最大值
ATC_RAT_PIT_SMAX|0|200||||姿态控制 · 切片切换率限制
ATC_RAT_RLL_D|0.0|0.05||||姿态控制 · 滚轴速率控制器D增益
ATC_RAT_RLL_D_FF|0|0.02||||姿态控制 · 横滚衍生进料增益
ATC_RAT_RLL_FF|0|0.5||||姿态控制 · 滚轴速率控制器向前进
ATC_RAT_RLL_FLTD|5|100||hertz||姿态控制 · 轴速率控制器衍生频率在赫兹
ATC_RAT_RLL_FLTE|0|100||hertz||姿态控制 · 轴速率控制器在赫兹的错误频率横滚
ATC_RAT_RLL_FLTT|5|100||hertz||姿态控制 · 轴速率控制器目标频率在赫兹
ATC_RAT_RLL_I|0.01|2.0||||姿态控制 · 滚轴速率控制器我得到
ATC_RAT_RLL_ILMI|0|1||||姿态控制 · 滚轴速率控制器I-期漏水最低限值
ATC_RAT_RLL_IMAX|0|1||||姿态控制 · 滚轴速率控制器我得到最大
ATC_RAT_RLL_NEF|1|8||||姿态控制 · 横滚错误记分器过滤索引
ATC_RAT_RLL_NTF|1|8||||姿态控制 · 横滚目标记号过滤索引
ATC_RAT_RLL_P|0.01|0.5||||姿态控制 · 滚轴速率控制器 P 增益
ATC_RAT_RLL_PDMX|0|1||||姿态控制 · 滚轴速率控制器 PD 最大和最大
ATC_RAT_RLL_SMAX|0|200||||姿态控制 · 横滚电流率限制
ATC_RAT_YAW_D|0.000|0.02||||姿态控制 · Yaw轴速率控制器D收益
ATC_RAT_YAW_D_FF|0|0.02||||姿态控制 · 亚乌衍生饲料向前进收益
ATC_RAT_YAW_FF|0|0.5||||姿态控制 · Yaw 轴速率控制器向前进
ATC_RAT_YAW_FLTD|5|50||hertz||姿态控制 · Hz的亚乌轴率控制源衍生频率
ATC_RAT_YAW_FLTE|0|20||hertz||姿态控制 · Hz的亚乌轴率控制器错误频率
ATC_RAT_YAW_FLTT|1|50||hertz||姿态控制 · 在赫兹的亚乌轴速率控制控制目标频率
ATC_RAT_YAW_I|0.010|1.0||||姿态控制 · Yaw轴速率控制器我得到
ATC_RAT_YAW_ILMI|0|1||||姿态控制 · 亚日轴速率控制器I-期最低泄漏
ATC_RAT_YAW_IMAX|0|1||||姿态控制 · Yaw 轴速率控制器我得到最大
ATC_RAT_YAW_NEF|1|8||||姿态控制 · Yaw 错误记分器过滤索引
ATC_RAT_YAW_NTF|1|8||hertz||姿态控制 · 亚乌目标记分滤波器索引
ATC_RAT_YAW_P|0.10|2.50||||姿态控制 · Yaw轴速率控制器P收益
ATC_RAT_YAW_PDMX|0|1||||姿态控制 · 亚日轴速率控制器 PD 最大和最大
ATC_RAT_YAW_SMAX|0|200||||姿态控制 · 电流率限制
ATC_SLEW_YAW|500|18000||centidegrees per second||姿态控制 · 亚乌目标射杀率
ATC_THR_G_BOOST|0|1||||姿态控制 · 减速增益
ATC_THR_MIX_MAN|0.1|0.9||||姿态控制 · 《喉咙混凝土手册》
ATC_THR_MIX_MAX|0.5|0.9||||姿态控制与油门最大混合比
ATC_THR_MIX_MIN|0.1|0.25||||姿态控制 · 混合混合氧化氢最低限量
AUTOTUNE_ACC_MAX|1|4000||||自动调制最大允许角加速度
AUTOTUNE_AGGR|0.05|0.10||||自动攻击性
AUTOTUNE_AXES||||||自动图轴位图符
AUTOTUNE_FRQ_MAX|50|120||||自动调用最大扫频频率
AUTOTUNE_FRQ_MIN|10|30||||自动调用最小扫频频率
AUTOTUNE_GN_MAX|1|2.5||||自动调用最大响应收益
AUTOTUNE_MIN_D|0.0001|0.005||||自动调制最小 D
AUTOTUNE_RAT_MAX|0|500||||自动显示最大允许角速率
AUTOTUNE_SEQ||||||自动调制序列比特马克
AUTOTUNE_VELXY_P|0|1||||自动图速 Xy P 增益
AUTO_OPTIONS||||||自动模式选项
AVD_ENABLE||||||使用 ADSB 使撤销成为可能
AVD_F_ACTION||||||避免碰撞行为
AVD_F_ALT_MIN||||meters||避免ADS-B最低高度
AVD_F_DIST_XY||||meters||距离差失XY
AVD_F_DIST_Z||||meters||距离失效 Z
AVD_F_RCVRY||||||故障后恢复行为
AVD_F_TIME||||seconds||时间地平线失败
AVD_OBS_MAX||||||跟踪的最大障碍数量
AVD_W_ACTION||||||避免碰撞行为 - 警告
AVD_W_DIST_XY||||meters||远处警告 XY
AVD_W_DIST_Z||||meters||距离警告Z
AVD_W_TIME||||seconds||时代地平线警告
AVOID_ACCEL_MAX|0|9||meters per square second||避免最大加速度
AVOID_ALT_MIN|0|6||meters||避免最低高度
AVOID_ANGLE_MAX|0|4500||centidegrees||在非GPS飞行模式中避免最大倾斜角度
AVOID_BACKUP_DZ|0|2||meters||避免在停止和退后之间从障碍物中分离出死区
AVOID_BACKUP_SPD|0|2||meters per second||避免最大水平备份速度
AVOID_BACKZ_SPD|0|2||meters per second||避免最大垂直备份速度
AVOID_BEHAVE||||||避免行为
AVOID_DIST_MAX|1|30||meters||非全球定位系统飞行模式中避免距离最大值
AVOID_ENABLE||||||避免控制使/无法使用
AVOID_MARGIN|1|10||meters||避免全球定位系统模式的距离差
BARO1_DEVID|||||R|拜洛身份证
BARO1_GND_PRESS||||pascal|R|地面压力
BARO1_WCF_BCK|-1.0|1.0||||X向负向(向后)的压力误差系数
BARO1_WCF_DN|-1.0|1.0||||负 Z 方向( 下) 的压力误差系数
BARO1_WCF_ENABLE||||||风能系数被激活
BARO1_WCF_FWD|-1.0|1.0||||负 X 方向的压力误差系数( 前向)
BARO1_WCF_LFT|-1.0|1.0||||负Y方向(左)的压力误差系数
BARO1_WCF_RGT|-1.0|1.0||||阳Y方向的压力误差系数(右)
BARO1_WCF_UP|-1.0|1.0||||Z方向正值( 上) 的压力误差系数
BARO2_DEVID|||||R|拜洛ID2号
BARO2_GND_PRESS||||pascal|R|地面压力
BARO2_WCF_BCK|-1.0|1.0||||X向负向(向后)的压力误差系数
BARO2_WCF_DN|-1.0|1.0||||负 Z 方向( 下) 的压力误差系数
BARO2_WCF_ENABLE||||||风能系数被激活
BARO2_WCF_FWD|-1.0|1.0||||负 X 方向的压力误差系数( 前向)
BARO2_WCF_LFT|-1.0|1.0||||负Y方向(左)的压力误差系数
BARO2_WCF_RGT|-1.0|1.0||||阳Y方向的压力误差系数(右)
BARO2_WCF_UP|-1.0|1.0||||Z方向正值( 上) 的压力误差系数
BARO3_DEVID|||||R|拜洛ID3号
BARO3_GND_PRESS||||pascal|R|绝对压力
BARO3_WCF_BCK|-1.0|1.0||||X向负向(向后)的压力误差系数
BARO3_WCF_DN|-1.0|1.0||||负 Z 方向( 下) 的压力误差系数
BARO3_WCF_ENABLE||||||风能系数被激活
BARO3_WCF_FWD|-1.0|1.0||||负 X 方向的压力误差系数( 前向)
BARO3_WCF_LFT|-1.0|1.0||||负Y方向(左)的压力误差系数
BARO3_WCF_RGT|-1.0|1.0||||阳Y方向的压力误差系数(右)
BARO3_WCF_UP|-1.0|1.0||||Z方向正值( 上) 的压力误差系数
BARO_ALTERR_MAX|0|5000||meters||高度误差最大
BARO_ALT_OFFSET||||meters||高度偏移
BARO_EXT_BUS||||||外部巴洛公共汽车
BARO_FIELD_ELV||||meters||字段高
BARO_FLTR_RNG|0|100||percent||接受样本的范围
BARO_GND_TEMP||||degrees Celsius||地面温度
BARO_OPTIONS||||||气压计选项
BARO_PRIMARY||||||小学气压计
BARO_PROBE_EXT||||||外部气压计进行探测
BATT2_AMP_OFFSET||||volt||电池2 · 电流零点偏移
BATT2_AMP_PERVLT||||ampere per volt||电池2 · 每伏对应电流
BATT2_ARM_MAH||||milliampere hour||电池2 · 解锁剩余容量要求
BATT2_ARM_VOLT||||volt||电池2 · 解锁电压要求
BATT2_CAPACITY||||milliampere hour||电池2 · 额定容量
BATT2_CRT_MAH||||milliampere hour||电池2 · 严重低容量阈值
BATT2_CRT_VOLT||||volt||电池2 · 严重低电压阈值
BATT2_CURR_MULT|.1|10||||电池2 · 电流倍率
BATT2_CURR_PIN|||||B|电池2 · 电流采样引脚
BATT2_ESC_INDEX|0|10||||电池2 · 电调索引
BATT2_ESC_MASK||||||电池2 · 电调选择掩码
BATT2_FL_FF|0|10||||电池2 · 液位满量程
BATT2_FL_FLTR|-1|1||hertz|B|电池2 · 液位滤波
BATT2_FL_FS|0|10||||电池2 · 液位传感比例
BATT2_FL_FT|0|10||||电池2 · 液位类型
BATT2_FL_OFF|0|10||||电池2 · 液位偏移
BATT2_FL_PIN||||||电池2 · 液位传感引脚
BATT2_FL_VLT_MIN|0.01|10||volt||电池2 · 液位最低电压
BATT2_FL_V_MULT|0.01|10||||电池2 · 液位电压倍率
BATT2_FS_CRT_ACT||||||电池2 · 严重低电动作
BATT2_FS_LOW_ACT||||||电池2 · 低电保护动作
BATT2_FS_VOLTSRC||||||电池2 · 保护电压来源
BATT2_I2C_ADDR|0|127|||B|电池2 · I²C地址
BATT2_I2C_BUS|0|3|||B|电池2 · I²C总线
BATT2_LOW_MAH||||milliampere hour||电池2 · 低剩余容量阈值
BATT2_LOW_TIMER|0|120||seconds||电池2 · 低电持续时间
BATT2_LOW_VOLT||||volt||电池2 · 低电压阈值
BATT2_MAX_AMPS|1|400||ampere||电池2 · 最大电流
BATT2_MAX_VOLT|7|100||||电池2 · 最大电压
BATT2_MONITOR|||||B|电池2 · 监测方式
BATT2_OPTIONS||||||电池2 · 监测选项
BATT2_SERIAL_NUM||||||电池2 · 序列号
BATT2_SHUNT|0.0001|0.01||Ohm||电池2 · 分流电阻
BATT2_SUM_MASK||||||电池2 · 合并监测掩码
BATT2_VLT_OFFSET||||volt||电池2 · 电压零点偏移
BATT2_VOLT_MULT||||||电池2 · 电压分压比
BATT2_VOLT_PIN|||||B|电池2 · 电压采样引脚
BATT3_AMP_OFFSET||||volt||电池3 · 电流零点偏移
BATT3_AMP_PERVLT||||ampere per volt||电池3 · 每伏对应电流
BATT3_ARM_MAH||||milliampere hour||电池3 · 解锁剩余容量要求
BATT3_ARM_VOLT||||volt||电池3 · 解锁电压要求
BATT3_CAPACITY||||milliampere hour||电池3 · 额定容量
BATT3_CRT_MAH||||milliampere hour||电池3 · 严重低容量阈值
BATT3_CRT_VOLT||||volt||电池3 · 严重低电压阈值
BATT3_CURR_MULT|.1|10||||电池3 · 电流倍率
BATT3_CURR_PIN|||||B|电池3 · 电流采样引脚
BATT3_ESC_INDEX|0|10||||电池3 · 电调索引
BATT3_ESC_MASK||||||电池3 · 电调选择掩码
BATT3_FL_FF|0|10||||电池3 · 液位满量程
BATT3_FL_FLTR|-1|1||hertz|B|电池3 · 液位滤波
BATT3_FL_FS|0|10||||电池3 · 液位传感比例
BATT3_FL_FT|0|10||||电池3 · 液位类型
BATT3_FL_OFF|0|10||||电池3 · 液位偏移
BATT3_FL_PIN||||||电池3 · 液位传感引脚
BATT3_FL_VLT_MIN|0.01|10||volt||电池3 · 液位最低电压
BATT3_FL_V_MULT|0.01|10||||电池3 · 液位电压倍率
BATT3_FS_CRT_ACT||||||电池3 · 严重低电动作
BATT3_FS_LOW_ACT||||||电池3 · 低电保护动作
BATT3_FS_VOLTSRC||||||电池3 · 保护电压来源
BATT3_I2C_ADDR|0|127|||B|电池3 · I²C地址
BATT3_I2C_BUS|0|3|||B|电池3 · I²C总线
BATT3_LOW_MAH||||milliampere hour||电池3 · 低剩余容量阈值
BATT3_LOW_TIMER|0|120||seconds||电池3 · 低电持续时间
BATT3_LOW_VOLT||||volt||电池3 · 低电压阈值
BATT3_MAX_AMPS|1|400||ampere||电池3 · 最大电流
BATT3_MAX_VOLT|7|100||||电池3 · 最大电压
BATT3_MONITOR|||||B|电池3 · 监测方式
BATT3_OPTIONS||||||电池3 · 监测选项
BATT3_SERIAL_NUM||||||电池3 · 序列号
BATT3_SHUNT|0.0001|0.01||Ohm||电池3 · 分流电阻
BATT3_SUM_MASK||||||电池3 · 合并监测掩码
BATT3_VLT_OFFSET||||volt||电池3 · 电压零点偏移
BATT3_VOLT_MULT||||||电池3 · 电压分压比
BATT3_VOLT_PIN|||||B|电池3 · 电压采样引脚
BATT4_AMP_OFFSET||||volt||电池4 · 电流零点偏移
BATT4_AMP_PERVLT||||ampere per volt||电池4 · 每伏对应电流
BATT4_ARM_MAH||||milliampere hour||电池4 · 解锁剩余容量要求
BATT4_ARM_VOLT||||volt||电池4 · 解锁电压要求
BATT4_CAPACITY||||milliampere hour||电池4 · 额定容量
BATT4_CRT_MAH||||milliampere hour||电池4 · 严重低容量阈值
BATT4_CRT_VOLT||||volt||电池4 · 严重低电压阈值
BATT4_CURR_MULT|.1|10||||电池4 · 电流倍率
BATT4_CURR_PIN|||||B|电池4 · 电流采样引脚
BATT4_ESC_INDEX|0|10||||电池4 · 电调索引
BATT4_ESC_MASK||||||电池4 · 电调选择掩码
BATT4_FL_FF|0|10||||电池4 · 液位满量程
BATT4_FL_FLTR|-1|1||hertz|B|电池4 · 液位滤波
BATT4_FL_FS|0|10||||电池4 · 液位传感比例
BATT4_FL_FT|0|10||||电池4 · 液位类型
BATT4_FL_OFF|0|10||||电池4 · 液位偏移
BATT4_FL_PIN||||||电池4 · 液位传感引脚
BATT4_FL_VLT_MIN|0.01|10||volt||电池4 · 液位最低电压
BATT4_FL_V_MULT|0.01|10||||电池4 · 液位电压倍率
BATT4_FS_CRT_ACT||||||电池4 · 严重低电动作
BATT4_FS_LOW_ACT||||||电池4 · 低电保护动作
BATT4_FS_VOLTSRC||||||电池4 · 保护电压来源
BATT4_I2C_ADDR|0|127|||B|电池4 · I²C地址
BATT4_I2C_BUS|0|3|||B|电池4 · I²C总线
BATT4_LOW_MAH||||milliampere hour||电池4 · 低剩余容量阈值
BATT4_LOW_TIMER|0|120||seconds||电池4 · 低电持续时间
BATT4_LOW_VOLT||||volt||电池4 · 低电压阈值
BATT4_MAX_AMPS|1|400||ampere||电池4 · 最大电流
BATT4_MAX_VOLT|7|100||||电池4 · 最大电压
BATT4_MONITOR|||||B|电池4 · 监测方式
BATT4_OPTIONS||||||电池4 · 监测选项
BATT4_SERIAL_NUM||||||电池4 · 序列号
BATT4_SHUNT|0.0001|0.01||Ohm||电池4 · 分流电阻
BATT4_SUM_MASK||||||电池4 · 合并监测掩码
BATT4_VLT_OFFSET||||volt||电池4 · 电压零点偏移
BATT4_VOLT_MULT||||||电池4 · 电压分压比
BATT4_VOLT_PIN|||||B|电池4 · 电压采样引脚
BATT5_AMP_OFFSET||||volt||电池5 · 电流零点偏移
BATT5_AMP_PERVLT||||ampere per volt||电池5 · 每伏对应电流
BATT5_ARM_MAH||||milliampere hour||电池5 · 解锁剩余容量要求
BATT5_ARM_VOLT||||volt||电池5 · 解锁电压要求
BATT5_CAPACITY||||milliampere hour||电池5 · 额定容量
BATT5_CRT_MAH||||milliampere hour||电池5 · 严重低容量阈值
BATT5_CRT_VOLT||||volt||电池5 · 严重低电压阈值
BATT5_CURR_MULT|.1|10||||电池5 · 电流倍率
BATT5_CURR_PIN|||||B|电池5 · 电流采样引脚
BATT5_ESC_INDEX|0|10||||电池5 · 电调索引
BATT5_ESC_MASK||||||电池5 · 电调选择掩码
BATT5_FL_FF|0|10||||电池5 · 液位满量程
BATT5_FL_FLTR|-1|1||hertz|B|电池5 · 液位滤波
BATT5_FL_FS|0|10||||电池5 · 液位传感比例
BATT5_FL_FT|0|10||||电池5 · 液位类型
BATT5_FL_OFF|0|10||||电池5 · 液位偏移
BATT5_FL_PIN||||||电池5 · 液位传感引脚
BATT5_FL_VLT_MIN|0.01|10||volt||电池5 · 液位最低电压
BATT5_FL_V_MULT|0.01|10||||电池5 · 液位电压倍率
BATT5_FS_CRT_ACT||||||电池5 · 严重低电动作
BATT5_FS_LOW_ACT||||||电池5 · 低电保护动作
BATT5_FS_VOLTSRC||||||电池5 · 保护电压来源
BATT5_I2C_ADDR|0|127|||B|电池5 · I²C地址
BATT5_I2C_BUS|0|3|||B|电池5 · I²C总线
BATT5_LOW_MAH||||milliampere hour||电池5 · 低剩余容量阈值
BATT5_LOW_TIMER|0|120||seconds||电池5 · 低电持续时间
BATT5_LOW_VOLT||||volt||电池5 · 低电压阈值
BATT5_MAX_AMPS|1|400||ampere||电池5 · 最大电流
BATT5_MAX_VOLT|7|100||||电池5 · 最大电压
BATT5_MONITOR|||||B|电池5 · 监测方式
BATT5_OPTIONS||||||电池5 · 监测选项
BATT5_SERIAL_NUM||||||电池5 · 序列号
BATT5_SHUNT|0.0001|0.01||Ohm||电池5 · 分流电阻
BATT5_SUM_MASK||||||电池5 · 合并监测掩码
BATT5_VLT_OFFSET||||volt||电池5 · 电压零点偏移
BATT5_VOLT_MULT||||||电池5 · 电压分压比
BATT5_VOLT_PIN|||||B|电池5 · 电压采样引脚
BATT6_AMP_OFFSET||||volt||电池6 · 电流零点偏移
BATT6_AMP_PERVLT||||ampere per volt||电池6 · 每伏对应电流
BATT6_ARM_MAH||||milliampere hour||电池6 · 解锁剩余容量要求
BATT6_ARM_VOLT||||volt||电池6 · 解锁电压要求
BATT6_CAPACITY||||milliampere hour||电池6 · 额定容量
BATT6_CRT_MAH||||milliampere hour||电池6 · 严重低容量阈值
BATT6_CRT_VOLT||||volt||电池6 · 严重低电压阈值
BATT6_CURR_MULT|.1|10||||电池6 · 电流倍率
BATT6_CURR_PIN|||||B|电池6 · 电流采样引脚
BATT6_ESC_INDEX|0|10||||电池6 · 电调索引
BATT6_ESC_MASK||||||电池6 · 电调选择掩码
BATT6_FL_FF|0|10||||电池6 · 液位满量程
BATT6_FL_FLTR|-1|1||hertz|B|电池6 · 液位滤波
BATT6_FL_FS|0|10||||电池6 · 液位传感比例
BATT6_FL_FT|0|10||||电池6 · 液位类型
BATT6_FL_OFF|0|10||||电池6 · 液位偏移
BATT6_FL_PIN||||||电池6 · 液位传感引脚
BATT6_FL_VLT_MIN|0.01|10||volt||电池6 · 液位最低电压
BATT6_FL_V_MULT|0.01|10||||电池6 · 液位电压倍率
BATT6_FS_CRT_ACT||||||电池6 · 严重低电动作
BATT6_FS_LOW_ACT||||||电池6 · 低电保护动作
BATT6_FS_VOLTSRC||||||电池6 · 保护电压来源
BATT6_I2C_ADDR|0|127|||B|电池6 · I²C地址
BATT6_I2C_BUS|0|3|||B|电池6 · I²C总线
BATT6_LOW_MAH||||milliampere hour||电池6 · 低剩余容量阈值
BATT6_LOW_TIMER|0|120||seconds||电池6 · 低电持续时间
BATT6_LOW_VOLT||||volt||电池6 · 低电压阈值
BATT6_MAX_AMPS|1|400||ampere||电池6 · 最大电流
BATT6_MAX_VOLT|7|100||||电池6 · 最大电压
BATT6_MONITOR|||||B|电池6 · 监测方式
BATT6_OPTIONS||||||电池6 · 监测选项
BATT6_SERIAL_NUM||||||电池6 · 序列号
BATT6_SHUNT|0.0001|0.01||Ohm||电池6 · 分流电阻
BATT6_SUM_MASK||||||电池6 · 合并监测掩码
BATT6_VLT_OFFSET||||volt||电池6 · 电压零点偏移
BATT6_VOLT_MULT||||||电池6 · 电压分压比
BATT6_VOLT_PIN|||||B|电池6 · 电压采样引脚
BATT7_AMP_OFFSET||||volt||电池7 · 电流零点偏移
BATT7_AMP_PERVLT||||ampere per volt||电池7 · 每伏对应电流
BATT7_ARM_MAH||||milliampere hour||电池7 · 解锁剩余容量要求
BATT7_ARM_VOLT||||volt||电池7 · 解锁电压要求
BATT7_CAPACITY||||milliampere hour||电池7 · 额定容量
BATT7_CRT_MAH||||milliampere hour||电池7 · 严重低容量阈值
BATT7_CRT_VOLT||||volt||电池7 · 严重低电压阈值
BATT7_CURR_MULT|.1|10||||电池7 · 电流倍率
BATT7_CURR_PIN|||||B|电池7 · 电流采样引脚
BATT7_ESC_INDEX|0|10||||电池7 · 电调索引
BATT7_ESC_MASK||||||电池7 · 电调选择掩码
BATT7_FL_FF|0|10||||电池7 · 液位满量程
BATT7_FL_FLTR|-1|1||hertz|B|电池7 · 液位滤波
BATT7_FL_FS|0|10||||电池7 · 液位传感比例
BATT7_FL_FT|0|10||||电池7 · 液位类型
BATT7_FL_OFF|0|10||||电池7 · 液位偏移
BATT7_FL_PIN||||||电池7 · 液位传感引脚
BATT7_FL_VLT_MIN|0.01|10||volt||电池7 · 液位最低电压
BATT7_FL_V_MULT|0.01|10||||电池7 · 液位电压倍率
BATT7_FS_CRT_ACT||||||电池7 · 严重低电动作
BATT7_FS_LOW_ACT||||||电池7 · 低电保护动作
BATT7_FS_VOLTSRC||||||电池7 · 保护电压来源
BATT7_I2C_ADDR|0|127|||B|电池7 · I²C地址
BATT7_I2C_BUS|0|3|||B|电池7 · I²C总线
BATT7_LOW_MAH||||milliampere hour||电池7 · 低剩余容量阈值
BATT7_LOW_TIMER|0|120||seconds||电池7 · 低电持续时间
BATT7_LOW_VOLT||||volt||电池7 · 低电压阈值
BATT7_MAX_AMPS|1|400||ampere||电池7 · 最大电流
BATT7_MAX_VOLT|7|100||||电池7 · 最大电压
BATT7_MONITOR|||||B|电池7 · 监测方式
BATT7_OPTIONS||||||电池7 · 监测选项
BATT7_SERIAL_NUM||||||电池7 · 序列号
BATT7_SHUNT|0.0001|0.01||Ohm||电池7 · 分流电阻
BATT7_SUM_MASK||||||电池7 · 合并监测掩码
BATT7_VLT_OFFSET||||volt||电池7 · 电压零点偏移
BATT7_VOLT_MULT||||||电池7 · 电压分压比
BATT7_VOLT_PIN|||||B|电池7 · 电压采样引脚
BATT8_AMP_OFFSET||||volt||电池8 · 电流零点偏移
BATT8_AMP_PERVLT||||ampere per volt||电池8 · 每伏对应电流
BATT8_ARM_MAH||||milliampere hour||电池8 · 解锁剩余容量要求
BATT8_ARM_VOLT||||volt||电池8 · 解锁电压要求
BATT8_CAPACITY||||milliampere hour||电池8 · 额定容量
BATT8_CRT_MAH||||milliampere hour||电池8 · 严重低容量阈值
BATT8_CRT_VOLT||||volt||电池8 · 严重低电压阈值
BATT8_CURR_MULT|.1|10||||电池8 · 电流倍率
BATT8_CURR_PIN|||||B|电池8 · 电流采样引脚
BATT8_ESC_INDEX|0|10||||电池8 · 电调索引
BATT8_ESC_MASK||||||电池8 · 电调选择掩码
BATT8_FL_FF|0|10||||电池8 · 液位满量程
BATT8_FL_FLTR|-1|1||hertz|B|电池8 · 液位滤波
BATT8_FL_FS|0|10||||电池8 · 液位传感比例
BATT8_FL_FT|0|10||||电池8 · 液位类型
BATT8_FL_OFF|0|10||||电池8 · 液位偏移
BATT8_FL_PIN||||||电池8 · 液位传感引脚
BATT8_FL_VLT_MIN|0.01|10||volt||电池8 · 液位最低电压
BATT8_FL_V_MULT|0.01|10||||电池8 · 液位电压倍率
BATT8_FS_CRT_ACT||||||电池8 · 严重低电动作
BATT8_FS_LOW_ACT||||||电池8 · 低电保护动作
BATT8_FS_VOLTSRC||||||电池8 · 保护电压来源
BATT8_I2C_ADDR|0|127|||B|电池8 · I²C地址
BATT8_I2C_BUS|0|3|||B|电池8 · I²C总线
BATT8_LOW_MAH||||milliampere hour||电池8 · 低剩余容量阈值
BATT8_LOW_TIMER|0|120||seconds||电池8 · 低电持续时间
BATT8_LOW_VOLT||||volt||电池8 · 低电压阈值
BATT8_MAX_AMPS|1|400||ampere||电池8 · 最大电流
BATT8_MAX_VOLT|7|100||||电池8 · 最大电压
BATT8_MONITOR|||||B|电池8 · 监测方式
BATT8_OPTIONS||||||电池8 · 监测选项
BATT8_SERIAL_NUM||||||电池8 · 序列号
BATT8_SHUNT|0.0001|0.01||Ohm||电池8 · 分流电阻
BATT8_SUM_MASK||||||电池8 · 合并监测掩码
BATT8_VLT_OFFSET||||volt||电池8 · 电压零点偏移
BATT8_VOLT_MULT||||||电池8 · 电压分压比
BATT8_VOLT_PIN|||||B|电池8 · 电压采样引脚
BATT9_AMP_OFFSET||||volt||电池9 · 电流零点偏移
BATT9_AMP_PERVLT||||ampere per volt||电池9 · 每伏对应电流
BATT9_ARM_MAH||||milliampere hour||电池9 · 解锁剩余容量要求
BATT9_ARM_VOLT||||volt||电池9 · 解锁电压要求
BATT9_CAPACITY||||milliampere hour||电池9 · 额定容量
BATT9_CRT_MAH||||milliampere hour||电池9 · 严重低容量阈值
BATT9_CRT_VOLT||||volt||电池9 · 严重低电压阈值
BATT9_CURR_MULT|.1|10||||电池9 · 电流倍率
BATT9_CURR_PIN|||||B|电池9 · 电流采样引脚
BATT9_ESC_INDEX|0|10||||电池9 · 电调索引
BATT9_ESC_MASK||||||电池9 · 电调选择掩码
BATT9_FL_FF|0|10||||电池9 · 液位满量程
BATT9_FL_FLTR|-1|1||hertz|B|电池9 · 液位滤波
BATT9_FL_FS|0|10||||电池9 · 液位传感比例
BATT9_FL_FT|0|10||||电池9 · 液位类型
BATT9_FL_OFF|0|10||||电池9 · 液位偏移
BATT9_FL_PIN||||||电池9 · 液位传感引脚
BATT9_FL_VLT_MIN|0.01|10||volt||电池9 · 液位最低电压
BATT9_FL_V_MULT|0.01|10||||电池9 · 液位电压倍率
BATT9_FS_CRT_ACT||||||电池9 · 严重低电动作
BATT9_FS_LOW_ACT||||||电池9 · 低电保护动作
BATT9_FS_VOLTSRC||||||电池9 · 保护电压来源
BATT9_I2C_ADDR|0|127|||B|电池9 · I²C地址
BATT9_I2C_BUS|0|3|||B|电池9 · I²C总线
BATT9_LOW_MAH||||milliampere hour||电池9 · 低剩余容量阈值
BATT9_LOW_TIMER|0|120||seconds||电池9 · 低电持续时间
BATT9_LOW_VOLT||||volt||电池9 · 低电压阈值
BATT9_MAX_AMPS|1|400||ampere||电池9 · 最大电流
BATT9_MAX_VOLT|7|100||||电池9 · 最大电压
BATT9_MONITOR|||||B|电池9 · 监测方式
BATT9_OPTIONS||||||电池9 · 监测选项
BATT9_SERIAL_NUM||||||电池9 · 序列号
BATT9_SHUNT|0.0001|0.01||Ohm||电池9 · 分流电阻
BATT9_SUM_MASK||||||电池9 · 合并监测掩码
BATT9_VLT_OFFSET||||volt||电池9 · 电压零点偏移
BATT9_VOLT_MULT||||||电池9 · 电压分压比
BATT9_VOLT_PIN|||||B|电池9 · 电压采样引脚
BATTA_AMP_OFFSET||||volt||军事部分
BATTA_AMP_PERVLT||||ampere per volt||每伏伏安普斯
BATTA_ARM_MAH||||milliampere hour||所需剩余能力
BATTA_ARM_VOLT||||volt||要求的电压
BATTA_CAPACITY||||milliampere hour||电池容量
BATTA_CRT_MAH||||milliampere hour||电池关键容量
BATTA_CRT_VOLT||||volt||临界电池电压
BATTA_CURR_MULT|.1|10||||汇报的电量监视器当前状态
BATTA_CURR_PIN|||||B|电流感应针
BATTA_ESC_INDEX|0|10||||ESC 遥测索引要写入
BATTA_ESC_MASK||||||ESC面具
BATTA_FL_FF|0|10||||初选
BATTA_FL_FLTR|-1|1||hertz|B|燃料级过滤频率
BATTA_FL_FS|0|10||||第二个任期
BATTA_FL_FT|0|10||||第三任 3 个
BATTA_FL_OFF|0|10||||偏移期
BATTA_FL_PIN||||||燃料级模拟品针编号
BATTA_FL_VLT_MIN|0.01|10||volt||空燃料级电压
BATTA_FL_V_MULT|0.01|10||||燃料级电压乘数
BATTA_FS_CRT_ACT||||||关键电池故障安全操作
BATTA_FS_LOW_ACT||||||低电池故障安全操作
BATTA_FS_VOLTSRC||||||安全电源
BATTA_I2C_ADDR|0|127|||B|电池监视器 I2C 地址
BATTA_I2C_BUS|0|3|||B|电池监视器 I2C 公交车号
BATTA_LOW_MAH||||milliampere hour||电池容量低
BATTA_LOW_TIMER|0|120||seconds||低电压超时
BATTA_LOW_VOLT||||volt||低电池电压
BATTA_MAX_AMPS|1|400||ampere||电池监视器最大电流
BATTA_MAX_VOLT|7|100||||最大电压
BATTA_MONITOR|||||B|电池监控
BATTA_OPTIONS||||||电池监视器选项
BATTA_SERIAL_NUM||||||电池序列号
BATTA_SHUNT|0.0001|0.01||Ohm||电池监视器 分流阻力器
BATTA_SUM_MASK||||||电池合成面具
BATTA_VLT_OFFSET||||volt||电压冲抵
BATTA_VOLT_MULT||||||压压倍器
BATTA_VOLT_PIN|||||B|电池压电感应针
BATTB_AMP_OFFSET||||volt||军事部分
BATTB_AMP_PERVLT||||ampere per volt||每伏伏安普斯
BATTB_ARM_MAH||||milliampere hour||所需剩余能力
BATTB_ARM_VOLT||||volt||要求的电压
BATTB_CAPACITY||||milliampere hour||电池容量
BATTB_CRT_MAH||||milliampere hour||电池关键容量
BATTB_CRT_VOLT||||volt||临界电池电压
BATTB_CURR_MULT|.1|10||||汇报的电量监视器当前状态
BATTB_CURR_PIN|||||B|电流感应针
BATTB_ESC_INDEX|0|10||||ESC 遥测索引要写入
BATTB_ESC_MASK||||||ESC面具
BATTB_FL_FF|0|10||||初选
BATTB_FL_FLTR|-1|1||hertz|B|燃料级过滤频率
BATTB_FL_FS|0|10||||第二个任期
BATTB_FL_FT|0|10||||第三任 3 个
BATTB_FL_OFF|0|10||||偏移期
BATTB_FL_PIN||||||燃料级模拟品针编号
BATTB_FL_VLT_MIN|0.01|10||volt||空燃料级电压
BATTB_FL_V_MULT|0.01|10||||燃料级电压乘数
BATTB_FS_CRT_ACT||||||关键电池故障安全操作
BATTB_FS_LOW_ACT||||||低电池故障安全操作
BATTB_FS_VOLTSRC||||||安全电源
BATTB_I2C_ADDR|0|127|||B|电池监视器 I2C 地址
BATTB_I2C_BUS|0|3|||B|电池监视器 I2C 公交车号
BATTB_LOW_MAH||||milliampere hour||电池容量低
BATTB_LOW_TIMER|0|120||seconds||低电压超时
BATTB_LOW_VOLT||||volt||低电池电压
BATTB_MAX_AMPS|1|400||ampere||电池监视器最大电流
BATTB_MAX_VOLT|7|100||||最大电压
BATTB_MONITOR|||||B|电池监控
BATTB_OPTIONS||||||电池监视器选项
BATTB_SERIAL_NUM||||||电池序列号
BATTB_SHUNT|0.0001|0.01||Ohm||电池监视器 分流阻力器
BATTB_SUM_MASK||||||电池合成面具
BATTB_VLT_OFFSET||||volt||电压冲抵
BATTB_VOLT_MULT||||||压压倍器
BATTB_VOLT_PIN|||||B|电池压电感应针
BATTC_AMP_OFFSET||||volt||军事部分
BATTC_AMP_PERVLT||||ampere per volt||每伏伏安普斯
BATTC_ARM_MAH||||milliampere hour||所需剩余能力
BATTC_ARM_VOLT||||volt||要求的电压
BATTC_CAPACITY||||milliampere hour||电池容量
BATTC_CRT_MAH||||milliampere hour||电池关键容量
BATTC_CRT_VOLT||||volt||临界电池电压
BATTC_CURR_MULT|.1|10||||汇报的电量监视器当前状态
BATTC_CURR_PIN|||||B|电流感应针
BATTC_ESC_INDEX|0|10||||ESC 遥测索引要写入
BATTC_ESC_MASK||||||ESC面具
BATTC_FL_FF|0|10||||初选
BATTC_FL_FLTR|-1|1||hertz|B|燃料级过滤频率
BATTC_FL_FS|0|10||||第二个任期
BATTC_FL_FT|0|10||||第三任 3 个
BATTC_FL_OFF|0|10||||偏移期
BATTC_FL_PIN||||||燃料级模拟品针编号
BATTC_FL_VLT_MIN|0.01|10||volt||空燃料级电压
BATTC_FL_V_MULT|0.01|10||||燃料级电压乘数
BATTC_FS_CRT_ACT||||||关键电池故障安全操作
BATTC_FS_LOW_ACT||||||低电池故障安全操作
BATTC_FS_VOLTSRC||||||安全电源
BATTC_I2C_ADDR|0|127|||B|电池监视器 I2C 地址
BATTC_I2C_BUS|0|3|||B|电池监视器 I2C 公交车号
BATTC_LOW_MAH||||milliampere hour||电池容量低
BATTC_LOW_TIMER|0|120||seconds||低电压超时
BATTC_LOW_VOLT||||volt||低电池电压
BATTC_MAX_AMPS|1|400||ampere||电池监视器最大电流
BATTC_MAX_VOLT|7|100||||最大电压
BATTC_MONITOR|||||B|电池监控
BATTC_OPTIONS||||||电池监视器选项
BATTC_SERIAL_NUM||||||电池序列号
BATTC_SHUNT|0.0001|0.01||Ohm||电池监视器 分流阻力器
BATTC_SUM_MASK||||||电池合成面具
BATTC_VLT_OFFSET||||volt||电压冲抵
BATTC_VOLT_MULT||||||压压倍器
BATTC_VOLT_PIN|||||B|电池压电感应针
BATTD_AMP_OFFSET||||volt||军事部分
BATTD_AMP_PERVLT||||ampere per volt||每伏伏安普斯
BATTD_ARM_MAH||||milliampere hour||所需剩余能力
BATTD_ARM_VOLT||||volt||要求的电压
BATTD_CAPACITY||||milliampere hour||电池容量
BATTD_CRT_MAH||||milliampere hour||电池关键容量
BATTD_CRT_VOLT||||volt||临界电池电压
BATTD_CURR_MULT|.1|10||||汇报的电量监视器当前状态
BATTD_CURR_PIN|||||B|电流感应针
BATTD_ESC_INDEX|0|10||||ESC 遥测索引要写入
BATTD_ESC_MASK||||||ESC面具
BATTD_FL_FF|0|10||||初选
BATTD_FL_FLTR|-1|1||hertz|B|燃料级过滤频率
BATTD_FL_FS|0|10||||第二个任期
BATTD_FL_FT|0|10||||第三任 3 个
BATTD_FL_OFF|0|10||||偏移期
BATTD_FL_PIN||||||燃料级模拟品针编号
BATTD_FL_VLT_MIN|0.01|10||volt||空燃料级电压
BATTD_FL_V_MULT|0.01|10||||燃料级电压乘数
BATTD_FS_CRT_ACT||||||关键电池故障安全操作
BATTD_FS_LOW_ACT||||||低电池故障安全操作
BATTD_FS_VOLTSRC||||||安全电源
BATTD_I2C_ADDR|0|127|||B|电池监视器 I2C 地址
BATTD_I2C_BUS|0|3|||B|电池监视器 I2C 公交车号
BATTD_LOW_MAH||||milliampere hour||电池容量低
BATTD_LOW_TIMER|0|120||seconds||低电压超时
BATTD_LOW_VOLT||||volt||低电池电压
BATTD_MAX_AMPS|1|400||ampere||电池监视器最大电流
BATTD_MAX_VOLT|7|100||||最大电压
BATTD_MONITOR|||||B|电池监控
BATTD_OPTIONS||||||电池监视器选项
BATTD_SERIAL_NUM||||||电池序列号
BATTD_SHUNT|0.0001|0.01||Ohm||电池监视器 分流阻力器
BATTD_SUM_MASK||||||电池合成面具
BATTD_VLT_OFFSET||||volt||电压冲抵
BATTD_VOLT_MULT||||||压压倍器
BATTD_VOLT_PIN|||||B|电池压电感应针
BATTE_AMP_OFFSET||||volt||军事部分
BATTE_AMP_PERVLT||||ampere per volt||每伏伏安普斯
BATTE_ARM_MAH||||milliampere hour||所需剩余能力
BATTE_ARM_VOLT||||volt||要求的电压
BATTE_CAPACITY||||milliampere hour||电池容量
BATTE_CRT_MAH||||milliampere hour||电池关键容量
BATTE_CRT_VOLT||||volt||临界电池电压
BATTE_CURR_MULT|.1|10||||汇报的电量监视器当前状态
BATTE_CURR_PIN|||||B|电流感应针
BATTE_ESC_INDEX|0|10||||ESC 遥测索引要写入
BATTE_ESC_MASK||||||ESC面具
BATTE_FL_FF|0|10||||初选
BATTE_FL_FLTR|-1|1||hertz|B|燃料级过滤频率
BATTE_FL_FS|0|10||||第二个任期
BATTE_FL_FT|0|10||||第三任 3 个
BATTE_FL_OFF|0|10||||偏移期
BATTE_FL_PIN||||||燃料级模拟品针编号
BATTE_FL_VLT_MIN|0.01|10||volt||空燃料级电压
BATTE_FL_V_MULT|0.01|10||||燃料级电压乘数
BATTE_FS_CRT_ACT||||||关键电池故障安全操作
BATTE_FS_LOW_ACT||||||低电池故障安全操作
BATTE_FS_VOLTSRC||||||安全电源
BATTE_I2C_ADDR|0|127|||B|电池监视器 I2C 地址
BATTE_I2C_BUS|0|3|||B|电池监视器 I2C 公交车号
BATTE_LOW_MAH||||milliampere hour||电池容量低
BATTE_LOW_TIMER|0|120||seconds||低电压超时
BATTE_LOW_VOLT||||volt||低电池电压
BATTE_MAX_AMPS|1|400||ampere||电池监视器最大电流
BATTE_MAX_VOLT|7|100||||最大电压
BATTE_MONITOR|||||B|电池监控
BATTE_OPTIONS||||||电池监视器选项
BATTE_SERIAL_NUM||||||电池序列号
BATTE_SHUNT|0.0001|0.01||Ohm||电池监视器 分流阻力器
BATTE_SUM_MASK||||||电池合成面具
BATTE_VLT_OFFSET||||volt||电压冲抵
BATTE_VOLT_MULT||||||压压倍器
BATTE_VOLT_PIN|||||B|电池压电感应针
BATTF_AMP_OFFSET||||volt||军事部分
BATTF_AMP_PERVLT||||ampere per volt||每伏伏安普斯
BATTF_ARM_MAH||||milliampere hour||所需剩余能力
BATTF_ARM_VOLT||||volt||要求的电压
BATTF_CAPACITY||||milliampere hour||电池容量
BATTF_CRT_MAH||||milliampere hour||电池关键容量
BATTF_CRT_VOLT||||volt||临界电池电压
BATTF_CURR_MULT|.1|10||||汇报的电量监视器当前状态
BATTF_CURR_PIN|||||B|电流感应针
BATTF_ESC_INDEX|0|10||||ESC 遥测索引要写入
BATTF_ESC_MASK||||||ESC面具
BATTF_FL_FF|0|10||||初选
BATTF_FL_FLTR|-1|1||hertz|B|燃料级过滤频率
BATTF_FL_FS|0|10||||第二个任期
BATTF_FL_FT|0|10||||第三任 3 个
BATTF_FL_OFF|0|10||||偏移期
BATTF_FL_PIN||||||燃料级模拟品针编号
BATTF_FL_VLT_MIN|0.01|10||volt||空燃料级电压
BATTF_FL_V_MULT|0.01|10||||燃料级电压乘数
BATTF_FS_CRT_ACT||||||关键电池故障安全操作
BATTF_FS_LOW_ACT||||||低电池故障安全操作
BATTF_FS_VOLTSRC||||||安全电源
BATTF_I2C_ADDR|0|127|||B|电池监视器 I2C 地址
BATTF_I2C_BUS|0|3|||B|电池监视器 I2C 公交车号
BATTF_LOW_MAH||||milliampere hour||电池容量低
BATTF_LOW_TIMER|0|120||seconds||低电压超时
BATTF_LOW_VOLT||||volt||低电池电压
BATTF_MAX_AMPS|1|400||ampere||电池监视器最大电流
BATTF_MAX_VOLT|7|100||||最大电压
BATTF_MONITOR|||||B|电池监控
BATTF_OPTIONS||||||电池监视器选项
BATTF_SERIAL_NUM||||||电池序列号
BATTF_SHUNT|0.0001|0.01||Ohm||电池监视器 分流阻力器
BATTF_SUM_MASK||||||电池合成面具
BATTF_VLT_OFFSET||||volt||电压冲抵
BATTF_VOLT_MULT||||||压压倍器
BATTF_VOLT_PIN|||||B|电池压电感应针
BATTG_AMP_OFFSET||||volt||军事部分
BATTG_AMP_PERVLT||||ampere per volt||每伏伏安普斯
BATTG_ARM_MAH||||milliampere hour||所需剩余能力
BATTG_ARM_VOLT||||volt||要求的电压
BATTG_CAPACITY||||milliampere hour||电池容量
BATTG_CRT_MAH||||milliampere hour||电池关键容量
BATTG_CRT_VOLT||||volt||临界电池电压
BATTG_CURR_MULT|.1|10||||汇报的电量监视器当前状态
BATTG_CURR_PIN|||||B|电流感应针
BATTG_ESC_INDEX|0|10||||ESC 遥测索引要写入
BATTG_ESC_MASK||||||ESC面具
BATTG_FL_FF|0|10||||初选
BATTG_FL_FLTR|-1|1||hertz|B|燃料级过滤频率
BATTG_FL_FS|0|10||||第二个任期
BATTG_FL_FT|0|10||||第三任 3 个
BATTG_FL_OFF|0|10||||偏移期
BATTG_FL_PIN||||||燃料级模拟品针编号
BATTG_FL_VLT_MIN|0.01|10||volt||空燃料级电压
BATTG_FL_V_MULT|0.01|10||||燃料级电压乘数
BATTG_FS_CRT_ACT||||||关键电池故障安全操作
BATTG_FS_LOW_ACT||||||低电池故障安全操作
BATTG_FS_VOLTSRC||||||安全电源
BATTG_I2C_ADDR|0|127|||B|电池监视器 I2C 地址
BATTG_I2C_BUS|0|3|||B|电池监视器 I2C 公交车号
BATTG_LOW_MAH||||milliampere hour||电池容量低
BATTG_LOW_TIMER|0|120||seconds||低电压超时
BATTG_LOW_VOLT||||volt||低电池电压
BATTG_MAX_AMPS|1|400||ampere||电池监视器最大电流
BATTG_MAX_VOLT|7|100||||最大电压
BATTG_MONITOR|||||B|电池监控
BATTG_OPTIONS||||||电池监视器选项
BATTG_SERIAL_NUM||||||电池序列号
BATTG_SHUNT|0.0001|0.01||Ohm||电池监视器 分流阻力器
BATTG_SUM_MASK||||||电池合成面具
BATTG_VLT_OFFSET||||volt||电压冲抵
BATTG_VOLT_MULT||||||压压倍器
BATTG_VOLT_PIN|||||B|电池压电感应针
BATT_AMP_OFFSET||||volt||电池 · 电流零点偏移
BATT_AMP_PERVLT||||ampere per volt||电池 · 每伏对应电流
BATT_ARM_MAH||||milliampere hour||电池 · 解锁剩余容量要求
BATT_ARM_VOLT||||volt||电池 · 解锁电压要求
BATT_CAPACITY||||milliampere hour||电池 · 额定容量
BATT_CRT_MAH||||milliampere hour||电池 · 严重低容量阈值
BATT_CRT_VOLT||||volt||电池 · 严重低电压阈值
BATT_CURR_MULT|.1|10||||电池 · 电流倍率
BATT_CURR_PIN|||||B|电池 · 电流采样引脚
BATT_ESC_INDEX|0|10||||电池 · 电调索引
BATT_ESC_MASK||||||电池 · 电调选择掩码
BATT_FL_FF|0|10||||电池 · 液位满量程
BATT_FL_FLTR|-1|1||hertz|B|电池 · 液位滤波
BATT_FL_FS|0|10||||电池 · 液位传感比例
BATT_FL_FT|0|10||||电池 · 液位类型
BATT_FL_OFF|0|10||||电池 · 液位偏移
BATT_FL_PIN||||||电池 · 液位传感引脚
BATT_FL_VLT_MIN|0.01|10||volt||电池 · 液位最低电压
BATT_FL_V_MULT|0.01|10||||电池 · 液位电压倍率
BATT_FS_CRT_ACT||||||电池 · 严重低电动作
BATT_FS_LOW_ACT||||||电池 · 低电保护动作
BATT_FS_VOLTSRC||||||电池 · 保护电压来源
BATT_I2C_ADDR|0|127|||B|电池 · I²C地址
BATT_I2C_BUS|0|3|||B|电池 · I²C总线
BATT_LOW_MAH||||milliampere hour||电池 · 低剩余容量阈值
BATT_LOW_TIMER|0|120||seconds||电池 · 低电持续时间
BATT_LOW_VOLT||||volt||电池 · 低电压阈值
BATT_MAX_AMPS|1|400||ampere||电池 · 最大电流
BATT_MAX_VOLT|7|100||||电池 · 最大电压
BATT_MONITOR|||||B|电池 · 监测方式
BATT_OPTIONS||||||电池 · 监测选项
BATT_SERIAL_NUM||||||电池 · 序列号
BATT_SHUNT|0.0001|0.01||Ohm||电池 · 分流电阻
BATT_SUM_MASK||||||电池 · 合并监测掩码
BATT_VLT_OFFSET||||volt||电池 · 电压零点偏移
BATT_VOLT_MULT||||||电池 · 电压分压比
BATT_VOLT_PIN|||||B|电池 · 电压采样引脚
BCN_ALT|0|10000||meters||灯塔起源地的海拔 超过海平面的米
BCN_LATITUDE|-90|90||degrees||灯塔源的纬度
BCN_LONGITUDE|-180|180||degrees||灯塔源经度
BCN_ORIENT_YAW|-180|+180||degrees||灯塔系统从北向北旋转,以度为单位
BCN_TYPE||||||基于灯塔的定位估计设备类型
BRD_ALT_CONFIG|0|10|||B|板载硬件 · 替代 HW 配置
BRD_BOOT_DELAY|0|10000||milliseconds||板载硬件 · 拖车延迟
BRD_HEAT_I|0|1||||板载硬件 · 上下我赚到了
BRD_HEAT_IMAX|0|100||||板载硬件 · 重水板IMAX
BRD_HEAT_LOWMGN|0|20||degrees Celsius||板载硬件 · 暖气热量低,差值低
BRD_HEAT_P|1|500||||板载硬件 · 比例增益
BRD_HEAT_TARG|-1|80||degrees Celsius||板载硬件 · 暖气温度目标
BRD_IO_DSHOT|||||B|板载硬件 · 将 DSHot FW 装入 IMO 上
BRD_IO_ENABLE|||||B|板载硬件 · 启用 IO 联合处理器
BRD_OPTIONS||||||板载硬件 · 董事会的备选方案
BRD_PWM_VOLT_SEL||||||板载硬件 · 设置PWM 电压
BRD_RADIO_ABLVL|0|31||||板载硬件 · 自动组合级别
BRD_RADIO_ABTIME|0|120||||板载硬件 · 自动自动订货时间
BRD_RADIO_BZOFS|0|40||||板载硬件 · 传送器嗡嗡调整
BRD_RADIO_DEBUG|0|4||||板载硬件 · 调试级别
BRD_RADIO_DISCRC||||||板载硬件 · 无法接收 CRC
BRD_RADIO_FCCTST||||||板载硬件 · 将无线电输入到 FCC 测试模式
BRD_RADIO_PPSCH|0|16||||板载硬件 · 包装速率频道
BRD_RADIO_PROT||||||板载硬件 · 议定书
BRD_RADIO_SIGCH|0|16||||板载硬件 · RSSI信号强度
BRD_RADIO_STKMD||||||板载硬件 · 棍棒输入模式
BRD_RADIO_TELEM||||||板载硬件 · 启用遥测仪
BRD_RADIO_TESTCH||||||板载硬件 · 无线电发射到工厂测试频道
BRD_RADIO_TPPSCH|0|16||||板载硬件 · 遥测PPS频道
BRD_RADIO_TSIGCH|0|16||||板载硬件 · RSSI 发射机遥测数据的价值频道
BRD_RADIO_TXMAX|1|8||||板载硬件 · 传输传输电源
BRD_RADIO_TXPOW|1|8||||板载硬件 · 遥测传输动力
BRD_RADIO_TYPE||||||板载硬件 · 一套直接连接的无线电
BRD_RTC_TYPES||||||板载硬件 · 允许的飞行训练时间来源
BRD_RTC_TZ_MIN|-720|+840||||板载硬件 · 时区因协调世界时而偏移
BRD_SAFETYOPTION||||||板载硬件 · 安全按钮行为选项
BRD_SAFETY_DEFLT|||||B|板载硬件 · 设置安全开关的默认状态
BRD_SAFETY_MASK|||||B|板载硬件 · 忽略安全开关状态的输出
BRD_SBUS_OUT|||||B|板载硬件 · SBUS 产出率
BRD_SD_FENCE|0|64|||B|板载硬件 · 斯达德围栏大小
BRD_SD_MISSION|0|64|||B|板载硬件 · SDCard任务规模
BRD_SD_SLOWDOWN|0|32||||板载硬件 · 微小SD减速
BRD_SER1_RTSCTS|||||B|板载硬件 · 序号1流量控制
BRD_SER2_RTSCTS|||||B|板载硬件 · 序列2 流控控制
BRD_SER3_RTSCTS|||||B|板载硬件 · 3号序列流控
BRD_SER4_RTSCTS|||||B|板载硬件 · 4号序列流控
BRD_SER5_RTSCTS|||||B|板载硬件 · 5号序列流控控制
BRD_SER6_RTSCTS|||||B|板载硬件 · 6号序列流控
BRD_SER7_RTSCTS|||||B|板载硬件 · 7号序列流控控制
BRD_SER8_RTSCTS||||||板载硬件 · 序列8 流控控制
BRD_SERIAL_NUM|-8388608|8388607||||板载硬件 · 用户定义的序列号
BRD_TYPE|||||B|板载硬件 · 董事会类型
BRD_VBUS_MIN|4.0|5.5||volt||板载硬件 · 自动驾驶板电压要求
BRD_VSERVO_MIN|3.3|12.0||volt||板载硬件 · 电压要求
BTN_ENABLE||||||启用按钮报告
BTN_FUNC1||||||按键 Pin 1 RC 频道功能
BTN_FUNC2||||||按键 Pin 2 RC 频道功能
BTN_FUNC3||||||按键 Pin 3 RC 频道功能
BTN_FUNC4||||||按键 Pin 4 RC 频道功能
BTN_OPTIONS1||||||按键 Pin 1 选项
BTN_OPTIONS2||||||按键 Pin 2 选项
BTN_OPTIONS3||||||按键 Pin 3 选项
BTN_OPTIONS4||||||按键 Pin 4 选项
BTN_PIN1||||||第一个按钮 平
BTN_PIN2||||||第二个按钮 平
BTN_PIN3||||||第三按钮 平
BTN_PIN4||||||第四按钮 平
BTN_REPORT_SEND|0|3600||||报告发送时间
CAM1_DURATION|0|5||seconds||相机闭门时间被保持开放
CAM1_FEEDBAK_PIN|||||B|相机反馈针
CAM1_FEEDBAK_POL||||||相机反馈点极度
CAM1_HFOV|0|360||degrees||相机水平视图区域
CAM1_INTRVAL_MIN|0|10||seconds||相机照片之间的最小间隔时间
CAM1_MNT_INST||||||相机莫登实例
CAM1_OPTIONS||||||相机选项
CAM1_RELAY_ON||||||摄像头中继 以价值计算
CAM1_SERVO_OFF|1000|2000||PWM in microseconds||摄影机Servo OF PWM 值
CAM1_SERVO_ON|1000|2000||PWM in microseconds||相机Servo在PWM值上
CAM1_TRIGG_DIST|0|1000||meters||摄像头触发距离
CAM1_TYPE||||||相机开关( 触发器) 类型
CAM1_VFOV|0|180||degrees||相机垂直视图区域
CAM2_DURATION|0|5||seconds||相机闭门时间被保持开放
CAM2_FEEDBAK_PIN|||||B|相机反馈针
CAM2_FEEDBAK_POL||||||相机反馈点极度
CAM2_HFOV|0|360||degrees||相机水平视图区域
CAM2_INTRVAL_MIN|0|10||seconds||相机照片之间的最小间隔时间
CAM2_MNT_INST||||||相机莫登实例
CAM2_OPTIONS||||||相机选项
CAM2_RELAY_ON||||||摄像头中继 以价值计算
CAM2_SERVO_OFF|1000|2000||PWM in microseconds||摄影机Servo OF PWM 值
CAM2_SERVO_ON|1000|2000||PWM in microseconds||相机Servo在PWM值上
CAM2_TRIGG_DIST|0|1000||meters||摄像头触发距离
CAM2_TYPE||||||相机开关( 触发器) 类型
CAM2_VFOV|0|180||degrees||相机垂直视图区域
CAM_AUTO_ONLY||||||仅以 AUTO 模式远程拖累
CAM_MAX_ROLL|0|180||degrees||最大照片横滚角度
CAM_RC_BTN_DELAY||||||允许按键前运行相机按钮延迟
CAM_RC_BT_DELAY||||||允许更新前运行相机启动延迟
CAM_RC_CONTROL||||||运行控制中心选项
CAM_RC_FEATURES||||||运行相机功能可用
CAM_RC_MDE_DELAY||||||允许按下更多按钮前, 运行相机模式会延迟
CAM_RC_TYPE||||||运行 Cam 设备类型
CAN_D1_PC_ECU_ID|0|255||||总线 · ECU 节点识别码
CAN_D1_PC_ECU_RT|1|500||hertz||总线 · ECU 指令输出率
CAN_D1_PC_ESC_BM||||||总线 · ESC频道
CAN_D1_PC_ESC_RT|1|500||hertz||总线 · ESC产出率
CAN_D1_PC_SRV_BM||||||总线 · 瑟沃频道
CAN_D1_PC_SRV_RT|1|500||hertz||总线 · 塞尔沃指挥输出率
CAN_D1_PROTOCOL|||||B|总线 · 启用对虚拟驱动程序使用特定协议
CAN_D1_PROTOCOL2|||||B|总线 · 二级协议,11位可处理
CAN_D1_UC_ESC_BM||||||总线 · 输出通道作为ESC传送到无人机上空
CAN_D1_UC_ESC_OF|0|18||||总线 · ESC 输出渠道
CAN_D1_UC_ESC_RV||||||总线 · 用于在无人机上空可逆 ESC 输出通道的比特目示意图
CAN_D1_UC_NODE|1|125||||总线 · 自己的节点身份
CAN_D1_UC_NTF_RT|1|200||hertz||总线 · 通知国家汇率
CAN_D1_UC_OPTION||||||总线 · 无人机选择
CAN_D1_UC_POOL|1024|16384||||总线 · 池型电能
CAN_D1_UC_RLY_RT|0|200||hertz||总线 · 无人机中继输出率
CAN_D1_UC_S1_BD|||||B|总线 · 无人机连续连续失密率
CAN_D1_UC_S1_IDX|0|100|||B|总线 · 无人机序列1指数
CAN_D1_UC_S1_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D1_UC_S1_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D1_UC_S2_BD|||||B|总线 · 无人机连续连续失密率
CAN_D1_UC_S2_IDX|0|100|||B|总线 · 远程CAN节点上的连锁港口号
CAN_D1_UC_S2_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D1_UC_S2_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D1_UC_S3_BD|||||B|总线 · 远程CAN节点的连续轮替率
CAN_D1_UC_S3_IDX|0|100|||B|总线 · 远程CAN节点上的连锁港口号
CAN_D1_UC_S3_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D1_UC_S3_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D1_UC_SER_EN|||||B|总线 · 无人机序列启动
CAN_D1_UC_SRV_BM||||||总线 · 输出通道作为 servo 发送到 Dronecan 上
CAN_D1_UC_SRV_RT|1|200||hertz||总线 · 塞尔沃输出率
CAN_D2_PC_ECU_ID|0|255||||总线 · ECU 节点识别码
CAN_D2_PC_ECU_RT|1|500||hertz||总线 · ECU 指令输出率
CAN_D2_PC_ESC_BM||||||总线 · ESC频道
CAN_D2_PC_ESC_RT|1|500||hertz||总线 · ESC产出率
CAN_D2_PC_SRV_BM||||||总线 · 瑟沃频道
CAN_D2_PC_SRV_RT|1|500||hertz||总线 · 塞尔沃指挥输出率
CAN_D2_PROTOCOL|||||B|总线 · 启用对虚拟驱动程序使用特定协议
CAN_D2_PROTOCOL2|||||B|总线 · 二级协议,11位可处理
CAN_D2_UC_ESC_BM||||||总线 · 输出通道作为ESC传送到无人机上空
CAN_D2_UC_ESC_OF|0|18||||总线 · ESC 输出渠道
CAN_D2_UC_ESC_RV||||||总线 · 用于在无人机上空可逆 ESC 输出通道的比特目示意图
CAN_D2_UC_NODE|1|125||||总线 · 自己的节点身份
CAN_D2_UC_NTF_RT|1|200||hertz||总线 · 通知国家汇率
CAN_D2_UC_OPTION||||||总线 · 无人机选择
CAN_D2_UC_POOL|1024|16384||||总线 · 池型电能
CAN_D2_UC_RLY_RT|0|200||hertz||总线 · 无人机中继输出率
CAN_D2_UC_S1_BD|||||B|总线 · 无人机连续连续失密率
CAN_D2_UC_S1_IDX|0|100|||B|总线 · 无人机序列1指数
CAN_D2_UC_S1_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D2_UC_S1_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D2_UC_S2_BD|||||B|总线 · 无人机连续连续失密率
CAN_D2_UC_S2_IDX|0|100|||B|总线 · 远程CAN节点上的连锁港口号
CAN_D2_UC_S2_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D2_UC_S2_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D2_UC_S3_BD|||||B|总线 · 远程CAN节点的连续轮替率
CAN_D2_UC_S3_IDX|0|100|||B|总线 · 远程CAN节点上的连锁港口号
CAN_D2_UC_S3_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D2_UC_S3_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D2_UC_SER_EN|||||B|总线 · 无人机序列启动
CAN_D2_UC_SRV_BM||||||总线 · 输出通道作为 servo 发送到 Dronecan 上
CAN_D2_UC_SRV_RT|1|200||hertz||总线 · 塞尔沃输出率
CAN_D3_PC_ECU_ID|0|255||||总线 · ECU 节点识别码
CAN_D3_PC_ECU_RT|1|500||hertz||总线 · ECU 指令输出率
CAN_D3_PC_ESC_BM||||||总线 · ESC频道
CAN_D3_PC_ESC_RT|1|500||hertz||总线 · ESC产出率
CAN_D3_PC_SRV_BM||||||总线 · 瑟沃频道
CAN_D3_PC_SRV_RT|1|500||hertz||总线 · 塞尔沃指挥输出率
CAN_D3_PROTOCOL|||||B|总线 · 启用对虚拟驱动程序使用特定协议
CAN_D3_PROTOCOL2|||||B|总线 · 二级协议,11位可处理
CAN_D3_UC_ESC_BM||||||总线 · 输出通道作为ESC传送到无人机上空
CAN_D3_UC_ESC_OF|0|18||||总线 · ESC 输出渠道
CAN_D3_UC_ESC_RV||||||总线 · 用于在无人机上空可逆 ESC 输出通道的比特目示意图
CAN_D3_UC_NODE|1|125||||总线 · 自己的节点身份
CAN_D3_UC_NTF_RT|1|200||hertz||总线 · 通知国家汇率
CAN_D3_UC_OPTION||||||总线 · 无人机选择
CAN_D3_UC_POOL|1024|16384||||总线 · 池型电能
CAN_D3_UC_RLY_RT|0|200||hertz||总线 · 无人机中继输出率
CAN_D3_UC_S1_BD|||||B|总线 · 无人机连续连续失密率
CAN_D3_UC_S1_IDX|0|100|||B|总线 · 无人机序列1指数
CAN_D3_UC_S1_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D3_UC_S1_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D3_UC_S2_BD|||||B|总线 · 无人机连续连续失密率
CAN_D3_UC_S2_IDX|0|100|||B|总线 · 远程CAN节点上的连锁港口号
CAN_D3_UC_S2_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D3_UC_S2_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D3_UC_S3_BD|||||B|总线 · 远程CAN节点的连续轮替率
CAN_D3_UC_S3_IDX|0|100|||B|总线 · 远程CAN节点上的连锁港口号
CAN_D3_UC_S3_NOD|0|127|||B|总线 · 序列CAN远程节点号码
CAN_D3_UC_S3_PRO|||||B|总线 · 德龙连锁港口的序列协议
CAN_D3_UC_SER_EN|||||B|总线 · 无人机序列启动
CAN_D3_UC_SRV_BM||||||总线 · 输出通道作为 servo 发送到 Dronecan 上
CAN_D3_UC_SRV_RT|1|200||hertz||总线 · 塞尔沃输出率
CAN_LOGLEVEL|0|4||||总线 · 逻辑水平
CAN_P1_BITRATE|10000|1000000||||总线 · 连接的比特速率
CAN_P1_DRIVER|||||B|总线 · 与物理 CAN 接口使用的虚拟驱动数据索引
CAN_P1_FDBITRATE||||||总线 · 连接加拿大家庭发展网络接口的比特率
CAN_P1_OPTIONS||||||总线 · 每一个接口选项
CAN_P2_BITRATE|10000|1000000||||总线 · 连接的比特速率
CAN_P2_DRIVER|||||B|总线 · 与物理 CAN 接口使用的虚拟驱动数据索引
CAN_P2_FDBITRATE||||||总线 · 连接加拿大家庭发展网络接口的比特率
CAN_P2_OPTIONS||||||总线 · 每一个接口选项
CAN_P3_BITRATE|10000|1000000||||总线 · 连接的比特速率
CAN_P3_DRIVER|||||B|总线 · 与物理 CAN 接口使用的虚拟驱动数据索引
CAN_P3_FDBITRATE||||||总线 · 连接加拿大家庭发展网络接口的比特率
CAN_P3_OPTIONS||||||总线 · 每一个接口选项
CAN_SLCAN_CPORT|||||B|总线 · 斯肯路 斯肯路 斯肯路
CAN_SLCAN_SDELAY|0|127||||总线 · 悬赏启动延迟
CAN_SLCAN_SERNUM||||||总线 · 龙连龙连网港口
CAN_SLCAN_TIMOUT|0|127||||总线 · 静电超时
CC_AXIS_MASK||||||海关控制器位图
CC_TYPE|||||B|海关管制类型
CHUTE_ALT_MIN|0|32000||meters||降落伞微粒高度在家庭上空的米
CHUTE_CRT_SINK|0|15||meters per second||临界汇速率(m/s),触发紧急降落伞
CHUTE_DELAY_MS|0|5000||milliseconds||降落伞放行延误
CHUTE_ENABLED||||||降落伞释放启动或禁用
CHUTE_OPTIONS||||||降落伞选项
CHUTE_SERVO_OFF|1000|2000||PWM in microseconds||菲欧福PWM价值
CHUTE_SERVO_ON|1000|2000||PWM in microseconds||降落伞Servo在PWM值上
CHUTE_TYPE||||||降落伞释放装置类型(中继或瑟沃)
CIRCLE_OPTIONS||||||圆形选项
CIRCLE_RADIUS|0|200000||centimeters||圆半径
CIRCLE_RATE|-90|90||degrees per second||圆速率
COMPASS_AUTODEC||||||罗盘 · 自动脱落
COMPASS_AUTO_ROT||||||罗盘 · 自动检查方向
COMPASS_CAL_FIT|4|32||||罗盘 · 同情校准身体健康
COMPASS_CUS_PIT|-180|180||degrees|B|罗盘自定义安装俯仰偏移
COMPASS_CUS_ROLL|-180|180||degrees|B|罗盘 · 自定义方向横滚偏移
COMPASS_CUS_YAW|-180|180||degrees|B|罗盘 · 自定义方向 yaw 偏移
COMPASS_DEC|-3.142|3.142||radians||罗盘 · 粗俗的发光
COMPASS_DEV_ID|||||R|罗盘 · 指南针设备ID
COMPASS_DEV_ID2|||||R|罗盘 · Propass2 设备代号
COMPASS_DEV_ID3|||||R|罗盘 · Compass3 设备代号
COMPASS_DEV_ID4|||||R|罗盘 · Compass4 设备代号
COMPASS_DEV_ID5|||||R|罗盘 · 共包5设备代号
COMPASS_DEV_ID6|||||R|罗盘 · Compass6 设备代号
COMPASS_DEV_ID7|||||R|罗盘 · Compass7 设备代号
COMPASS_DEV_ID8|||||R|罗盘 · Compass8 设备代号
COMPASS_DIA2_X||||||罗盘 · 共和2 软铁对角 X 组件
COMPASS_DIA2_Y||||||罗盘 · 共和2 软铁对角Y组件
COMPASS_DIA2_Z||||||罗盘 · 共和2 软铁对角Z组件
COMPASS_DIA3_X||||||罗盘 · Compass3 软铁对角X组件
COMPASS_DIA3_Y||||||罗盘 · 调制3 软铁对角Y组件
COMPASS_DIA3_Z||||||罗盘 · 共和3 软铁对角Z组件
COMPASS_DIA_X||||||罗盘 · 软铁对角X组件
COMPASS_DIA_Y||||||罗盘 · 软铁对角Y组件
COMPASS_DIA_Z||||||罗盘 · 软铁对角Z组件
COMPASS_DISBLMSK||||||罗盘 · 指南针禁用驱动器型面具
COMPASS_ENABLE|||||B|罗盘 · 启用指南针
COMPASS_EXTERN2||||||罗盘 · 指南针2通过外部电缆连接
COMPASS_EXTERN3||||||罗盘 · 3号总汇通过外部电缆连接
COMPASS_EXTERNAL||||||罗盘 · 指南针通过外部电缆连接
COMPASS_FLTR_RNG|0|100||percent||罗盘 · 接受样本的范围
COMPASS_LEARN||||||罗盘 · 学习罗盘自动偏移
COMPASS_MOT2_X|-1000|1000||milligauss per ampere||罗盘 · 机动干扰补偿为物体框架X轴的罗盘2
COMPASS_MOT2_Y|-1000|1000||milligauss per ampere||罗盘 · 机动干扰补偿为人体框架Y轴的罗盘2
COMPASS_MOT2_Z|-1000|1000||milligauss per ampere||罗盘 · 机动干扰补偿 以罗盘2为单位 身体架设Z轴
COMPASS_MOT3_X|-1000|1000||milligauss per ampere||罗盘 · 机动干扰补偿为3号罗盘,用于人体架X轴
COMPASS_MOT3_Y|-1000|1000||milligauss per ampere||罗盘 · 机动干扰补偿为人体框架Y轴的罗盘3
COMPASS_MOT3_Z|-1000|1000||milligauss per ampere||罗盘 · 机动干扰补偿 接近3 人体设置Z轴
COMPASS_MOTCT||||||罗盘 · 机动干扰补偿类型
COMPASS_MOT_X|-1000|1000||milligauss per ampere||罗盘 · 身体干扰补偿X轴轴
COMPASS_MOT_Y|-1000|1000||milligauss per ampere||罗盘 · 机动干扰身体框架Y轴补偿
COMPASS_MOT_Z|-1000|1000||milligauss per ampere||罗盘 · 垂直分量
COMPASS_ODI2_X||||||罗盘 · 共制 2 软铁离对角 X 组件
COMPASS_ODI2_Y||||||罗盘 · 共聚2 软铁离对角Y组件
COMPASS_ODI2_Z||||||罗盘 · 共聚2 软铁离对角Z组件
COMPASS_ODI3_X||||||罗盘 · 共聚3 软铁离对角 X 组件
COMPASS_ODI3_Y||||||罗盘 · 共聚3 软铁离对角Y组件
COMPASS_ODI3_Z||||||罗盘 · 共和3 软铁离对角 Z 组件
COMPASS_ODI_X||||||罗盘 · 共制软铁离对角 X 组件
COMPASS_ODI_Y||||||罗盘 · 软铁离对角Y组件
COMPASS_ODI_Z||||||罗盘 · 软铁离对角 Z 组件
COMPASS_OFFS_MAX|500|3000||||罗盘 · 上限
COMPASS_OFS2_X|-400|400||milligauss||罗盘 · X轴上的毫微藻2 共通2 偏移
COMPASS_OFS2_Y|-400|400||milligauss||罗盘 · Y轴上的毫微藻2 共通2 偏移
COMPASS_OFS2_Z|-400|400||milligauss||罗盘 · Z轴上的毫微藻2 共振2 折合
COMPASS_OFS3_X|-400|400||milligauss||罗盘 · X轴上的毫微藻3 共通3 偏移
COMPASS_OFS3_Y|-400|400||milligauss||罗盘 · Y轴上的毫微藻3 共通3 偏移
COMPASS_OFS3_Z|-400|400||milligauss||罗盘 · Z轴上的毫微藻3 共通3 折合
COMPASS_OFS_X|-400|400||milligauss||罗盘 · X轴上的毫微藻体的共通量折合
COMPASS_OFS_Y|-400|400||milligauss||罗盘 · Y轴上的毫微藻体的共振偏移
COMPASS_OFS_Z|-400|400||milligauss||罗盘 · Z轴上的毫微藻体的共通物折合物
COMPASS_OPTIONS||||||罗盘 · 指南选项
COMPASS_ORIENT||||||罗盘 · 指南针
COMPASS_ORIENT2||||||罗盘 · 指南2
COMPASS_ORIENT3||||||罗盘 · 3 指南指南
COMPASS_PMOT1_X||||||罗盘 · 指南针每辆机动车1x
COMPASS_PMOT1_Y||||||罗盘 · 指南针每辆摩托1 Y
COMPASS_PMOT1_Z||||||罗盘 · 指南针每辆摩托1Z
COMPASS_PMOT2_X||||||罗盘 · 指南针每辆机动车2x
COMPASS_PMOT2_Y||||||罗盘 · 指南针每辆摩托2Y
COMPASS_PMOT2_Z||||||罗盘 · 指南针每辆摩托2Z
COMPASS_PMOT3_X||||||罗盘 · 指南针每辆摩托3X
COMPASS_PMOT3_Y||||||罗盘 · 指南针每辆摩托3Y
COMPASS_PMOT3_Z||||||罗盘 · 指南针每辆摩托3Z
COMPASS_PMOT4_X||||||罗盘 · 指南针每辆摩托4X
COMPASS_PMOT4_Y||||||罗盘 · 每辆摩托车的指南针Y
COMPASS_PMOT4_Z||||||罗盘 · 指南针每辆摩托4Z
COMPASS_PMOT_EN||||||罗盘 · 启用了每机动车罗盘校正程序
COMPASS_PMOT_EXP|0|2||||罗盘 · 单摩托指数校正
COMPASS_PRIO1_ID|||||B|罗盘 · 居于第一优先级的 指南针设备 ID
COMPASS_PRIO2_ID|||||B|罗盘 · 居于第二顺序优先级的 套件设备 ID
COMPASS_PRIO3_ID|||||B|罗盘 · 居于第三优先级的 指南针设备 ID
COMPASS_SCALE|0|1.3||||罗盘 · 采用1个比额表系数
COMPASS_SCALE2|0|1.3||||罗盘 · 采用2级比系数
COMPASS_SCALE3|0|1.3||||罗盘 · 3 比额表系数
COMPASS_USE||||||罗盘 · 使用罗盘来做乌鸦
COMPASS_USE2||||||罗盘 · 用于 yaw 的 Progass2
COMPASS_USE3||||||罗盘 · 用于 yaw 的 Compass 3
CUST_ROT1_PITCH||||degrees|B|自定义音量
CUST_ROT1_ROLL||||degrees|B|自定义卷
CUST_ROT1_YAW||||degrees|B|习惯的乌鸦
CUST_ROT2_PITCH||||degrees|B|自定义音量
CUST_ROT2_ROLL||||degrees|B|自定义卷
CUST_ROT2_YAW||||degrees|B|习惯的乌鸦
CUST_ROT_ENABLE|||||B|启用自定义旋转
DDS_DOMAIN_ID|0|232|||B|设备编号
DDS_ENABLE|||||B|DDS 启动
DDS_IP0|0|255|||B|IPv4 地址1 位元组
DDS_IP1|0|255|||B|IPv4 地址二位元节
DDS_IP2|0|255|||B|IPv4 地址3 位元节
DDS_IP3|0|255|||B|IPv4 地址 4 位元组
DDS_MAX_RETRY|0|100|||B|DDS最大尝试
DDS_TIMEOUT_MS|1|10000||milliseconds|B|DDS 缓冲超时
DDS_UDP_PORT|1|65535|||B|DDS UDP港口
DEV_OPTIONS||||||发展备选办法
DID_BARO_ACC||||meters||垂直穿透气压计
DID_CANDRIVER||||||无人机驾驶号码
DID_ENABLE||||||启用 ODID 子系统
DID_MAVPORT||||||MAVLink 连锁港口
DID_OPTIONS||||||OpenDroneID 选项
DISARM_DELAY|0|127||seconds||解除拖延
EAHRS_LOG_RATE||||hertz||AHRS的伐木率
EAHRS_OPTIONS||||||外部AHRS选项
EAHRS_RATE||||hertz||AHRS数据率
EAHRS_SENSORS||||||外部AHRS传感器
EAHRS_TYPE||||||ATHRS类型
EFI_COEF1|0|1||||EFI 校准系数1
EFI_COEF2|0|10||||EFI 校准系数2
EFI_FUEL_DENS|0|10000||kilograms per cubic meter||ECU 燃料密度
EFI_THRLIN_COEF1|-1|1|||B|喉线性 - 最先定
EFI_THRLIN_COEF2|-1|1|||B|喉线性 - 第二顺序
EFI_THRLIN_COEF3|-1|1|||B|喉线性 - 第三顺序
EFI_THRLIN_EN||||||允许加速线性化
EFI_THRLIN_OFS|0|100|||B|电压线性偏移
EFI_TYPE|||||B|欧资机构通讯类型
EK2_ABIAS_P_NSE|0.00001|0.005||meters per cubic second||状态估计2 · 加速度计偏差稳定性(m/s/%3)
EK2_ACC_P_NSE|0.01|1.0||meters per square second||状态估计2 · 加速度计噪音(m/s+2)
EK2_ALT_M_NSE|0.1|10.0||meters||状态估计2 · 高度测量噪音
EK2_ALT_SOURCE|||||B|状态估计2 · 初级高度感应源
EK2_BCN_DELAY|0|127||milliseconds|B|状态估计2 · 距离信标测量延迟(毫秒)
EK2_BCN_I_GTE|100|1000||||状态估计2 · 测距信标测量门大小
EK2_BCN_M_NSE|0.1|10.0||meters||状态估计2 · 测距信标测量噪音
EK2_CHECK_SCALE|50|200||percent||状态估计2 · GPS 精确度检查比例尺(%)
EK2_EAS_I_GATE|100|1000||||状态估计2 · 速度测量门的大小
EK2_EAS_M_NSE|0.5|5.0||meters per second||状态估计2 · 等效空气速度测量噪音(m/s)
EK2_ENABLE|||||B|状态估计2 · 启用 EKF2
EK2_FLOW_DELAY|0|127||milliseconds|B|状态估计2 · 光学流测量延迟(毫塞克)
EK2_FLOW_I_GATE|100|1000||||状态估计2 · 光流测量门的大小
EK2_FLOW_M_NSE|0.05|1.0||radians per second||状态估计2 · 光学流动测量噪音(弧度/秒)
EK2_FLOW_USE|||||B|状态估计2 · 光学流使用位图
EK2_GBIAS_P_NSE|0.00001|0.001||radians per square second||状态估计2 · 高温旋律偏差稳定性(拉特/秒/秒)
EK2_GLITCH_RAD|10|100||meters||状态估计2 · GPS 亮点半径门尺寸(米)
EK2_GPS_CHECK||||||状态估计2 · 全球定位系统飞行前检查
EK2_GPS_TYPE||||||状态估计2 · GPS 模式控制
EK2_GSCL_P_NSE|0.000001|0.001||hertz||状态估计2 · 率率-陀螺仪比值系数稳定性(1/s)
EK2_GSF_RST_MAX|1|10|||B|状态估计2 · 允许的 EKF-GSF yaw 估计最大重置次数
EK2_GSF_RUN_MASK|||||B|状态估计2 · EKF-GSF 亚乌估计员运行的Bitmask
EK2_GSF_USE_MASK|||||B|状态估计2 · 使用 EKF-GSF 亚乌估计仪的位图
EK2_GYRO_P_NSE|0.0001|0.1||radians per second||状态估计2 · 高温陀螺旋噪音(弧度/秒)
EK2_HGT_DELAY|0|250||milliseconds|B|状态估计2 · 高度测量延迟(毫秒)
EK2_HGT_I_GATE|100|1000||||状态估计2 · 高度测量门尺寸
EK2_HRT_FILT|0.1|30.0||hertz||状态估计2 · 高速率滤波器交叉频率
EK2_IMU_MASK|||||B|状态估计2 · 活性IMU的位图
EK2_MAGB_P_NSE|0.00001|0.01||gauss per second||状态估计2 · 体磁场处理噪音(藻类/s)
EK2_MAGE_P_NSE|0.00001|0.01||gauss per second||状态估计2 · 地球磁场过程噪音(藻类/s)
EK2_MAG_CAL||||||状态估计2 · 磁力计默认聚变模式
EK2_MAG_EF_LIM|0|500||milligauss||状态估计2 · 地球字段错误限制
EK2_MAG_I_GATE|100|1000||||状态估计2 · 磁力计测量门尺寸
EK2_MAG_MASK|||||B|状态估计2 · 活性 EKF 核心的位图, 将总是使用标题聚变
EK2_MAG_M_NSE|0.01|0.5||gauss||状态估计2 · 磁力计测量噪音
EK2_MAX_FLOW|1.0|4.0||radians per second||状态估计2 · 最大有效光学流动率
EK2_NOAID_M_NSE|0.5|50.0||meters||状态估计2 · 非全球定位系统操作位置不确定性
EK2_OGN_HGT_MASK|||||B|状态估计2 · EKF 参考高度校正的位图控制
EK2_OPTIONS||||||状态估计2 · 选择的EKF行为
EK2_POSNE_M_NSE|0.1|10.0||meters||状态估计2 · GPS 水平位置测量噪音
EK2_POS_I_GATE|100|1000||||状态估计2 · GPS 位置测量入口大小
EK2_RNG_I_GATE|100|1000||||状态估计2 · 测距器测量门大小
EK2_RNG_M_NSE|0.1|10.0||meters||状态估计2 · 测距器测量噪音
EK2_RNG_USE_HGT|-1|70||percent||状态估计2 · 测距切换高度百分比
EK2_RNG_USE_SPD|2.0|6.0||meters per second||状态估计2 · 测距发现最大地面速度
EK2_TAU_OUTPUT|10|50||centiseconds||状态估计2 · 输出互补过滤时间常数( centi-sec)
EK2_TERR_GRAD|0|0.2||||状态估计2 · 地形梯度最大
EK2_VELD_M_NSE|0.05|5.0||meters per second||状态估计2 · 全球定位系统垂直速度测量噪音(m/s)
EK2_VELNE_M_NSE|0.05|5.0||meters per second||状态估计2 · GPS 水平速度测量噪音(m/s)
EK2_VEL_I_GATE|100|1000||||状态估计2 · GPS 速度创新门的大小
EK2_WIND_PSCALE|0.0|1.0||||状态估计2 · 升到风力处理噪音放大器的高度
EK2_WIND_P_NSE|0.01|1.0||meters per square second||状态估计2 · 风速处理噪音(m/s=2)
EK2_YAW_I_GATE|100|1000||||状态估计2 · 测量门大小的亚乌测量门
EK2_YAW_M_NSE|0.05|1.0||radians||状态估计2 · 亚乌测量噪音(弧度)
EK3_ABIAS_P_NSE|0.00001|0.02||meters per cubic second||状态估计3 · 加速度计偏差稳定性(m/s/%3)
EK3_ACC_BIAS_LIM|0.5|2.5||meters per square second||状态估计3 · 加速度计偏差限值
EK3_ACC_P_NSE|0.01|1.0||meters per square second||状态估计3 · 加速度计噪音(m/s+2)
EK3_AFFINITY|||||B|状态估计3 · EKF3 感应器亲近选择
EK3_ALT_M_NSE|0.1|100.0||meters||状态估计3 · 高度测量噪音
EK3_BCN_DELAY|0|250||milliseconds|B|状态估计3 · 距离信标测量延迟(毫秒)
EK3_BCN_I_GTE|100|1000||||状态估计3 · 测距信标测量门大小
EK3_BCN_M_NSE|0.1|10.0||meters||状态估计3 · 测距信标测量噪音
EK3_BETA_MASK|||||B|状态估计3 · Bitmask 控制侧侧唇角度聚变
EK3_CHECK_SCALE|50|200||percent||状态估计3 · GPS 精确度检查比例尺(%)
EK3_DRAG_BCOEF_X|0.0|1000.0||kilograms per square meter||状态估计3 · X轴拖动的弹道系数
EK3_DRAG_BCOEF_Y|50.0|1000.0||kilograms per square meter||状态估计3 · Y轴拖动的弹道系数
EK3_DRAG_MCOEF|0.0|1.0||per second||状态估计3 · 螺旋桨拖动的动力系数
EK3_DRAG_M_NSE|0.1|2.0||meters per square second||状态估计3 · 阻力加速度观测噪音
EK3_EAS_I_GATE|100|1000||||状态估计3 · 速度测量门的大小
EK3_EAS_M_NSE|0.5|5.0||meters per second||状态估计3 · 等效空气速度测量噪音(m/s)
EK3_ENABLE|||||B|状态估计3 · 启用 EKF3
EK3_ERR_THRESH|0.05|1||||状态估计3 · EKF3 道相对错误 敏感度临界值
EK3_FLOW_DELAY|0|250||milliseconds|B|状态估计3 · 光学流测量延迟(毫塞克)
EK3_FLOW_I_GATE|100|1000||||状态估计3 · 光流测量门的大小
EK3_FLOW_M_NSE|0.05|1.0||radians per second||状态估计3 · 光学流动测量噪音(弧度/秒)
EK3_FLOW_USE|||||B|状态估计3 · 光学流使用位图
EK3_GBIAS_P_NSE|0.00001|0.001||radians per square second||状态估计3 · 高温旋律偏差稳定性(拉特/秒/秒)
EK3_GLITCH_RAD|10|100||meters||状态估计3 · GPS 亮点半径门尺寸(米)
EK3_GND_EFF_DZ|0.0|10.0||||状态估计3 · Baro 高度地面效应死亡区
EK3_GPS_CHECK||||||状态估计3 · 全球定位系统飞行前检查
EK3_GPS_VACC_MAX|0.0|10.0||meters||状态估计3 · 全球定位系统垂直精确临界值
EK3_GSF_RST_MAX|1|10|||B|状态估计3 · 允许的 EKF-GSF yaw 估计最大重置次数
EK3_GSF_RUN_MASK|||||B|状态估计3 · EKF-GSF 亚乌估计员运行的Bitmask
EK3_GSF_USE_MASK|||||B|状态估计3 · 使用 EKF-GSF 亚乌估计仪的位图
EK3_GYRO_P_NSE|0.0001|0.1||radians per second||状态估计3 · 高温陀螺旋噪音(弧度/秒)
EK3_HGT_DELAY|0|250||milliseconds|B|状态估计3 · 高度测量延迟(毫秒)
EK3_HGT_I_GATE|100|1000||||状态估计3 · 高度测量门尺寸
EK3_HRT_FILT|0.1|30.0||hertz||状态估计3 · 高速率滤波器交叉频率
EK3_IMU_MASK|||||B|状态估计3 · 活性IMU的位图
EK3_LOG_LEVEL|0|3||||状态估计3 · 测算级别
EK3_MAGB_P_NSE|0.00001|0.01||gauss per second||状态估计3 · 体磁场处理噪音(藻类/s)
EK3_MAGE_P_NSE|0.00001|0.01||gauss per second||状态估计3 · 地球磁场过程噪音(藻类/s)
EK3_MAG_CAL|||||B|状态估计3 · 磁力计默认聚变模式
EK3_MAG_EF_LIM|0|500||milligauss||状态估计3 · 地球字段错误限制
EK3_MAG_I_GATE|100|1000||||状态估计3 · 磁力计测量门尺寸
EK3_MAG_MASK|||||B|状态估计3 · 活性 EKF 核心的位图, 将总是使用标题聚变
EK3_MAG_M_NSE|0.01|0.5||gauss||状态估计3 · 磁力计测量噪音
EK3_MAX_FLOW|1.0|4.0||radians per second||状态估计3 · 最大有效光学流动率
EK3_NOAID_M_NSE|0.5|50.0||meters||状态估计3 · 非全球定位系统操作位置不确定性
EK3_OGNM_TEST_SF|1.0|10.0||||状态估计3 · 地面上不移动测试比例系数
EK3_OGN_HGT_MASK|||||B|状态估计3 · EKF 参考高度校正的位图控制
EK3_OPTIONS||||||状态估计3 · 选择的EKF行为
EK3_POSNE_M_NSE|0.1|10.0||meters||状态估计3 · GPS 水平位置测量噪音
EK3_POS_I_GATE|100|1000||||状态估计3 · GPS 位置测量入口大小
EK3_PRIMARY|0|2||||状态估计3 · 初级核心数字
EK3_RNG_I_GATE|100|1000||||状态估计3 · 测距器测量门大小
EK3_RNG_M_NSE|0.1|10.0||meters||状态估计3 · 测距器测量噪音
EK3_RNG_USE_HGT|-1|70||percent||状态估计3 · 测距切换高度百分比
EK3_RNG_USE_SPD|2.0|6.0||meters per second||状态估计3 · 测距发现最大地面速度
EK3_SRC1_POSXY||||||状态估计3 · 水平源的位置( 原始源代码)
EK3_SRC1_POSZ||||||状态估计3 · 垂直源码位置
EK3_SRC1_VELXY||||||状态估计3 · 快速水平源
EK3_SRC1_VELZ||||||状态估计3 · 快速垂直源
EK3_SRC1_YAW||||||状态估计3 · 亚乌资料来源
EK3_SRC2_POSXY||||||状态估计3 · 水平源位置( 第二位)
EK3_SRC2_POSZ||||||状态估计3 · 垂直源位置( 第二代)
EK3_SRC2_VELXY||||||状态估计3 · 速度水平源(第二代)
EK3_SRC2_VELZ||||||状态估计3 · 电速垂直源(第二代)
EK3_SRC2_YAW||||||状态估计3 · 亚乌资料来源(中学)
EK3_SRC3_POSXY||||||状态估计3 · 水平源的位置( 水平源) (签名)
EK3_SRC3_POSZ||||||状态估计3 · 垂直源的位置( 签名)
EK3_SRC3_VELXY||||||状态估计3 · 速度水平源( 水平)
EK3_SRC3_VELZ||||||状态估计3 · 电速垂直源( 目录)
EK3_SRC3_YAW||||||状态估计3 · 亚乌资料来源(律师)
EK3_SRC_OPTIONS||||||状态估计3 · EKF 源选择
EK3_TAU_OUTPUT|10|50||centiseconds||状态估计3 · 输出互补过滤时间常数( centi-sec)
EK3_TERR_GRAD|0|0.2||||状态估计3 · 地形梯度最大
EK3_VELD_M_NSE|0.05|5.0||meters per second||状态估计3 · 全球定位系统垂直速度测量噪音(m/s)
EK3_VELNE_M_NSE|0.05|5.0||meters per second||状态估计3 · GPS 水平速度测量噪音(m/s)
EK3_VEL_I_GATE|100|1000||||状态估计3 · GPS 速度创新门的大小
EK3_VIS_VERR_MAX|0.5|5.0||meters per second||状态估计3 · 视距最大速度误差
EK3_VIS_VERR_MIN|0.05|0.5||meters per second||状态估计3 · 视距最低速度错误
EK3_WENC_VERR|0.01|1.0||meters per second||状态估计3 · 轮式轨道速度错误
EK3_WIND_PSCALE|0.0|2.0||||状态估计3 · 升到风力处理噪音放大器的高度
EK3_WIND_P_NSE|0.01|2.0||meters per square second||状态估计3 · 风速处理噪音(m/s=2)
EK3_YAW_I_GATE|100|1000||||状态估计3 · 测量门大小的亚乌测量门
EK3_YAW_M_NSE|0.05|1.0||radians||状态估计3 · 亚乌测量噪音(弧度)
ESC_CALIBRATION||||||ESC校准
ESC_TLM_MAV_OFS|0|31||||ESC 遥测马夫林
FENCE_ACTION||||||围栏行动
FENCE_ALT_MAX|10|1000||meters||最大高度的围栏
FENCE_ALT_MIN|-100|100||meters||最起码的高度
FENCE_AUTOENABLE|0|3||||自动连接栅栏
FENCE_ENABLE||||||栅栏使能/残废
FENCE_MARGIN|1|10||meters||栅栏边缘
FENCE_OPTIONS||||||栅栏选项
FENCE_RADIUS|30|10000||meters||圆形光环半径
FENCE_TOTAL|1|20||||栅栏多边形点总计
FENCE_TYPE||||||栅栏类型
FFT_ATT_REF|0|100||||FFT 带宽计算法的减速
FFT_BW_HOVER|0|200||||FFT在盘旋时学习带宽
FFT_ENABLE|||||B|启用
FFT_FREQ_HOVER|0|250||||FFT学会了悬浮频率
FFT_HMNC_FIT|0|100|||B|调音功能调频阀
FFT_HMNC_PEAK||||||风力风力飞行最高目标
FFT_MAXHZ|20|495||hertz||最大频率
FFT_MINHZ|20|400||hertz||最低频率
FFT_NUM_FRAMES|0|8|||B|频谱分析帧数
FFT_OPTIONS|||||B|财务、财务、财务和行政选项
FFT_SAMPLE_MODE|0|4|||B|样本模式
FFT_SNR_REF|0.0|100.0||||FFT SNR参考阈值
FFT_THR_REF|0.01|0.9||||频谱参考油门
FFT_WINDOW_OLAP|0|0.9|||B|频谱分析窗重叠率
FFT_WINDOW_SIZE|32|1024|||B|FFT 窗口大小
FHLD_BRAKE_RATE|1|30||degrees per second||流动车手率
FHLD_FILT_HZ|1|100||hertz||流动的过滤频率
FHLD_FLOW_MAX|0.1|2.5||||流动流动率最大
FHLD_QUAL_MIN|0|255||||流动流动质量最低
FHLD_XY_FILT_HZ|0|100||hertz||用于控制输入的流程控件滤波器
FHLD_XY_I|0.02|1.00||||花我赚
FHLD_XY_IMAX|0|4500||centidegrees||流动挂载集成商 Max
FHLD_XY_P|0.1|6.0||||花生酱增益
FILT1_NOTCH_ATT|5|50||decibel||过滤过滤衰减
FILT1_NOTCH_FREQ|10|495||hertz||中枢频率
FILT1_NOTCH_Q|1|10||||Notch 过滤质量因数
FILT1_TYPE|||||B|滤波器类型
FILT2_NOTCH_ATT|5|50||decibel||过滤过滤衰减
FILT2_NOTCH_FREQ|10|495||hertz||中枢频率
FILT2_NOTCH_Q|1|10||||Notch 过滤质量因数
FILT2_TYPE|||||B|滤波器类型
FILT3_NOTCH_ATT|5|50||decibel||过滤过滤衰减
FILT3_NOTCH_FREQ|10|495||hertz||中枢频率
FILT3_NOTCH_Q|1|10||||Notch 过滤质量因数
FILT3_TYPE|||||B|滤波器类型
FILT4_NOTCH_ATT|5|50||decibel||过滤过滤衰减
FILT4_NOTCH_FREQ|10|495||hertz||中枢频率
FILT4_NOTCH_Q|1|10||||Notch 过滤质量因数
FILT4_TYPE|||||B|滤波器类型
FILT5_NOTCH_ATT|5|50||decibel||过滤过滤衰减
FILT5_NOTCH_FREQ|10|495||hertz||中枢频率
FILT5_NOTCH_Q|1|10||||Notch 过滤质量因数
FILT5_TYPE|||||B|滤波器类型
FILT6_NOTCH_ATT|5|50||decibel||过滤过滤衰减
FILT6_NOTCH_FREQ|10|495||hertz||中枢频率
FILT6_NOTCH_Q|1|10||||Notch 过滤质量因数
FILT6_TYPE|||||B|滤波器类型
FILT7_NOTCH_ATT|5|50||decibel||过滤过滤衰减
FILT7_NOTCH_FREQ|10|495||hertz||中枢频率
FILT7_NOTCH_Q|1|10||||Notch 过滤质量因数
FILT7_TYPE|||||B|滤波器类型
FILT8_NOTCH_ATT|5|50||decibel||过滤过滤衰减
FILT8_NOTCH_FREQ|10|495||hertz||中枢频率
FILT8_NOTCH_Q|1|10||||Notch 过滤质量因数
FILT8_TYPE|||||B|滤波器类型
FLIGHT_OPTIONS||||||飞行模式选项
FLOW_ADDR|0|127||||巴士上住址 车厢里有地址
FLOW_FXSCALER|-800|+800||||X轴光流比例系数校正
FLOW_FYSCALER|-800|+800||||Y轴光学流标比值系数校正
FLOW_HGT_OVR|0|2||meters||地面传感器的高度超重
FLOW_ORIENT_YAW|-17999|+18000||centidegrees||偏航角
FLOW_POS_X|-5|5||meters||3个P-4
FLOW_POS_Y|-5|5||meters||员额数
FLOW_POS_Z|-5|5||meters||垂直分量
FLOW_TYPE|||||B|光流感应器类型
FLTMODE1||||||飞行模式1
FLTMODE2||||||飞行模式2
FLTMODE3||||||飞行模式3
FLTMODE4||||||飞行模式4
FLTMODE5||||||飞行模式5
FLTMODE6||||||飞行模式6
FLTMODE_CH||||||飞行模式频道
FLTMODE_GCSBLOCK||||||GCS飞行模式阻塞
FOLL_ALT_TYPE||||||顺着高度类型
FOLL_DIST_MAX|1|1000||meters||距离最大 距离最大
FOLL_ENABLE||||||后继启用/禁用
FOLL_OFS_TYPE||||||顺序类型
FOLL_OFS_X|-100|100||meters||北面/前方米位的偏移
FOLL_OFS_Y|-100|100||meters||顺着东/右米的偏移
FOLL_OFS_Z|-100|100||meters||顺着下方米的偏移
FOLL_OPTIONS||||||之后的选项
FOLL_POS_P|0.01|1.00||||跟踪位置错误 P 获取
FOLL_SYSID|0|255||||追踪目标的马夫林系统ID
FOLL_YAW_BEHAVE||||||跟着雅乌行为走
FORMAT_VERSION|||||R|参数存储格式版本
FRAME_CLASS|||||B|机架类别
FRAME_TYPE|||||B|机架布局
FRSKY_DNLINK1_ID||||||首个下行链传感器代号
FRSKY_DNLINK2_ID||||||第二下链传感器代号
FRSKY_DNLINK_ID||||||默认下行链传感器代号
FRSKY_OPTIONS||||||联邦遥感遥感技术选择
FRSKY_UPLINK_ID||||||上链传感器ID
FS_CRASH_CHECK||||||崩溃检查启用
FS_DR_ENABLE||||||死亡雷肯不安全行动
FS_DR_TIMEOUT|0|120||||死雷肯失保超时
FS_EKF_ACTION||||||EKF 救世安全行动
FS_EKF_FILT|0|10||hertz||EKF 安全故障滤波器关闭
FS_EKF_THRESH||||||EKF 安全差值阈值不合格
FS_GCS_ENABLE||||||地面站失保保险系统
FS_GCS_TIMEOUT|2|120||seconds||GCS 失灵安全超时
FS_OPTIONS||||||安全性选项位图
FS_THR_ENABLE||||||油门失控保护
FS_THR_VALUE|910|1100||PWM in microseconds||喉咙不保值
FS_VIBE_ENABLE||||||振动无安全启用
GCS_PID_MASK||||||GCS PID调频面具
GEN_OPTIONS||||||发电机选项
GEN_TYPE|||||B|发电机类型
GND_EFFECT_COMP||||||地面效应补偿 启用/残疾
GPS1_CAN_NODEID|||||R|定位1 · 检测到全球定位系统的CAN节点识别码
GPS1_CAN_OVRIDE||||||定位1 · 无人机全球定位系统识别码
GPS1_COM_PORT|0|10|||B|定位1 · 全球定位系统有形COM端口
GPS1_DELAY_MS|0|250||milliseconds|B|定位1 · 全球定位系统延迟时间( 毫秒)
GPS1_GNSS_MODE||||||定位1 · 全球导航卫星系统的配置
GPS1_MB_OFS_X|-5|5||meters||定位1 · 基地天线X号阵地
GPS1_MB_OFS_Y|-5|5||meters||定位1 · 基地天线Y职位
GPS1_MB_OFS_Z|-5|5||meters||定位1 · 基地天线Z级职位
GPS1_MB_TYPE|||||B|定位1 · 移动基数类型
GPS1_POS_X|-5|5||meters||定位1 · 横向分量
GPS1_POS_Y|-5|5||meters||定位1 · 纵向分量
GPS1_POS_Z|-5|5||meters||定位1 · 东尼·阿利奥·卡利(签名)
GPS1_RATE_MS|50|200||milliseconds||定位1 · 以毫秒的速度更新GPS更新速度
GPS1_TYPE|||||B|定位1 · 全球定位系统类型
GPS2_CAN_NODEID|||||R|定位2 · 检测到全球定位系统的CAN节点识别码
GPS2_CAN_OVRIDE||||||定位2 · 无人机全球定位系统识别码
GPS2_COM_PORT|0|10|||B|定位2 · 全球定位系统有形COM端口
GPS2_DELAY_MS|0|250||milliseconds|B|定位2 · 全球定位系统延迟时间( 毫秒)
GPS2_GNSS_MODE||||||定位2 · 全球导航卫星系统的配置
GPS2_MB_OFS_X|-5|5||meters||定位2 · 基地天线X号阵地
GPS2_MB_OFS_Y|-5|5||meters||定位2 · 基地天线Y职位
GPS2_MB_OFS_Z|-5|5||meters||定位2 · 基地天线Z级职位
GPS2_MB_TYPE|||||B|定位2 · 移动基数类型
GPS2_POS_X|-5|5||meters||定位2 · 横向分量
GPS2_POS_Y|-5|5||meters||定位2 · 纵向分量
GPS2_POS_Z|-5|5||meters||定位2 · 东尼·阿利奥·卡利(签名)
GPS2_RATE_MS|50|200||milliseconds||定位2 · 以毫秒的速度更新GPS更新速度
GPS2_TYPE|||||B|定位2 · 全球定位系统类型
GPS_AUTO_CONFIG||||||定位 · 自动全球定位系统配置
GPS_AUTO_SWITCH||||||定位 · 自动重置设置
GPS_BLEND_MASK||||||定位 · 多全球定位系统混合遮罩
GPS_DRV_OPTIONS||||||定位 · 驱动程序选项
GPS_HDOP_GOOD|100|900||||定位 · 全球定位系统Hdop Good
GPS_INJECT_TO||||||定位 · GPS_INJECT_DAT MAVLink 包的目的地
GPS_MB1_OFS_X|-5|5||meters||定位 · 基地天线X号阵地
GPS_MB1_OFS_Y|-5|5||meters||定位 · 基地天线Y职位
GPS_MB1_OFS_Z|-5|5||meters||定位 · 基地天线Z级职位
GPS_MB1_TYPE|||||B|定位 · 移动基数类型
GPS_MB2_OFS_X|-5|5||meters||定位 · 基地天线X号阵地
GPS_MB2_OFS_Y|-5|5||meters||定位 · 基地天线Y职位
GPS_MB2_OFS_Z|-5|5||meters||定位 · 基地天线Z级职位
GPS_MB2_TYPE|||||B|定位 · 移动基数类型
GPS_MIN_ELEV|-100|90||degrees||定位 · 最低升降率 最低升降率 最低升降率
GPS_NAVFILTER||||||定位 · 导航滤波器设置
GPS_PRIMARY||||||定位 · 初级全球定位系统
GPS_RAW_DATA|||||B|定位 · 原始数据记录
GPS_SAVE_CFG||||||定位 · 保存 GPS 配置
GPS_SBAS_MODE||||||定位 · 机能控制模式
GPS_SBP_LOGMASK||||||定位 · 《二进制协议》快速记录遮罩
GRIP_AUTOCLOSE|0.25|255||seconds||Gripper自动时段
GRIP_CAN_ID|0|255||||紧急紧急救援 无人机
GRIP_ENABLE||||||Gripper 启用/ 残疾
GRIP_GRAB|1000|2000||PWM in microseconds||格里普·拉克·帕姆
GRIP_NEUTRAL|1000|2000||PWM in microseconds||中立的PWM
GRIP_REGRAB|0|255||seconds||EMP Gripper Regrab间隔
GRIP_RELEASE|1000|2000||PWM in microseconds||格里普尔释放PWM
GRIP_TYPE||||||格里普型号
GUID_OPTIONS||||||向导模式选项
GUID_TIMEOUT|0.1|5||seconds||制导模式超时
H_COL2YAW|-2|2||||集体Yaw混合
H_COL2_MAX|1000|2000||PWM in microseconds||洗二号,最大集体鸡舍
H_COL2_MIN|1000|2000||PWM in microseconds||洗二号,最低集体皮条客
H_COL_ANG_MAX|5|20||degrees||集体刀锋弹尾弹最大
H_COL_ANG_MIN|-20|0||degrees||集体刀锋弹手安格乐最低限
H_COL_HOVER|0.3|0.8||||集体宿醉价值
H_COL_LAND_MIN|-5|0||degrees||集体刀片皮奇最低落地时间
H_COL_MAX|1000|2000||PWM in microseconds||最大集体皮条客
H_COL_MIN|1000|2000||PWM in microseconds||最低集体皮条客
H_COL_ZERO_THRST|-5|0||degrees||零点推进点集体刀片切
H_CYC_MAX|0|4500||||最大cyclic 切片角
H_DCP_SCALER|0|1||||差异组合组合切片缩图
H_DCP_TRIM|-0.2|0.2||||不同的集体拼接牵引
H_DCP_YAW|-10|10||||不同的集合- 粉碎亚乌混音
H_DDFP_BAT_IDX||||||DDFP 尾轮电池补偿指数
H_DDFP_BAT_V_MAX|6|53||volt||电池电压补偿最高电压
H_DDFP_BAT_V_MIN|6|42||volt||电池电压补偿最低电压
H_DDFP_SPIN_MAX||||||DDFP 尾轮机动车最大旋转
H_DDFP_SPIN_MIN||||||DDFP 尾转式机动车最低旋转
H_DDFP_THST_EXPO|-1|1||||DDFP 尾部旋转扭弯博览会
H_DUAL_MODE||||||双重模式
H_FLYBAR_MODE||||||滑动bar 模式选择器
H_GYR_GAIN|0|1000||PWM in microseconds||外部热能增益
H_GYR_GAIN_ACRO|0|1000||PWM in microseconds||ACRO 外部热能增益
H_HOVER_LEARN||||||超人价值学习
H_OPTIONS||||||肝脏选择
H_RSC_AROT_ENBL||||||启用在RSC中的自动调制处理
H_RSC_AROT_IDLE|0|40||percent||自动旋转期间的油门百分比
H_RSC_AROT_RAMP|0.1|10||seconds||退出自动旋转时, 飞行中动力重新投入的时间
H_RSC_AROT_RUNUP|1|10||seconds||飞行动力重新投入的时间允许有时间
H_RSC_CLDWN_TIME|0|120||seconds||冷静时间
H_RSC_CRITICAL|0|100||percent||临界热速
H_RSC_GOV_COMP|0|70||percent||州长托克补偿公司
H_RSC_GOV_DROOP|0|100||percent||州长德罗普 赔偿人
H_RSC_GOV_FF|0|100||percent||州长Feedforward
H_RSC_GOV_RANGE|50|200||Revolutions Per Minute||州长作战范围
H_RSC_GOV_RPM|800|3500||Revolutions Per Minute||RPM设置旋转器
H_RSC_GOV_TORQUE|10|60||percent||州长托克限制
H_RSC_IDLE|0|50||percent||口交时的喉输出
H_RSC_MODE||||||旋转速度控制模式
H_RSC_RAMP_TIME|0|60||seconds||喉咙冲浪时间
H_RSC_RUNUP_TIME|0|60||seconds||轮盘时间到了
H_RSC_SETPOINT|0|100||percent||外部汽车行长塞普特
H_RSC_SLEWRATE|0|500||||喉咙流失率
H_RSC_THRCRV_0|0|100||percent||喉咙弯曲在0 ob ob oclor
H_RSC_THRCRV_100|0|100||percent||喉咙弯曲100%的焦
H_RSC_THRCRV_25|0|100||percent||喉结在25%的圆心
H_RSC_THRCRV_50|0|100||percent||喉咙弯曲在50%的 焦温
H_RSC_THRCRV_75|0|100||percent||喉咙弯曲在75%的 焦温
H_SV_MAN||||||手动塞尔沃模式
H_SV_TEST|0|10||||赛沃测试周期
H_SW2_COL_DIR||||||集体指导
H_SW2_H3_ENABLE||||||洗二 H3通用启用
H_SW2_H3_PHANG|-30|30||degrees||洗二H3普通相位角计算器
H_SW2_H3_SV1_POS|-180|180||degrees||洗二个H3通用Servo1位置
H_SW2_H3_SV2_POS|-180|180||degrees||冲洗2H3通用Servo2位置
H_SW2_H3_SV3_POS|-180|180||degrees||洗二 H3通用S3 3位置
H_SW2_LIN_SVO||||||斯瓦希2号雪佛兰
H_SW2_TYPE||||||洗二型
H_SW_COL_DIR||||||集体指导
H_SW_H3_ENABLE||||||H3 通用启用
H_SW_H3_PHANG|-30|30||degrees||H3 通用阶段角度 Comp
H_SW_H3_SV1_POS|-180|180||degrees||H3通用瑟沃1号位置
H_SW_H3_SV2_POS|-180|180||degrees||H3通用2号位置
H_SW_H3_SV3_POS|-180|180||degrees||H3通用3号位置
H_SW_LIN_SVO||||||线性斯瓦希·塞尔沃斯
H_SW_TYPE||||||洗涤板型
H_TAIL_SPEED|0|100||percent||DDVP 尾尾ESC速度
H_TAIL_TYPE||||||尾巴类型
H_YAW_REV_EXPO|-1|1000||||雅乌逆向者远征
H_YAW_SCALER|-10|10||||用于雅虎混合的天花板
H_YAW_TRIM|0|1||||尾巴旋转轮廓
IM_ACRO_COL_EXP||||||阿克罗模式集体博览会
IM_STB_COL_1|0|100||percent||稳定集体低价
IM_STB_COL_2|0|100||percent||稳定集体中低
IM_STB_COL_3|0|100||percent||稳定集体中上上
IM_STB_COL_4|0|100||percent||稳定集体高中
INITIAL_MODE||||||初始飞行模式
INS4_ACCOFFS_X|-3.5|3.5||meters per square second||惯性传感器4 · X轴加速度计偏移
INS4_ACCOFFS_Y|-3.5|3.5||meters per square second||惯性传感器4 · Y轴加速度计偏移
INS4_ACCOFFS_Z|-3.5|3.5||meters per square second||惯性传感器4 · Z轴加速度计偏移
INS4_ACCSCAL_X|0.8|1.2||||惯性传感器4 · X轴加速度计缩放
INS4_ACCSCAL_Y|0.8|1.2||||惯性传感器4 · Y轴加速度计缩放
INS4_ACCSCAL_Z|0.8|1.2||||惯性传感器4 · Z轴加速度计缩放
INS4_ACC_CALTEMP||||degrees Celsius||惯性传感器4 · 加速度计校准温度
INS4_ACC_ID|||||R|惯性传感器4 · 加速度计识别码
INS4_GYROFFS_X||||radians per second||惯性传感器4 · X轴的热偏移
INS4_GYROFFS_Y||||radians per second||惯性传感器4 · Y轴的热偏移
INS4_GYROFFS_Z||||radians per second||惯性传感器4 · Z轴的热偏移
INS4_GYR_CALTEMP||||degrees Celsius||惯性传感器4 · 陀螺仪校准温度
INS4_GYR_ID|||||R|惯性传感器4 · 烟火识别
INS4_POS_X|-5|5||meters||惯性传感器4 · IMU 加速度计X位置
INS4_POS_Y|-5|5||meters||惯性传感器4 · IMU 加速仪Y位置
INS4_POS_Z|-5|5||meters||惯性传感器4 · IMU 加速度计Z位置
INS4_TCAL_ACC1_X||||||惯性传感器4 · 加速度计1级温度系数X轴
INS4_TCAL_ACC1_Y||||||惯性传感器4 · 加速度计1级温度系数Y轴
INS4_TCAL_ACC1_Z||||||惯性传感器4 · 加速度计1级温度系数Z轴
INS4_TCAL_ACC2_X||||||惯性传感器4 · 加速度计2级温度系数X轴
INS4_TCAL_ACC2_Y||||||惯性传感器4 · 加速度计2级温度系数Y轴
INS4_TCAL_ACC2_Z||||||惯性传感器4 · 加速度计2级温度系数Z轴
INS4_TCAL_ACC3_X||||||惯性传感器4 · 3级温度系数X轴
INS4_TCAL_ACC3_Y||||||惯性传感器4 · 3级温度系数Y轴,加速度计3级
INS4_TCAL_ACC3_Z||||||惯性传感器4 · 速度计3级温度系数Z轴
INS4_TCAL_ENABLE|||||B|惯性传感器4 · 启用温度校准
INS4_TCAL_GYR1_X||||||惯性传感器4 · 脉冲镜1号温度系数X轴
INS4_TCAL_GYR1_Y||||||惯性传感器4 · 热波1号温度系数Y轴
INS4_TCAL_GYR1_Z||||||惯性传感器4 · 热波1号温度系数Z轴
INS4_TCAL_GYR2_X||||||惯性传感器4 · 热波2级温度系数X轴
INS4_TCAL_GYR2_Y||||||惯性传感器4 · 热波2级温度系数Y轴
INS4_TCAL_GYR2_Z||||||惯性传感器4 · 热波2级温度系数Z轴
INS4_TCAL_GYR3_X||||||惯性传感器4 · 热波3级温度系数X轴
INS4_TCAL_GYR3_Y||||||惯性传感器4 · 热波3级温度系数Y轴
INS4_TCAL_GYR3_Z||||||惯性传感器4 · 热波3级温度系数Z轴
INS4_TCAL_TMAX|-70|80||degrees Celsius||惯性传感器4 · 温度校准最大值
INS4_TCAL_TMIN|-70|80||degrees Celsius||惯性传感器4 · 温度校准分钟
INS4_USE||||||惯性传感器4 · 使用第一个IMU来估计姿态、速度和位置
INS5_ACCOFFS_X|-3.5|3.5||meters per square second||惯性传感器5 · X轴加速度计偏移
INS5_ACCOFFS_Y|-3.5|3.5||meters per square second||惯性传感器5 · Y轴加速度计偏移
INS5_ACCOFFS_Z|-3.5|3.5||meters per square second||惯性传感器5 · Z轴加速度计偏移
INS5_ACCSCAL_X|0.8|1.2||||惯性传感器5 · X轴加速度计缩放
INS5_ACCSCAL_Y|0.8|1.2||||惯性传感器5 · Y轴加速度计缩放
INS5_ACCSCAL_Z|0.8|1.2||||惯性传感器5 · Z轴加速度计缩放
INS5_ACC_CALTEMP||||degrees Celsius||惯性传感器5 · 加速度计校准温度
INS5_ACC_ID|||||R|惯性传感器5 · 加速度计识别码
INS5_GYROFFS_X||||radians per second||惯性传感器5 · X轴的热偏移
INS5_GYROFFS_Y||||radians per second||惯性传感器5 · Y轴的热偏移
INS5_GYROFFS_Z||||radians per second||惯性传感器5 · Z轴的热偏移
INS5_GYR_CALTEMP||||degrees Celsius||惯性传感器5 · 陀螺仪校准温度
INS5_GYR_ID|||||R|惯性传感器5 · 烟火识别
INS5_POS_X|-5|5||meters||惯性传感器5 · IMU 加速度计X位置
INS5_POS_Y|-5|5||meters||惯性传感器5 · IMU 加速仪Y位置
INS5_POS_Z|-5|5||meters||惯性传感器5 · IMU 加速度计Z位置
INS5_TCAL_ACC1_X||||||惯性传感器5 · 加速度计1级温度系数X轴
INS5_TCAL_ACC1_Y||||||惯性传感器5 · 加速度计1级温度系数Y轴
INS5_TCAL_ACC1_Z||||||惯性传感器5 · 加速度计1级温度系数Z轴
INS5_TCAL_ACC2_X||||||惯性传感器5 · 加速度计2级温度系数X轴
INS5_TCAL_ACC2_Y||||||惯性传感器5 · 加速度计2级温度系数Y轴
INS5_TCAL_ACC2_Z||||||惯性传感器5 · 加速度计2级温度系数Z轴
INS5_TCAL_ACC3_X||||||惯性传感器5 · 3级温度系数X轴
INS5_TCAL_ACC3_Y||||||惯性传感器5 · 3级温度系数Y轴,加速度计3级
INS5_TCAL_ACC3_Z||||||惯性传感器5 · 速度计3级温度系数Z轴
INS5_TCAL_ENABLE|||||B|惯性传感器5 · 启用温度校准
INS5_TCAL_GYR1_X||||||惯性传感器5 · 脉冲镜1号温度系数X轴
INS5_TCAL_GYR1_Y||||||惯性传感器5 · 热波1号温度系数Y轴
INS5_TCAL_GYR1_Z||||||惯性传感器5 · 热波1号温度系数Z轴
INS5_TCAL_GYR2_X||||||惯性传感器5 · 热波2级温度系数X轴
INS5_TCAL_GYR2_Y||||||惯性传感器5 · 热波2级温度系数Y轴
INS5_TCAL_GYR2_Z||||||惯性传感器5 · 热波2级温度系数Z轴
INS5_TCAL_GYR3_X||||||惯性传感器5 · 热波3级温度系数X轴
INS5_TCAL_GYR3_Y||||||惯性传感器5 · 热波3级温度系数Y轴
INS5_TCAL_GYR3_Z||||||惯性传感器5 · 热波3级温度系数Z轴
INS5_TCAL_TMAX|-70|80||degrees Celsius||惯性传感器5 · 温度校准最大值
INS5_TCAL_TMIN|-70|80||degrees Celsius||惯性传感器5 · 温度校准分钟
INS5_USE||||||惯性传感器5 · 使用第一个IMU来估计姿态、速度和位置
INS_ACC1_CALTEMP||||degrees Celsius||惯性传感器 · 一级加速度计的校准温度
INS_ACC2OFFS_X|-3.5|3.5||meters per square second||惯性传感器 · X轴加速度计2偏移
INS_ACC2OFFS_Y|-3.5|3.5||meters per square second||惯性传感器 · Y轴加速度计2偏移
INS_ACC2OFFS_Z|-3.5|3.5||meters per square second||惯性传感器 · Z轴加速度计2 偏移
INS_ACC2SCAL_X|0.8|1.2||||惯性传感器 · X轴加速度计2 缩放
INS_ACC2SCAL_Y|0.8|1.2||||惯性传感器 · Y轴的加速度计2 缩放
INS_ACC2SCAL_Z|0.8|1.2||||惯性传感器 · Z轴加速度计2 缩放
INS_ACC2_CALTEMP||||degrees Celsius||惯性传感器 · 第二加速度计的校准温度
INS_ACC2_ID|||||R|惯性传感器 · 加速度计2号身份
INS_ACC3OFFS_X|-3.5|3.5||meters per square second||惯性传感器 · X轴加速度计3 偏移
INS_ACC3OFFS_Y|-3.5|3.5||meters per square second||惯性传感器 · Y轴加速度计3 偏移
INS_ACC3OFFS_Z|-3.5|3.5||meters per square second||惯性传感器 · Z轴加速度计3 偏移
INS_ACC3SCAL_X|0.8|1.2||||惯性传感器 · X轴加速度计3 缩放
INS_ACC3SCAL_Y|0.8|1.2||||惯性传感器 · Y轴的加速度计3 缩放
INS_ACC3SCAL_Z|0.8|1.2||||惯性传感器 · Z轴的加速度计3 缩放
INS_ACC3_CALTEMP||||degrees Celsius||惯性传感器 · 3号加速度计的校准温度
INS_ACC3_ID|||||R|惯性传感器 · 加速度计3 ID
INS_ACCEL_FILTER|0|256||hertz||惯性传感器 · Accel滤波器断开频率
INS_ACCOFFS_X|-3.5|3.5||meters per square second||惯性传感器 · X轴加速度计偏移
INS_ACCOFFS_Y|-3.5|3.5||meters per square second||惯性传感器 · Y轴加速度计偏移
INS_ACCOFFS_Z|-3.5|3.5||meters per square second||惯性传感器 · Z轴加速度计偏移
INS_ACCSCAL_X|0.8|1.2||||惯性传感器 · X轴加速度计缩放
INS_ACCSCAL_Y|0.8|1.2||||惯性传感器 · Y轴加速度计缩放
INS_ACCSCAL_Z|0.8|1.2||||惯性传感器 · Z轴加速度计缩放
INS_ACC_BODYFIX||||||惯性传感器 · 机身固定加速度计
INS_ACC_ID|||||R|惯性传感器 · 加速度计识别码
INS_ENABLE_MASK||||||惯性传感器 · IMU 使面具生效
INS_FAST_SAMPLE||||||惯性传感器 · 快速取样面罩
INS_GYR1_CALTEMP||||degrees Celsius||惯性传感器 · 脉冲镜1号的校准温度
INS_GYR2OFFS_X||||radians per second||惯性传感器 · X轴的热2 折合
INS_GYR2OFFS_Y||||radians per second||惯性传感器 · Y轴的热2 折合
INS_GYR2OFFS_Z||||radians per second||惯性传感器 · Z轴的热2 折合
INS_GYR2_CALTEMP||||degrees Celsius||惯性传感器 · 第二陀螺仪的校准温度
INS_GYR2_ID|||||R|惯性传感器 · 热二号识别码
INS_GYR3OFFS_X||||radians per second||惯性传感器 · X轴的热3 折合
INS_GYR3OFFS_Y||||radians per second||惯性传感器 · Y轴的热3 折合
INS_GYR3OFFS_Z||||radians per second||惯性传感器 · Z轴的热3 冲抵
INS_GYR3_CALTEMP||||degrees Celsius||惯性传感器 · 第三陀螺仪的校准温度
INS_GYR3_ID|||||R|惯性传感器 · 热3 识别码
INS_GYROFFS_X||||radians per second||惯性传感器 · X轴的热偏移
INS_GYROFFS_Y||||radians per second||惯性传感器 · Y轴的热偏移
INS_GYROFFS_Z||||radians per second||惯性传感器 · Z轴的热偏移
INS_GYRO_FILTER|0|256||hertz||惯性传感器 · 热滤镜断开频率
INS_GYRO_RATE|||||B|惯性传感器 · 启用快速抽样的IMU的热率
INS_GYR_CAL||||||惯性传感器 · 热电波校准计划
INS_GYR_ID|||||R|惯性传感器 · 烟火识别
INS_HNTC2_ATT|5|50||decibel||惯性传感器 · 电波结晶滤波器衰减
INS_HNTC2_BW|5|250||hertz||惯性传感器 · 声波波滤镜带宽
INS_HNTC2_ENABLE||||||惯性传感器 · 调频调制滤波器启用
INS_HNTC2_FM_RAT|0.1|1.0||||惯性传感器 · 喉咙微弱的宽度速率
INS_HNTC2_FREQ|10|495||hertz||惯性传感器 · 调频器滤波器基频率
INS_HNTC2_HMNCS|||||B|惯性传感器 · 调音器滤波器
INS_HNTC2_MODE|0|5||||惯性传感器 · 电动滤波器动态频率跟踪模式
INS_HNTC2_OPTS|||||B|惯性传感器 · 调频调制滤波器选项
INS_HNTC2_REF|0.0|1.0|||B|惯性传感器 · 调俯仰合器滤波器引用值
INS_HNTCH_ATT|5|50||decibel||惯性传感器 · 电波结晶滤波器衰减
INS_HNTCH_BW|5|250||hertz||惯性传感器 · 声波波滤镜带宽
INS_HNTCH_ENABLE||||||惯性传感器 · 调频调制滤波器启用
INS_HNTCH_FM_RAT|0.1|1.0||||惯性传感器 · 喉咙微弱的宽度速率
INS_HNTCH_FREQ|10|495||hertz||惯性传感器 · 调频器滤波器基频率
INS_HNTCH_HMNCS|||||B|惯性传感器 · 调音器滤波器
INS_HNTCH_MODE|0|5||||惯性传感器 · 电动滤波器动态频率跟踪模式
INS_HNTCH_OPTS|||||B|惯性传感器 · 调频调制滤波器选项
INS_HNTCH_REF|0.0|1.0|||B|惯性传感器 · 调俯仰合器滤波器引用值
INS_LOG_BAT_CNT|||||B|惯性传感器 · 每批样本数
INS_LOG_BAT_LGCT||||||惯性传感器 · 记录计数
INS_LOG_BAT_LGIN||||milliseconds||惯性传感器 · 记录间隔
INS_LOG_BAT_MASK|||||B|惯性传感器 · 感应器比特玛斯克
INS_LOG_BAT_OPT||||||惯性传感器 · 批次记录选项遮罩
INS_POS1_X|-5|5||meters||惯性传感器 · IMU 加速度计X位置
INS_POS1_Y|-5|5||meters||惯性传感器 · IMU 加速仪Y位置
INS_POS1_Z|-5|5||meters||惯性传感器 · IMU 加速度计Z位置
INS_POS2_X|-5|5||meters||惯性传感器 · IMU 加速度计X位置
INS_POS2_Y|-5|5||meters||惯性传感器 · IMU 加速仪Y位置
INS_POS2_Z|-5|5||meters||惯性传感器 · IMU 加速度计Z位置
INS_POS3_X|-10|10||meters||惯性传感器 · IMU 加速度计X位置
INS_POS3_Y|-5|5||meters||惯性传感器 · IMU 加速仪Y位置
INS_POS3_Z|-5|5||meters||惯性传感器 · IMU 加速度计Z位置
INS_RAW_LOG_OPT||||||惯性传感器 · 原始伐木选择
INS_STILL_THRESH|0.05|50||||惯性传感器 · 确定是否移动的定点定点
INS_TCAL1_ACC1_X||||||惯性传感器 · 加速度计1级温度系数X轴
INS_TCAL1_ACC1_Y||||||惯性传感器 · 加速度计1级温度系数Y轴
INS_TCAL1_ACC1_Z||||||惯性传感器 · 加速度计1级温度系数Z轴
INS_TCAL1_ACC2_X||||||惯性传感器 · 加速度计2级温度系数X轴
INS_TCAL1_ACC2_Y||||||惯性传感器 · 加速度计2级温度系数Y轴
INS_TCAL1_ACC2_Z||||||惯性传感器 · 加速度计2级温度系数Z轴
INS_TCAL1_ACC3_X||||||惯性传感器 · 3级温度系数X轴
INS_TCAL1_ACC3_Y||||||惯性传感器 · 3级温度系数Y轴,加速度计3级
INS_TCAL1_ACC3_Z||||||惯性传感器 · 速度计3级温度系数Z轴
INS_TCAL1_ENABLE|||||B|惯性传感器 · 启用温度校准
INS_TCAL1_GYR1_X||||||惯性传感器 · 脉冲镜1号温度系数X轴
INS_TCAL1_GYR1_Y||||||惯性传感器 · 热波1号温度系数Y轴
INS_TCAL1_GYR1_Z||||||惯性传感器 · 热波1号温度系数Z轴
INS_TCAL1_GYR2_X||||||惯性传感器 · 热波2级温度系数X轴
INS_TCAL1_GYR2_Y||||||惯性传感器 · 热波2级温度系数Y轴
INS_TCAL1_GYR2_Z||||||惯性传感器 · 热波2级温度系数Z轴
INS_TCAL1_GYR3_X||||||惯性传感器 · 热波3级温度系数X轴
INS_TCAL1_GYR3_Y||||||惯性传感器 · 热波3级温度系数Y轴
INS_TCAL1_GYR3_Z||||||惯性传感器 · 热波3级温度系数Z轴
INS_TCAL1_TMAX|-70|80||degrees Celsius||惯性传感器 · 温度校准最大值
INS_TCAL1_TMIN|-70|80||degrees Celsius||惯性传感器 · 温度校准分钟
INS_TCAL2_ACC1_X||||||惯性传感器 · 加速度计1级温度系数X轴
INS_TCAL2_ACC1_Y||||||惯性传感器 · 加速度计1级温度系数Y轴
INS_TCAL2_ACC1_Z||||||惯性传感器 · 加速度计1级温度系数Z轴
INS_TCAL2_ACC2_X||||||惯性传感器 · 加速度计2级温度系数X轴
INS_TCAL2_ACC2_Y||||||惯性传感器 · 加速度计2级温度系数Y轴
INS_TCAL2_ACC2_Z||||||惯性传感器 · 加速度计2级温度系数Z轴
INS_TCAL2_ACC3_X||||||惯性传感器 · 3级温度系数X轴
INS_TCAL2_ACC3_Y||||||惯性传感器 · 3级温度系数Y轴,加速度计3级
INS_TCAL2_ACC3_Z||||||惯性传感器 · 速度计3级温度系数Z轴
INS_TCAL2_ENABLE|||||B|惯性传感器 · 启用温度校准
INS_TCAL2_GYR1_X||||||惯性传感器 · 脉冲镜1号温度系数X轴
INS_TCAL2_GYR1_Y||||||惯性传感器 · 热波1号温度系数Y轴
INS_TCAL2_GYR1_Z||||||惯性传感器 · 热波1号温度系数Z轴
INS_TCAL2_GYR2_X||||||惯性传感器 · 热波2级温度系数X轴
INS_TCAL2_GYR2_Y||||||惯性传感器 · 热波2级温度系数Y轴
INS_TCAL2_GYR2_Z||||||惯性传感器 · 热波2级温度系数Z轴
INS_TCAL2_GYR3_X||||||惯性传感器 · 热波3级温度系数X轴
INS_TCAL2_GYR3_Y||||||惯性传感器 · 热波3级温度系数Y轴
INS_TCAL2_GYR3_Z||||||惯性传感器 · 热波3级温度系数Z轴
INS_TCAL2_TMAX|-70|80||degrees Celsius||惯性传感器 · 温度校准最大值
INS_TCAL2_TMIN|-70|80||degrees Celsius||惯性传感器 · 温度校准分钟
INS_TCAL3_ACC1_X||||||惯性传感器 · 加速度计1级温度系数X轴
INS_TCAL3_ACC1_Y||||||惯性传感器 · 加速度计1级温度系数Y轴
INS_TCAL3_ACC1_Z||||||惯性传感器 · 加速度计1级温度系数Z轴
INS_TCAL3_ACC2_X||||||惯性传感器 · 加速度计2级温度系数X轴
INS_TCAL3_ACC2_Y||||||惯性传感器 · 加速度计2级温度系数Y轴
INS_TCAL3_ACC2_Z||||||惯性传感器 · 加速度计2级温度系数Z轴
INS_TCAL3_ACC3_X||||||惯性传感器 · 3级温度系数X轴
INS_TCAL3_ACC3_Y||||||惯性传感器 · 3级温度系数Y轴,加速度计3级
INS_TCAL3_ACC3_Z||||||惯性传感器 · 速度计3级温度系数Z轴
INS_TCAL3_ENABLE|||||B|惯性传感器 · 启用温度校准
INS_TCAL3_GYR1_X||||||惯性传感器 · 脉冲镜1号温度系数X轴
INS_TCAL3_GYR1_Y||||||惯性传感器 · 热波1号温度系数Y轴
INS_TCAL3_GYR1_Z||||||惯性传感器 · 热波1号温度系数Z轴
INS_TCAL3_GYR2_X||||||惯性传感器 · 热波2级温度系数X轴
INS_TCAL3_GYR2_Y||||||惯性传感器 · 热波2级温度系数Y轴
INS_TCAL3_GYR2_Z||||||惯性传感器 · 热波2级温度系数Z轴
INS_TCAL3_GYR3_X||||||惯性传感器 · 热波3级温度系数X轴
INS_TCAL3_GYR3_Y||||||惯性传感器 · 热波3级温度系数Y轴
INS_TCAL3_GYR3_Z||||||惯性传感器 · 热波3级温度系数Z轴
INS_TCAL3_TMAX|-70|80||degrees Celsius||惯性传感器 · 温度校准最大值
INS_TCAL3_TMIN|-70|80||degrees Celsius||惯性传感器 · 温度校准分钟
INS_TCAL_OPTIONS||||||惯性传感器 · 温度校准的选项
INS_TRIM_OPTION||||||惯性传感器 · 口径口径修饰选项
INS_USE||||||惯性传感器 · 使用第一个IMU来估计姿态、速度和位置
INS_USE2||||||惯性传感器 · 使用第二个IMU来估计姿态、速度和位置
INS_USE3||||||惯性传感器 · 使用第三次IMU进行姿态、速度和位置估计
KDE_NPOLE||||||电动机杆的数量
LAND_ALT_LOW|100|10000||centimeters||低地
LAND_REPOSITION||||||土地重新定位
LAND_SPEED|30|200||centimeters per second||陆地速度
LAND_SPEED_HIGH|0|500||centimeters per second||地速高
LGR_DEPLOY_ALT|0|1000||meters||着陆装置部署高度
LGR_DEPLOY_PIN|||||B|底盘部署反馈针
LGR_DEPLOY_POL||||||探险部署结果反馈极度
LGR_ENABLE||||||启动起落架
LGR_OPTIONS||||||自动收回/部署选项
LGR_RETRACT_ALT|0|1000||meters||着陆装置回转高度
LGR_STARTUP||||||着陆装置启动位置
LGR_WOW_PIN|||||B|车轮反馈针的重量
LGR_WOW_POL||||||车轮的重量反馈极极度
LOG_BACKEND_TYPE||||||AP_ Lougger 后端存储类型
LOG_BITMASK||||||飞行日志记录掩码
LOG_BLK_RATEMAX|0|1000||hertz||街区后端的最大记录率
LOG_DARM_RATEMAX|0|1000||hertz||锁定后的最高伐木率
LOG_DISARMED||||||解除伐木任务后,允许伐木
LOG_FILE_BUFSIZE|4|200||kilobytes||记录文件与屏蔽后端缓冲大小(千字节) 最大值
LOG_FILE_DSRMROT||||||停止在锁定时记录当前文件
LOG_FILE_MB_FREE|10|1000||megabyte||旧的SD卡上的日志将被删除, 以维持这个数量的自由空间
LOG_FILE_RATEMAX|0|1000||hertz||文件后端的最大记录率
LOG_FILE_TIMEOUT||||seconds||放弃文件写作前超时
LOG_MAV_BUFSIZE||||kilobytes||最大 AP_ Logger MAVLink 后端缓冲大小
LOG_MAV_RATEMAX|0|1000||hertz||mavlink 后端的最大记录速度
LOG_MAX_FILES|2|500|||B|日志文件的最大数量
LOG_REPLAY||||||启用重放所需的信息记录
LOIT_ACC_MAX|100|981||centimeters per square second||超高度修正加速度
LOIT_ANG_MAX|0|45||degrees||最大飞行角度
LOIT_BRK_ACCEL|25|250||centimeters per square second||悬停制动加速度
LOIT_BRK_DELAY|0|2||seconds||Loiter 刹车起步延迟( 秒数)
LOIT_BRK_JERK|500|5000||centimeters per cubic second||懒鬼的刹车混蛋
LOIT_SPEED|20|3500||centimeters per second||水平水平低极最大速度
MIS_OPTIONS||||||任务选项位图
MIS_RESTART||||||进入自动模式时重新启动任务
MIS_TOTAL|0|32766|||R|全部任务指挥
MNT1_DEFLT_MODE||||||云台1 · 挂载默认操作模式
MNT1_DEVID||||||云台1 · 挂载设备标识
MNT1_LEAD_PTCH|0.0|0.2||seconds||云台1 · 山坑稳定准备时间
MNT1_LEAD_RLL|0.0|0.2||seconds||云台1 · 稳定山号的周转时间
MNT1_NEUTRAL_X|-180.0|180.0||degrees||云台1 · 处于中性位置时, 挂起横滚角度
MNT1_NEUTRAL_Y|-180.0|180.0||degrees||云台1 · 中性位置时挂起投球角度
MNT1_NEUTRAL_Z|-180.0|180.0||degrees||云台1 · 中性位置时挂起 yaw 角度
MNT1_OPTIONS||||||云台1 · 挂载选项
MNT1_PITCH_MAX|-90|90||degrees||云台1 · 最大角度的斜角向上移
MNT1_PITCH_MIN|-90|90||degrees||云台1 · 最小角度的斜角
MNT1_RC_RATE|0|90||degrees per second||云台1 · RC率山峰
MNT1_RETRACT_X|-180.0|180.0||degrees||云台1 · 返回位置时, 挂起横滚角度
MNT1_RETRACT_Y|-180.0|180.0||degrees||云台1 · 返回位置时挂起球角度
MNT1_RETRACT_Z|-180.0|180.0||degrees||云台1 · 返回位置时, 挂起 yaw 角度
MNT1_ROLL_MAX|-180|180||degrees||云台1 · 最大角度的横滚角
MNT1_ROLL_MIN|-180|180||degrees||云台1 · 最起码的横滚角度
MNT1_SYSID_DFLT|||||B|云台1 · 目标系统ID山
MNT1_TYPE|||||B|云台1 · 山型号
MNT1_YAW_MAX|-180|180||degrees||云台1 · 山的角最大值为亚乌角
MNT1_YAW_MIN|-180|180||degrees||云台1 · 山山角最小值
MNT2_DEFLT_MODE||||||云台2 · 挂载默认操作模式
MNT2_DEVID||||||云台2 · 挂载设备标识
MNT2_LEAD_PTCH|0.0|0.2||seconds||云台2 · 山坑稳定准备时间
MNT2_LEAD_RLL|0.0|0.2||seconds||云台2 · 稳定山号的周转时间
MNT2_NEUTRAL_X|-180.0|180.0||degrees||云台2 · 处于中性位置时, 挂起横滚角度
MNT2_NEUTRAL_Y|-180.0|180.0||degrees||云台2 · 中性位置时挂起投球角度
MNT2_NEUTRAL_Z|-180.0|180.0||degrees||云台2 · 中性位置时挂起 yaw 角度
MNT2_OPTIONS||||||云台2 · 挂载选项
MNT2_PITCH_MAX|-90|90||degrees||云台2 · 最大角度的斜角向上移
MNT2_PITCH_MIN|-90|90||degrees||云台2 · 最小角度的斜角
MNT2_RC_RATE|0|90||degrees per second||云台2 · RC率山峰
MNT2_RETRACT_X|-180.0|180.0||degrees||云台2 · 返回位置时, 挂起横滚角度
MNT2_RETRACT_Y|-180.0|180.0||degrees||云台2 · 返回位置时挂起球角度
MNT2_RETRACT_Z|-180.0|180.0||degrees||云台2 · 返回位置时, 挂起 yaw 角度
MNT2_ROLL_MAX|-180|180||degrees||云台2 · 最大角度的横滚角
MNT2_ROLL_MIN|-180|180||degrees||云台2 · 最起码的横滚角度
MNT2_SYSID_DFLT|||||B|云台2 · 目标系统ID山
MNT2_TYPE|||||B|云台2 · 山型号
MNT2_YAW_MAX|-180|180||degrees||云台2 · 山的角最大值为亚乌角
MNT2_YAW_MIN|-180|180||degrees||云台2 · 山山角最小值
MOT_BAT_CURR_MAX|0|200||ampere||电机 · 汽车当前Max
MOT_BAT_CURR_TC|0|10||seconds||电机 · 汽车时速常数
MOT_BAT_IDX||||||电机 · 电池补偿指数
MOT_BAT_VOLT_MAX|6|53||volt||电机 · 电池电压补偿最高电压
MOT_BAT_VOLT_MIN|6|42||volt||电机 · 电池电压补偿最低电压
MOT_BOOST_SCALE|0|5||||电机 · 汽车推力
MOT_HOVER_LEARN||||||电机 · 超人价值学习
MOT_OPTIONS||||||电机 · 机动车辆选项
MOT_PWM_MAX|0|2000||PWM in microseconds||电机 · PWM 输出最大值
MOT_PWM_MIN|0|2000||PWM in microseconds||电机 · PWM 产出最低值
MOT_PWM_TYPE|||||B|电机 · 输出 PWM 类型
MOT_SAFE_DISARM||||||电机 · 机动PWM输出在锁定后被禁用
MOT_SAFE_TIME|0|5||seconds||电机 · 解除机动PWM的武器和武装后,需要时间才能使PWM的发动机输出失去功能和能够正常工作
MOT_SLEW_DN_TIME|0|.5||seconds||电机 · 减速输出时间
MOT_SLEW_UP_TIME|0|.5||seconds||电机 · 增加油气的输出时间
MOT_SPIN_ARM||||||解锁怠速
MOT_SPIN_MAX||||||最大工作转速比例
MOT_SPIN_MIN||||||最小工作转速比例
MOT_SPOOL_TIME|0.05|2||seconds||电机 · 排队时间
MOT_SPOOL_TIM_DN|0|2||seconds||电机 · 冲淡时间
MOT_THST_EXPO|-1.0|1.0||||电机推力曲线指数
MOT_THST_HOVER|0.125|0.6875||||电机 · 特豪弗值
MOT_YAW_HEADROOM|0|500||PWM in microseconds||电机 · 亚敏母体
MOT_YAW_SV_ANGLE|5|80||degrees||电机 · 亚乌·塞尔沃·马克思·利恩·安格尔
MSP_OPTIONS||||||MSP OSD 选项
MSP_OSD_NCELLS||||||细胞计数超重
NET_DHCP|||||B|网络 · DHCP 客户端
NET_ENABLE|||||B|网络 · 网络启用
NET_GWADDR0|0|255|||B|网络 · IPv4 地址1 位元组
NET_GWADDR1|0|255|||B|网络 · IPv4 地址二位元节
NET_GWADDR2|0|255|||B|网络 · IPv4 地址3 位元节
NET_GWADDR3|0|255|||B|网络 · IPv4 地址 4 位元组
NET_IPADDR0|0|255|||B|网络 · IPv4 地址1 位元组
NET_IPADDR1|0|255|||B|网络 · IPv4 地址二位元节
NET_IPADDR2|0|255|||B|网络 · IPv4 地址3 位元节
NET_IPADDR3|0|255|||B|网络 · IPv4 地址 4 位元组
NET_MACADDR0|0|255|||B|网络 · MAC地址1字节
NET_MACADDR1|0|255|||B|网络 · 麦克特地址2字节
NET_MACADDR2|0|255|||B|网络 · MAC地址3号字节
NET_MACADDR3|0|255|||B|网络 · MAC地址4 字节
NET_MACADDR4|0|255|||B|网络 · MAC地址5字节
NET_MACADDR5|0|255|||B|网络 · MAC地址6字节
NET_NETMASK|0|32|||B|网络 · IP 子网面具
NET_OPTIONS|||||B|网络 · 联网备选办法
NET_P1_IP0|0|255|||B|网络 · IPv4 地址1 位元组
NET_P1_IP1|0|255|||B|网络 · IPv4 地址二位元节
NET_P1_IP2|0|255|||B|网络 · IPv4 地址3 位元节
NET_P1_IP3|0|255|||B|网络 · IPv4 地址 4 位元组
NET_P1_PORT|0|65535|||B|网络 · 港口号
NET_P1_PROTOCOL|||||B|网络 · 议定书
NET_P1_TYPE|||||B|网络 · 港口类型
NET_P2_IP0|0|255|||B|网络 · IPv4 地址1 位元组
NET_P2_IP1|0|255|||B|网络 · IPv4 地址二位元节
NET_P2_IP2|0|255|||B|网络 · IPv4 地址3 位元节
NET_P2_IP3|0|255|||B|网络 · IPv4 地址 4 位元组
NET_P2_PORT|0|65535|||B|网络 · 港口号
NET_P2_PROTOCOL|||||B|网络 · 议定书
NET_P2_TYPE|||||B|网络 · 港口类型
NET_P3_IP0|0|255|||B|网络 · IPv4 地址1 位元组
NET_P3_IP1|0|255|||B|网络 · IPv4 地址二位元节
NET_P3_IP2|0|255|||B|网络 · IPv4 地址3 位元节
NET_P3_IP3|0|255|||B|网络 · IPv4 地址 4 位元组
NET_P3_PORT|0|65535|||B|网络 · 港口号
NET_P3_PROTOCOL|||||B|网络 · 议定书
NET_P3_TYPE|||||B|网络 · 港口类型
NET_P4_IP0|0|255|||B|网络 · IPv4 地址1 位元组
NET_P4_IP1|0|255|||B|网络 · IPv4 地址二位元节
NET_P4_IP2|0|255|||B|网络 · IPv4 地址3 位元节
NET_P4_IP3|0|255|||B|网络 · IPv4 地址 4 位元组
NET_P4_PORT|0|65535|||B|网络 · 港口号
NET_P4_PROTOCOL|||||B|网络 · 议定书
NET_P4_TYPE|||||B|网络 · 港口类型
NET_REMPPP_IP0|0|255|||B|网络 · IPv4 地址1 位元组
NET_REMPPP_IP1|0|255|||B|网络 · IPv4 地址二位元节
NET_REMPPP_IP2|0|255|||B|网络 · IPv4 地址3 位元节
NET_REMPPP_IP3|0|255|||B|网络 · IPv4 地址 4 位元组
NET_TESTS|||||B|网络 · 测试启用标记
NET_TEST_IP0|0|255|||B|网络 · IPv4 地址1 位元组
NET_TEST_IP1|0|255|||B|网络 · IPv4 地址二位元节
NET_TEST_IP2|0|255|||B|网络 · IPv4 地址3 位元节
NET_TEST_IP3|0|255|||B|网络 · IPv4 地址 4 位元组
NMEA_MSG_EN||||||启用位图掩码
NMEA_RATE_MS|20|2000||milliseconds||NMEA 产出率
NTF_BUZZ_ON_LVL||||||逻辑水平
NTF_BUZZ_PIN||||||铃声针
NTF_BUZZ_TYPES||||||司机机类型
NTF_BUZZ_VOLUME|0|100||percent||音响音量
NTF_DISPLAY_TYPE||||||机载 I2C 显示类型
NTF_LED_BRIGHT||||||LED亮度
NTF_LED_LEN|1|32|||B|序列LED弦长度
NTF_LED_OVERRIDE||||||为 RGBLed 指定颜色源
NTF_LED_TYPES||||||LED 驱动器类型
NTF_OREO_THEME||||||定型主题
OA_BR_CONT_ANGLE|20|180||||本迪·洛尔的防变门槛角
OA_BR_CONT_RATIO|1.1|2||||本迪规则人避免差异幅度速率与变化的显著影响
OA_BR_LOOKAHEAD|1|100||meters||对象避免向前视距最大
OA_BR_TYPE||||||班迪游侠的类型
OA_DB_ALT_MIN|0|4||meters||OAData基准在储存障碍物之前,将最低高度从家居上空升高
OA_DB_BEAM_WIDTH|1|10||degrees|B|OADatabase 光束宽度
OA_DB_DIST_MAX|0|10||meters||OADatabase 距离最大值
OA_DB_EXPIRE|0|127||seconds||OAData 基础项目超时
OA_DB_OUTPUT||||||OADatabase 输出水平
OA_DB_QUEUE_SIZE|1|200|||B|OADatabase 队列最大点数
OA_DB_RADIUS_MIN|0|10||meters||OADatabase 最低半径
OA_DB_SIZE|0|10000|||B|OAData 设定最大点数
OA_MARGIN_MAX|0.1|100||meters||避免宽边距
OA_OPTIONS||||||正在从对象避险中恢复的选项
OA_TYPE||||||要使用的逻辑规划算法
OSD1_ACRVOLT_EN||||||屏显1 · 电源电压显示开关
OSD1_ACRVOLT_X|0|59||||屏显1 · 电源电压横坐标
OSD1_ACRVOLT_Y|0|21||||屏显1 · 电源电压纵坐标
OSD1_ALTITUDE_EN||||||屏显1 · 高度显示开关
OSD1_ALTITUDE_X|0|59||||屏显1 · 高度横坐标
OSD1_ALTITUDE_Y|0|21||||屏显1 · 高度纵坐标
OSD1_ARMING_EN||||||屏显1 · 解锁状态显示开关
OSD1_ARMING_X|0|59||||屏显1 · 解锁状态横坐标
OSD1_ARMING_Y|0|21||||屏显1 · 解锁状态纵坐标
OSD1_ASPD1_EN||||||屏显1 · 空速计一显示开关
OSD1_ASPD1_X|0|59||||屏显1 · 空速计一横坐标
OSD1_ASPD1_Y|0|21||||屏显1 · 空速计一纵坐标
OSD1_ASPD2_EN||||||屏显1 · 空速计二显示开关
OSD1_ASPD2_X|0|59||||屏显1 · 空速计二横坐标
OSD1_ASPD2_Y|0|21||||屏显1 · 空速计二纵坐标
OSD1_ASPEED_EN||||||屏显1 · 空速显示开关
OSD1_ASPEED_X|0|59||||屏显1 · 空速横坐标
OSD1_ASPEED_Y|0|21||||屏显1 · 空速纵坐标
OSD1_ATEMP_EN||||||屏显1 · 气温显示开关
OSD1_ATEMP_X|0|59||||屏显1 · 气温横坐标
OSD1_ATEMP_Y|0|21||||屏显1 · 气温纵坐标
OSD1_AVGCELLV_EN||||||屏显1 · 平均单体电压显示开关
OSD1_AVGCELLV_X|0|59||||屏显1 · 平均单体电压横坐标
OSD1_AVGCELLV_Y|0|21||||屏显1 · 平均单体电压纵坐标
OSD1_BAT2USED_EN||||||屏显1 · 第二电池用量显示开关
OSD1_BAT2USED_X|0|59||||屏显1 · 第二电池用量横坐标
OSD1_BAT2USED_Y|0|21||||屏显1 · 第二电池用量纵坐标
OSD1_BAT2_VLT_EN||||||屏显1 · 第二电池电压显示开关
OSD1_BAT2_VLT_X|0|59||||屏显1 · 第二电池电压横坐标
OSD1_BAT2_VLT_Y|0|21||||屏显1 · 第二电池电压纵坐标
OSD1_BATTBAR_EN||||||屏显1 · 电量条显示开关
OSD1_BATTBAR_X|0|59||||屏显1 · 电量条横坐标
OSD1_BATTBAR_Y|0|21||||屏显1 · 电量条纵坐标
OSD1_BATUSED_EN||||||屏显1 · 已用容量显示开关
OSD1_BATUSED_X|0|59||||屏显1 · 已用容量横坐标
OSD1_BATUSED_Y|0|21||||屏显1 · 已用容量纵坐标
OSD1_BAT_VOLT_EN||||||屏显1 · 电压显示开关
OSD1_BAT_VOLT_X|0|59||||屏显1 · 电压横坐标
OSD1_BAT_VOLT_Y|0|21||||屏显1 · 电压纵坐标
OSD1_BTEMP_EN||||||屏显1 · 气压计温度显示开关
OSD1_BTEMP_X|0|59||||屏显1 · 气压计温度横坐标
OSD1_BTEMP_Y|0|21||||屏显1 · 气压计温度纵坐标
OSD1_CALLSIGN_EN||||||屏显1 · 呼号显示开关
OSD1_CALLSIGN_X|0|59||||屏显1 · 呼号横坐标
OSD1_CALLSIGN_Y|0|21||||屏显1 · 呼号纵坐标
OSD1_CELLVOLT_EN||||||屏显1 · 单体电压显示开关
OSD1_CELLVOLT_X|0|59||||屏显1 · 单体电压横坐标
OSD1_CELLVOLT_Y|0|21||||屏显1 · 单体电压纵坐标
OSD1_CHAN_MAX|900|2100||||屏显1 · 转发器开关屏幕最大pwm
OSD1_CHAN_MIN|900|2100||||屏显1 · 传输器开关屏幕至少Pwm
OSD1_CLIMBEFF_EN||||||屏显1 · 爬升效率显示开关
OSD1_CLIMBEFF_X|0|59||||屏显1 · 爬升效率横坐标
OSD1_CLIMBEFF_Y|0|21||||屏显1 · 爬升效率纵坐标
OSD1_CLK_EN||||||屏显1 · 时钟显示开关
OSD1_CLK_X|0|59||||屏显1 · 时钟横坐标
OSD1_CLK_Y|0|21||||屏显1 · 时钟纵坐标
OSD1_COMPASS_EN||||||屏显1 · 罗盘显示开关
OSD1_COMPASS_X|0|59||||屏显1 · 罗盘横坐标
OSD1_COMPASS_Y|0|21||||屏显1 · 罗盘纵坐标
OSD1_CRSSHAIR_EN||||||屏显1 · 准星显示开关
OSD1_CRSSHAIR_X|0|59||||屏显1 · 准星横坐标
OSD1_CRSSHAIR_Y|0|21||||屏显1 · 准星纵坐标
OSD1_CURRENT2_EN||||||屏显1 · 第二路电流显示开关
OSD1_CURRENT2_X|0|59||||屏显1 · 第二路电流横坐标
OSD1_CURRENT2_Y|0|21||||屏显1 · 第二路电流纵坐标
OSD1_CURRENT_EN||||||屏显1 · 电流显示开关
OSD1_CURRENT_X|0|59||||屏显1 · 电流横坐标
OSD1_CURRENT_Y|0|21||||屏显1 · 电流纵坐标
OSD1_DIST_EN||||||屏显1 · 距离显示开关
OSD1_DIST_X|0|59||||屏显1 · 距离横坐标
OSD1_DIST_Y|0|21||||屏显1 · 距离纵坐标
OSD1_EFF_EN||||||屏显1 · 效率显示开关
OSD1_EFF_X|0|59||||屏显1 · 效率横坐标
OSD1_EFF_Y|0|21||||屏显1 · 效率纵坐标
OSD1_ENABLE||||||屏显1 · 启用屏幕
OSD1_ESCAMPS_EN||||||屏显1 · 电调电流显示开关
OSD1_ESCAMPS_X|0|59||||屏显1 · 电调电流横坐标
OSD1_ESCAMPS_Y|0|21||||屏显1 · 电调电流纵坐标
OSD1_ESCRPM_EN||||||屏显1 · 电调转速显示开关
OSD1_ESCRPM_X|0|59||||屏显1 · 电调转速横坐标
OSD1_ESCRPM_Y|0|21||||屏显1 · 电调转速纵坐标
OSD1_ESCTEMP_EN||||||屏显1 · 电调温度显示开关
OSD1_ESCTEMP_X|0|59||||屏显1 · 电调温度横坐标
OSD1_ESCTEMP_Y|0|21||||屏显1 · 电调温度纵坐标
OSD1_ESC_IDX|0|32||||屏显1 · ESC_IDX。 爱滋
OSD1_FENCE_EN||||||屏显1 · 围栏显示开关
OSD1_FENCE_X|0|59||||屏显1 · 围栏横坐标
OSD1_FENCE_Y|0|21||||屏显1 · 围栏纵坐标
OSD1_FLTIME_EN||||||屏显1 · 飞行时间显示开关
OSD1_FLTIME_X|0|59||||屏显1 · 飞行时间横坐标
OSD1_FLTIME_Y|0|21||||屏显1 · 飞行时间纵坐标
OSD1_FLTMODE_EN||||||屏显1 · 飞行模式显示开关
OSD1_FLTMODE_X|0|59||||屏显1 · 飞行模式横坐标
OSD1_FLTMODE_Y|0|21||||屏显1 · 飞行模式纵坐标
OSD1_FONT|0|21||||屏显1 · 设置此屏幕的字体索引( 仅 MSP 显示端口 )
OSD1_GPSLAT_EN||||||屏显1 · 纬度显示开关
OSD1_GPSLAT_X|0|59||||屏显1 · 纬度横坐标
OSD1_GPSLAT_Y|0|21||||屏显1 · 纬度纵坐标
OSD1_GPSLONG_EN||||||屏显1 · 经度显示开关
OSD1_GPSLONG_X|0|59||||屏显1 · 经度横坐标
OSD1_GPSLONG_Y|0|21||||屏显1 · 经度纵坐标
OSD1_GSPEED_EN||||||屏显1 · 地速显示开关
OSD1_GSPEED_X|0|59||||屏显1 · 地速横坐标
OSD1_GSPEED_Y|0|21||||屏显1 · 地速纵坐标
OSD1_HDOP_EN||||||屏显1 · 水平精度显示开关
OSD1_HDOP_X|0|59||||屏显1 · 水平精度横坐标
OSD1_HDOP_Y|0|21||||屏显1 · 水平精度纵坐标
OSD1_HEADING_EN||||||屏显1 · 航向显示开关
OSD1_HEADING_X|0|59||||屏显1 · 航向横坐标
OSD1_HEADING_Y|0|21||||屏显1 · 航向纵坐标
OSD1_HOMEDIR_EN||||||屏显1 · 返航方向显示开关
OSD1_HOMEDIR_X|0|59||||屏显1 · 返航方向横坐标
OSD1_HOMEDIR_Y|0|21||||屏显1 · 返航方向纵坐标
OSD1_HOMEDIST_EN||||||屏显1 · 距家距离显示开关
OSD1_HOMEDIST_X|0|59||||屏显1 · 距家距离横坐标
OSD1_HOMEDIST_Y|0|21||||屏显1 · 距家距离纵坐标
OSD1_HOME_EN||||||屏显1 · 返航信息显示开关
OSD1_HOME_X|0|59||||屏显1 · 返航信息横坐标
OSD1_HOME_Y|0|21||||屏显1 · 返航信息纵坐标
OSD1_HORIZON_EN||||||屏显1 · 地平仪显示开关
OSD1_HORIZON_X|0|59||||屏显1 · 地平仪横坐标
OSD1_HORIZON_Y|0|21||||屏显1 · 地平仪纵坐标
OSD1_LINK_Q_EN||||||屏显1 · 链路质量显示开关
OSD1_LINK_Q_X|0|59||||屏显1 · 链路质量横坐标
OSD1_LINK_Q_Y|0|21||||屏显1 · 链路质量纵坐标
OSD1_MESSAGE_EN||||||屏显1 · 消息显示开关
OSD1_MESSAGE_X|0|59||||屏显1 · 消息横坐标
OSD1_MESSAGE_Y|0|21||||屏显1 · 消息纵坐标
OSD1_PITCH_EN||||||屏显1 · 俯仰显示开关
OSD1_PITCH_X|0|59||||屏显1 · 俯仰横坐标
OSD1_PITCH_Y|0|21||||屏显1 · 俯仰纵坐标
OSD1_PLUSCODE_EN||||||屏显1 · 位置编码显示开关
OSD1_PLUSCODE_X|0|59||||屏显1 · 位置编码横坐标
OSD1_PLUSCODE_Y|0|21||||屏显1 · 位置编码纵坐标
OSD1_POWER_EN||||||屏显1 · 功率显示开关
OSD1_POWER_X|0|59||||屏显1 · 功率横坐标
OSD1_POWER_Y|0|21||||屏显1 · 功率纵坐标
OSD1_RC_ANT_EN||||||屏显1 · 接收天线显示开关
OSD1_RC_ANT_X|0|59||||屏显1 · 接收天线横坐标
OSD1_RC_ANT_Y|0|21||||屏显1 · 接收天线纵坐标
OSD1_RC_LQ_EN||||||屏显1 · 遥控链路质量显示开关
OSD1_RC_LQ_X|0|59||||屏显1 · 遥控链路质量横坐标
OSD1_RC_LQ_Y|0|21||||屏显1 · 遥控链路质量纵坐标
OSD1_RC_PWR_EN||||||屏显1 · 遥控发射功率显示开关
OSD1_RC_PWR_X|0|59||||屏显1 · 遥控发射功率横坐标
OSD1_RC_PWR_Y|0|21||||屏显1 · 遥控发射功率纵坐标
OSD1_RC_SNR_EN||||||屏显1 · 信噪比显示开关
OSD1_RC_SNR_X|0|59||||屏显1 · 信噪比横坐标
OSD1_RC_SNR_Y|0|21||||屏显1 · 信噪比纵坐标
OSD1_RESTVOLT_EN||||||屏显1 · 静置电压显示开关
OSD1_RESTVOLT_X|0|59||||屏显1 · 静置电压横坐标
OSD1_RESTVOLT_Y|0|21||||屏显1 · 静置电压纵坐标
OSD1_RNGF_EN||||||屏显1 · 测距显示开关
OSD1_RNGF_X|0|59||||屏显1 · 测距横坐标
OSD1_RNGF_Y|0|21||||屏显1 · 测距纵坐标
OSD1_ROLL_EN||||||屏显1 · 横滚显示开关
OSD1_ROLL_X|0|59||||屏显1 · 横滚横坐标
OSD1_ROLL_Y|0|21||||屏显1 · 横滚纵坐标
OSD1_RPM_EN||||||屏显1 · 转速显示开关
OSD1_RPM_X|0|29||||屏显1 · 转速横坐标
OSD1_RPM_Y|0|15||||屏显1 · 转速纵坐标
OSD1_RSSIDBM_EN||||||屏显1 · 信号强度分贝显示开关
OSD1_RSSIDBM_X|0|59||||屏显1 · 信号强度分贝横坐标
OSD1_RSSIDBM_Y|0|21||||屏显1 · 信号强度分贝纵坐标
OSD1_RSSI_EN||||||屏显1 · 接收信号强度显示开关
OSD1_RSSI_X|0|59||||屏显1 · 接收信号强度横坐标
OSD1_RSSI_Y|0|21||||屏显1 · 接收信号强度纵坐标
OSD1_SATS_EN||||||屏显1 · 卫星数显示开关
OSD1_SATS_X|0|59||||屏显1 · 卫星数横坐标
OSD1_SATS_Y|0|21||||屏显1 · 卫星数纵坐标
OSD1_SIDEBARS_EN||||||屏显1 · 侧边栏显示开关
OSD1_SIDEBARS_X|0|59||||屏显1 · 侧边栏横坐标
OSD1_SIDEBARS_Y|0|21||||屏显1 · 侧边栏纵坐标
OSD1_STATS_EN||||||屏显1 · 统计显示开关
OSD1_STATS_X|0|59||||屏显1 · 统计横坐标
OSD1_STATS_Y|0|21||||屏显1 · 统计纵坐标
OSD1_TEMP_EN||||||屏显1 · 温度显示开关
OSD1_TEMP_X|0|59||||屏显1 · 温度横坐标
OSD1_TEMP_Y|0|21||||屏显1 · 温度纵坐标
OSD1_TER_HGT_EN||||||屏显1 · 离地高度显示开关
OSD1_TER_HGT_X|0|59||||屏显1 · 离地高度横坐标
OSD1_TER_HGT_Y|0|21||||屏显1 · 离地高度纵坐标
OSD1_THROTTLE_EN||||||屏显1 · 油门显示开关
OSD1_THROTTLE_X|0|59||||屏显1 · 油门横坐标
OSD1_THROTTLE_Y|0|21||||屏显1 · 油门纵坐标
OSD1_TXT_RES||||||屏显1 · 设置重叠文本解析(仅 MSP 显示端口 )
OSD1_VSPEED_EN||||||屏显1 · 垂直速度显示开关
OSD1_VSPEED_X|0|59||||屏显1 · 垂直速度横坐标
OSD1_VSPEED_Y|0|21||||屏显1 · 垂直速度纵坐标
OSD1_VTX_PWR_EN||||||屏显1 · 图传功率显示开关
OSD1_VTX_PWR_X|0|59||||屏显1 · 图传功率横坐标
OSD1_VTX_PWR_Y|0|21||||屏显1 · 图传功率纵坐标
OSD1_WAYPOINT_EN||||||屏显1 · 航点显示开关
OSD1_WAYPOINT_X|0|59||||屏显1 · 航点横坐标
OSD1_WAYPOINT_Y|0|21||||屏显1 · 航点纵坐标
OSD1_WIND_EN||||||屏显1 · 风速风向显示开关
OSD1_WIND_X|0|59||||屏显1 · 风速风向横坐标
OSD1_WIND_Y|0|21||||屏显1 · 风速风向纵坐标
OSD1_XTRACK_EN||||||屏显1 · 航迹偏差显示开关
OSD1_XTRACK_X|0|59||||屏显1 · 航迹偏差横坐标
OSD1_XTRACK_Y|0|21||||屏显1 · 航迹偏差纵坐标
OSD2_ACRVOLT_EN||||||屏显2 · 电源电压显示开关
OSD2_ACRVOLT_X|0|59||||屏显2 · 电源电压横坐标
OSD2_ACRVOLT_Y|0|21||||屏显2 · 电源电压纵坐标
OSD2_ALTITUDE_EN||||||屏显2 · 高度显示开关
OSD2_ALTITUDE_X|0|59||||屏显2 · 高度横坐标
OSD2_ALTITUDE_Y|0|21||||屏显2 · 高度纵坐标
OSD2_ARMING_EN||||||屏显2 · 解锁状态显示开关
OSD2_ARMING_X|0|59||||屏显2 · 解锁状态横坐标
OSD2_ARMING_Y|0|21||||屏显2 · 解锁状态纵坐标
OSD2_ASPD1_EN||||||屏显2 · 空速计一显示开关
OSD2_ASPD1_X|0|59||||屏显2 · 空速计一横坐标
OSD2_ASPD1_Y|0|21||||屏显2 · 空速计一纵坐标
OSD2_ASPD2_EN||||||屏显2 · 空速计二显示开关
OSD2_ASPD2_X|0|59||||屏显2 · 空速计二横坐标
OSD2_ASPD2_Y|0|21||||屏显2 · 空速计二纵坐标
OSD2_ASPEED_EN||||||屏显2 · 空速显示开关
OSD2_ASPEED_X|0|59||||屏显2 · 空速横坐标
OSD2_ASPEED_Y|0|21||||屏显2 · 空速纵坐标
OSD2_ATEMP_EN||||||屏显2 · 气温显示开关
OSD2_ATEMP_X|0|59||||屏显2 · 气温横坐标
OSD2_ATEMP_Y|0|21||||屏显2 · 气温纵坐标
OSD2_AVGCELLV_EN||||||屏显2 · 平均单体电压显示开关
OSD2_AVGCELLV_X|0|59||||屏显2 · 平均单体电压横坐标
OSD2_AVGCELLV_Y|0|21||||屏显2 · 平均单体电压纵坐标
OSD2_BAT2USED_EN||||||屏显2 · 第二电池用量显示开关
OSD2_BAT2USED_X|0|59||||屏显2 · 第二电池用量横坐标
OSD2_BAT2USED_Y|0|21||||屏显2 · 第二电池用量纵坐标
OSD2_BAT2_VLT_EN||||||屏显2 · 第二电池电压显示开关
OSD2_BAT2_VLT_X|0|59||||屏显2 · 第二电池电压横坐标
OSD2_BAT2_VLT_Y|0|21||||屏显2 · 第二电池电压纵坐标
OSD2_BATTBAR_EN||||||屏显2 · 电量条显示开关
OSD2_BATTBAR_X|0|59||||屏显2 · 电量条横坐标
OSD2_BATTBAR_Y|0|21||||屏显2 · 电量条纵坐标
OSD2_BATUSED_EN||||||屏显2 · 已用容量显示开关
OSD2_BATUSED_X|0|59||||屏显2 · 已用容量横坐标
OSD2_BATUSED_Y|0|21||||屏显2 · 已用容量纵坐标
OSD2_BAT_VOLT_EN||||||屏显2 · 电压显示开关
OSD2_BAT_VOLT_X|0|59||||屏显2 · 电压横坐标
OSD2_BAT_VOLT_Y|0|21||||屏显2 · 电压纵坐标
OSD2_BTEMP_EN||||||屏显2 · 气压计温度显示开关
OSD2_BTEMP_X|0|59||||屏显2 · 气压计温度横坐标
OSD2_BTEMP_Y|0|21||||屏显2 · 气压计温度纵坐标
OSD2_CALLSIGN_EN||||||屏显2 · 呼号显示开关
OSD2_CALLSIGN_X|0|59||||屏显2 · 呼号横坐标
OSD2_CALLSIGN_Y|0|21||||屏显2 · 呼号纵坐标
OSD2_CELLVOLT_EN||||||屏显2 · 单体电压显示开关
OSD2_CELLVOLT_X|0|59||||屏显2 · 单体电压横坐标
OSD2_CELLVOLT_Y|0|21||||屏显2 · 单体电压纵坐标
OSD2_CHAN_MAX|900|2100||||屏显2 · 转发器开关屏幕最大pwm
OSD2_CHAN_MIN|900|2100||||屏显2 · 传输器开关屏幕至少Pwm
OSD2_CLIMBEFF_EN||||||屏显2 · 爬升效率显示开关
OSD2_CLIMBEFF_X|0|59||||屏显2 · 爬升效率横坐标
OSD2_CLIMBEFF_Y|0|21||||屏显2 · 爬升效率纵坐标
OSD2_CLK_EN||||||屏显2 · 时钟显示开关
OSD2_CLK_X|0|59||||屏显2 · 时钟横坐标
OSD2_CLK_Y|0|21||||屏显2 · 时钟纵坐标
OSD2_COMPASS_EN||||||屏显2 · 罗盘显示开关
OSD2_COMPASS_X|0|59||||屏显2 · 罗盘横坐标
OSD2_COMPASS_Y|0|21||||屏显2 · 罗盘纵坐标
OSD2_CRSSHAIR_EN||||||屏显2 · 准星显示开关
OSD2_CRSSHAIR_X|0|59||||屏显2 · 准星横坐标
OSD2_CRSSHAIR_Y|0|21||||屏显2 · 准星纵坐标
OSD2_CURRENT2_EN||||||屏显2 · 第二路电流显示开关
OSD2_CURRENT2_X|0|59||||屏显2 · 第二路电流横坐标
OSD2_CURRENT2_Y|0|21||||屏显2 · 第二路电流纵坐标
OSD2_CURRENT_EN||||||屏显2 · 电流显示开关
OSD2_CURRENT_X|0|59||||屏显2 · 电流横坐标
OSD2_CURRENT_Y|0|21||||屏显2 · 电流纵坐标
OSD2_DIST_EN||||||屏显2 · 距离显示开关
OSD2_DIST_X|0|59||||屏显2 · 距离横坐标
OSD2_DIST_Y|0|21||||屏显2 · 距离纵坐标
OSD2_EFF_EN||||||屏显2 · 效率显示开关
OSD2_EFF_X|0|59||||屏显2 · 效率横坐标
OSD2_EFF_Y|0|21||||屏显2 · 效率纵坐标
OSD2_ENABLE||||||屏显2 · 启用屏幕
OSD2_ESCAMPS_EN||||||屏显2 · 电调电流显示开关
OSD2_ESCAMPS_X|0|59||||屏显2 · 电调电流横坐标
OSD2_ESCAMPS_Y|0|21||||屏显2 · 电调电流纵坐标
OSD2_ESCRPM_EN||||||屏显2 · 电调转速显示开关
OSD2_ESCRPM_X|0|59||||屏显2 · 电调转速横坐标
OSD2_ESCRPM_Y|0|21||||屏显2 · 电调转速纵坐标
OSD2_ESCTEMP_EN||||||屏显2 · 电调温度显示开关
OSD2_ESCTEMP_X|0|59||||屏显2 · 电调温度横坐标
OSD2_ESCTEMP_Y|0|21||||屏显2 · 电调温度纵坐标
OSD2_ESC_IDX|0|32||||屏显2 · ESC_IDX。 爱滋
OSD2_FENCE_EN||||||屏显2 · 围栏显示开关
OSD2_FENCE_X|0|59||||屏显2 · 围栏横坐标
OSD2_FENCE_Y|0|21||||屏显2 · 围栏纵坐标
OSD2_FLTIME_EN||||||屏显2 · 飞行时间显示开关
OSD2_FLTIME_X|0|59||||屏显2 · 飞行时间横坐标
OSD2_FLTIME_Y|0|21||||屏显2 · 飞行时间纵坐标
OSD2_FLTMODE_EN||||||屏显2 · 飞行模式显示开关
OSD2_FLTMODE_X|0|59||||屏显2 · 飞行模式横坐标
OSD2_FLTMODE_Y|0|21||||屏显2 · 飞行模式纵坐标
OSD2_FONT|0|21||||屏显2 · 设置此屏幕的字体索引( 仅 MSP 显示端口 )
OSD2_GPSLAT_EN||||||屏显2 · 纬度显示开关
OSD2_GPSLAT_X|0|59||||屏显2 · 纬度横坐标
OSD2_GPSLAT_Y|0|21||||屏显2 · 纬度纵坐标
OSD2_GPSLONG_EN||||||屏显2 · 经度显示开关
OSD2_GPSLONG_X|0|59||||屏显2 · 经度横坐标
OSD2_GPSLONG_Y|0|21||||屏显2 · 经度纵坐标
OSD2_GSPEED_EN||||||屏显2 · 地速显示开关
OSD2_GSPEED_X|0|59||||屏显2 · 地速横坐标
OSD2_GSPEED_Y|0|21||||屏显2 · 地速纵坐标
OSD2_HDOP_EN||||||屏显2 · 水平精度显示开关
OSD2_HDOP_X|0|59||||屏显2 · 水平精度横坐标
OSD2_HDOP_Y|0|21||||屏显2 · 水平精度纵坐标
OSD2_HEADING_EN||||||屏显2 · 航向显示开关
OSD2_HEADING_X|0|59||||屏显2 · 航向横坐标
OSD2_HEADING_Y|0|21||||屏显2 · 航向纵坐标
OSD2_HOMEDIR_EN||||||屏显2 · 返航方向显示开关
OSD2_HOMEDIR_X|0|59||||屏显2 · 返航方向横坐标
OSD2_HOMEDIR_Y|0|21||||屏显2 · 返航方向纵坐标
OSD2_HOMEDIST_EN||||||屏显2 · 距家距离显示开关
OSD2_HOMEDIST_X|0|59||||屏显2 · 距家距离横坐标
OSD2_HOMEDIST_Y|0|21||||屏显2 · 距家距离纵坐标
OSD2_HOME_EN||||||屏显2 · 返航信息显示开关
OSD2_HOME_X|0|59||||屏显2 · 返航信息横坐标
OSD2_HOME_Y|0|21||||屏显2 · 返航信息纵坐标
OSD2_HORIZON_EN||||||屏显2 · 地平仪显示开关
OSD2_HORIZON_X|0|59||||屏显2 · 地平仪横坐标
OSD2_HORIZON_Y|0|21||||屏显2 · 地平仪纵坐标
OSD2_LINK_Q_EN||||||屏显2 · 链路质量显示开关
OSD2_LINK_Q_X|0|59||||屏显2 · 链路质量横坐标
OSD2_LINK_Q_Y|0|21||||屏显2 · 链路质量纵坐标
OSD2_MESSAGE_EN||||||屏显2 · 消息显示开关
OSD2_MESSAGE_X|0|59||||屏显2 · 消息横坐标
OSD2_MESSAGE_Y|0|21||||屏显2 · 消息纵坐标
OSD2_PITCH_EN||||||屏显2 · 俯仰显示开关
OSD2_PITCH_X|0|59||||屏显2 · 俯仰横坐标
OSD2_PITCH_Y|0|21||||屏显2 · 俯仰纵坐标
OSD2_PLUSCODE_EN||||||屏显2 · 位置编码显示开关
OSD2_PLUSCODE_X|0|59||||屏显2 · 位置编码横坐标
OSD2_PLUSCODE_Y|0|21||||屏显2 · 位置编码纵坐标
OSD2_POWER_EN||||||屏显2 · 功率显示开关
OSD2_POWER_X|0|59||||屏显2 · 功率横坐标
OSD2_POWER_Y|0|21||||屏显2 · 功率纵坐标
OSD2_RC_ANT_EN||||||屏显2 · 接收天线显示开关
OSD2_RC_ANT_X|0|59||||屏显2 · 接收天线横坐标
OSD2_RC_ANT_Y|0|21||||屏显2 · 接收天线纵坐标
OSD2_RC_LQ_EN||||||屏显2 · 遥控链路质量显示开关
OSD2_RC_LQ_X|0|59||||屏显2 · 遥控链路质量横坐标
OSD2_RC_LQ_Y|0|21||||屏显2 · 遥控链路质量纵坐标
OSD2_RC_PWR_EN||||||屏显2 · 遥控发射功率显示开关
OSD2_RC_PWR_X|0|59||||屏显2 · 遥控发射功率横坐标
OSD2_RC_PWR_Y|0|21||||屏显2 · 遥控发射功率纵坐标
OSD2_RC_SNR_EN||||||屏显2 · 信噪比显示开关
OSD2_RC_SNR_X|0|59||||屏显2 · 信噪比横坐标
OSD2_RC_SNR_Y|0|21||||屏显2 · 信噪比纵坐标
OSD2_RESTVOLT_EN||||||屏显2 · 静置电压显示开关
OSD2_RESTVOLT_X|0|59||||屏显2 · 静置电压横坐标
OSD2_RESTVOLT_Y|0|21||||屏显2 · 静置电压纵坐标
OSD2_RNGF_EN||||||屏显2 · 测距显示开关
OSD2_RNGF_X|0|59||||屏显2 · 测距横坐标
OSD2_RNGF_Y|0|21||||屏显2 · 测距纵坐标
OSD2_ROLL_EN||||||屏显2 · 横滚显示开关
OSD2_ROLL_X|0|59||||屏显2 · 横滚横坐标
OSD2_ROLL_Y|0|21||||屏显2 · 横滚纵坐标
OSD2_RPM_EN||||||屏显2 · 转速显示开关
OSD2_RPM_X|0|29||||屏显2 · 转速横坐标
OSD2_RPM_Y|0|15||||屏显2 · 转速纵坐标
OSD2_RSSIDBM_EN||||||屏显2 · 信号强度分贝显示开关
OSD2_RSSIDBM_X|0|59||||屏显2 · 信号强度分贝横坐标
OSD2_RSSIDBM_Y|0|21||||屏显2 · 信号强度分贝纵坐标
OSD2_RSSI_EN||||||屏显2 · 接收信号强度显示开关
OSD2_RSSI_X|0|59||||屏显2 · 接收信号强度横坐标
OSD2_RSSI_Y|0|21||||屏显2 · 接收信号强度纵坐标
OSD2_SATS_EN||||||屏显2 · 卫星数显示开关
OSD2_SATS_X|0|59||||屏显2 · 卫星数横坐标
OSD2_SATS_Y|0|21||||屏显2 · 卫星数纵坐标
OSD2_SIDEBARS_EN||||||屏显2 · 侧边栏显示开关
OSD2_SIDEBARS_X|0|59||||屏显2 · 侧边栏横坐标
OSD2_SIDEBARS_Y|0|21||||屏显2 · 侧边栏纵坐标
OSD2_STATS_EN||||||屏显2 · 统计显示开关
OSD2_STATS_X|0|59||||屏显2 · 统计横坐标
OSD2_STATS_Y|0|21||||屏显2 · 统计纵坐标
OSD2_TEMP_EN||||||屏显2 · 温度显示开关
OSD2_TEMP_X|0|59||||屏显2 · 温度横坐标
OSD2_TEMP_Y|0|21||||屏显2 · 温度纵坐标
OSD2_TER_HGT_EN||||||屏显2 · 离地高度显示开关
OSD2_TER_HGT_X|0|59||||屏显2 · 离地高度横坐标
OSD2_TER_HGT_Y|0|21||||屏显2 · 离地高度纵坐标
OSD2_THROTTLE_EN||||||屏显2 · 油门显示开关
OSD2_THROTTLE_X|0|59||||屏显2 · 油门横坐标
OSD2_THROTTLE_Y|0|21||||屏显2 · 油门纵坐标
OSD2_TXT_RES||||||屏显2 · 设置重叠文本解析(仅 MSP 显示端口 )
OSD2_VSPEED_EN||||||屏显2 · 垂直速度显示开关
OSD2_VSPEED_X|0|59||||屏显2 · 垂直速度横坐标
OSD2_VSPEED_Y|0|21||||屏显2 · 垂直速度纵坐标
OSD2_VTX_PWR_EN||||||屏显2 · 图传功率显示开关
OSD2_VTX_PWR_X|0|59||||屏显2 · 图传功率横坐标
OSD2_VTX_PWR_Y|0|21||||屏显2 · 图传功率纵坐标
OSD2_WAYPOINT_EN||||||屏显2 · 航点显示开关
OSD2_WAYPOINT_X|0|59||||屏显2 · 航点横坐标
OSD2_WAYPOINT_Y|0|21||||屏显2 · 航点纵坐标
OSD2_WIND_EN||||||屏显2 · 风速风向显示开关
OSD2_WIND_X|0|59||||屏显2 · 风速风向横坐标
OSD2_WIND_Y|0|21||||屏显2 · 风速风向纵坐标
OSD2_XTRACK_EN||||||屏显2 · 航迹偏差显示开关
OSD2_XTRACK_X|0|59||||屏显2 · 航迹偏差横坐标
OSD2_XTRACK_Y|0|21||||屏显2 · 航迹偏差纵坐标
OSD3_ACRVOLT_EN||||||屏显3 · 电源电压显示开关
OSD3_ACRVOLT_X|0|59||||屏显3 · 电源电压横坐标
OSD3_ACRVOLT_Y|0|21||||屏显3 · 电源电压纵坐标
OSD3_ALTITUDE_EN||||||屏显3 · 高度显示开关
OSD3_ALTITUDE_X|0|59||||屏显3 · 高度横坐标
OSD3_ALTITUDE_Y|0|21||||屏显3 · 高度纵坐标
OSD3_ARMING_EN||||||屏显3 · 解锁状态显示开关
OSD3_ARMING_X|0|59||||屏显3 · 解锁状态横坐标
OSD3_ARMING_Y|0|21||||屏显3 · 解锁状态纵坐标
OSD3_ASPD1_EN||||||屏显3 · 空速计一显示开关
OSD3_ASPD1_X|0|59||||屏显3 · 空速计一横坐标
OSD3_ASPD1_Y|0|21||||屏显3 · 空速计一纵坐标
OSD3_ASPD2_EN||||||屏显3 · 空速计二显示开关
OSD3_ASPD2_X|0|59||||屏显3 · 空速计二横坐标
OSD3_ASPD2_Y|0|21||||屏显3 · 空速计二纵坐标
OSD3_ASPEED_EN||||||屏显3 · 空速显示开关
OSD3_ASPEED_X|0|59||||屏显3 · 空速横坐标
OSD3_ASPEED_Y|0|21||||屏显3 · 空速纵坐标
OSD3_ATEMP_EN||||||屏显3 · 气温显示开关
OSD3_ATEMP_X|0|59||||屏显3 · 气温横坐标
OSD3_ATEMP_Y|0|21||||屏显3 · 气温纵坐标
OSD3_AVGCELLV_EN||||||屏显3 · 平均单体电压显示开关
OSD3_AVGCELLV_X|0|59||||屏显3 · 平均单体电压横坐标
OSD3_AVGCELLV_Y|0|21||||屏显3 · 平均单体电压纵坐标
OSD3_BAT2USED_EN||||||屏显3 · 第二电池用量显示开关
OSD3_BAT2USED_X|0|59||||屏显3 · 第二电池用量横坐标
OSD3_BAT2USED_Y|0|21||||屏显3 · 第二电池用量纵坐标
OSD3_BAT2_VLT_EN||||||屏显3 · 第二电池电压显示开关
OSD3_BAT2_VLT_X|0|59||||屏显3 · 第二电池电压横坐标
OSD3_BAT2_VLT_Y|0|21||||屏显3 · 第二电池电压纵坐标
OSD3_BATTBAR_EN||||||屏显3 · 电量条显示开关
OSD3_BATTBAR_X|0|59||||屏显3 · 电量条横坐标
OSD3_BATTBAR_Y|0|21||||屏显3 · 电量条纵坐标
OSD3_BATUSED_EN||||||屏显3 · 已用容量显示开关
OSD3_BATUSED_X|0|59||||屏显3 · 已用容量横坐标
OSD3_BATUSED_Y|0|21||||屏显3 · 已用容量纵坐标
OSD3_BAT_VOLT_EN||||||屏显3 · 电压显示开关
OSD3_BAT_VOLT_X|0|59||||屏显3 · 电压横坐标
OSD3_BAT_VOLT_Y|0|21||||屏显3 · 电压纵坐标
OSD3_BTEMP_EN||||||屏显3 · 气压计温度显示开关
OSD3_BTEMP_X|0|59||||屏显3 · 气压计温度横坐标
OSD3_BTEMP_Y|0|21||||屏显3 · 气压计温度纵坐标
OSD3_CALLSIGN_EN||||||屏显3 · 呼号显示开关
OSD3_CALLSIGN_X|0|59||||屏显3 · 呼号横坐标
OSD3_CALLSIGN_Y|0|21||||屏显3 · 呼号纵坐标
OSD3_CELLVOLT_EN||||||屏显3 · 单体电压显示开关
OSD3_CELLVOLT_X|0|59||||屏显3 · 单体电压横坐标
OSD3_CELLVOLT_Y|0|21||||屏显3 · 单体电压纵坐标
OSD3_CHAN_MAX|900|2100||||屏显3 · 转发器开关屏幕最大pwm
OSD3_CHAN_MIN|900|2100||||屏显3 · 传输器开关屏幕至少Pwm
OSD3_CLIMBEFF_EN||||||屏显3 · 爬升效率显示开关
OSD3_CLIMBEFF_X|0|59||||屏显3 · 爬升效率横坐标
OSD3_CLIMBEFF_Y|0|21||||屏显3 · 爬升效率纵坐标
OSD3_CLK_EN||||||屏显3 · 时钟显示开关
OSD3_CLK_X|0|59||||屏显3 · 时钟横坐标
OSD3_CLK_Y|0|21||||屏显3 · 时钟纵坐标
OSD3_COMPASS_EN||||||屏显3 · 罗盘显示开关
OSD3_COMPASS_X|0|59||||屏显3 · 罗盘横坐标
OSD3_COMPASS_Y|0|21||||屏显3 · 罗盘纵坐标
OSD3_CRSSHAIR_EN||||||屏显3 · 准星显示开关
OSD3_CRSSHAIR_X|0|59||||屏显3 · 准星横坐标
OSD3_CRSSHAIR_Y|0|21||||屏显3 · 准星纵坐标
OSD3_CURRENT2_EN||||||屏显3 · 第二路电流显示开关
OSD3_CURRENT2_X|0|59||||屏显3 · 第二路电流横坐标
OSD3_CURRENT2_Y|0|21||||屏显3 · 第二路电流纵坐标
OSD3_CURRENT_EN||||||屏显3 · 电流显示开关
OSD3_CURRENT_X|0|59||||屏显3 · 电流横坐标
OSD3_CURRENT_Y|0|21||||屏显3 · 电流纵坐标
OSD3_DIST_EN||||||屏显3 · 距离显示开关
OSD3_DIST_X|0|59||||屏显3 · 距离横坐标
OSD3_DIST_Y|0|21||||屏显3 · 距离纵坐标
OSD3_EFF_EN||||||屏显3 · 效率显示开关
OSD3_EFF_X|0|59||||屏显3 · 效率横坐标
OSD3_EFF_Y|0|21||||屏显3 · 效率纵坐标
OSD3_ENABLE||||||屏显3 · 启用屏幕
OSD3_ESCAMPS_EN||||||屏显3 · 电调电流显示开关
OSD3_ESCAMPS_X|0|59||||屏显3 · 电调电流横坐标
OSD3_ESCAMPS_Y|0|21||||屏显3 · 电调电流纵坐标
OSD3_ESCRPM_EN||||||屏显3 · 电调转速显示开关
OSD3_ESCRPM_X|0|59||||屏显3 · 电调转速横坐标
OSD3_ESCRPM_Y|0|21||||屏显3 · 电调转速纵坐标
OSD3_ESCTEMP_EN||||||屏显3 · 电调温度显示开关
OSD3_ESCTEMP_X|0|59||||屏显3 · 电调温度横坐标
OSD3_ESCTEMP_Y|0|21||||屏显3 · 电调温度纵坐标
OSD3_ESC_IDX|0|32||||屏显3 · ESC_IDX。 爱滋
OSD3_FENCE_EN||||||屏显3 · 围栏显示开关
OSD3_FENCE_X|0|59||||屏显3 · 围栏横坐标
OSD3_FENCE_Y|0|21||||屏显3 · 围栏纵坐标
OSD3_FLTIME_EN||||||屏显3 · 飞行时间显示开关
OSD3_FLTIME_X|0|59||||屏显3 · 飞行时间横坐标
OSD3_FLTIME_Y|0|21||||屏显3 · 飞行时间纵坐标
OSD3_FLTMODE_EN||||||屏显3 · 飞行模式显示开关
OSD3_FLTMODE_X|0|59||||屏显3 · 飞行模式横坐标
OSD3_FLTMODE_Y|0|21||||屏显3 · 飞行模式纵坐标
OSD3_FONT|0|21||||屏显3 · 设置此屏幕的字体索引( 仅 MSP 显示端口 )
OSD3_GPSLAT_EN||||||屏显3 · 纬度显示开关
OSD3_GPSLAT_X|0|59||||屏显3 · 纬度横坐标
OSD3_GPSLAT_Y|0|21||||屏显3 · 纬度纵坐标
OSD3_GPSLONG_EN||||||屏显3 · 经度显示开关
OSD3_GPSLONG_X|0|59||||屏显3 · 经度横坐标
OSD3_GPSLONG_Y|0|21||||屏显3 · 经度纵坐标
OSD3_GSPEED_EN||||||屏显3 · 地速显示开关
OSD3_GSPEED_X|0|59||||屏显3 · 地速横坐标
OSD3_GSPEED_Y|0|21||||屏显3 · 地速纵坐标
OSD3_HDOP_EN||||||屏显3 · 水平精度显示开关
OSD3_HDOP_X|0|59||||屏显3 · 水平精度横坐标
OSD3_HDOP_Y|0|21||||屏显3 · 水平精度纵坐标
OSD3_HEADING_EN||||||屏显3 · 航向显示开关
OSD3_HEADING_X|0|59||||屏显3 · 航向横坐标
OSD3_HEADING_Y|0|21||||屏显3 · 航向纵坐标
OSD3_HOMEDIR_EN||||||屏显3 · 返航方向显示开关
OSD3_HOMEDIR_X|0|59||||屏显3 · 返航方向横坐标
OSD3_HOMEDIR_Y|0|21||||屏显3 · 返航方向纵坐标
OSD3_HOMEDIST_EN||||||屏显3 · 距家距离显示开关
OSD3_HOMEDIST_X|0|59||||屏显3 · 距家距离横坐标
OSD3_HOMEDIST_Y|0|21||||屏显3 · 距家距离纵坐标
OSD3_HOME_EN||||||屏显3 · 返航信息显示开关
OSD3_HOME_X|0|59||||屏显3 · 返航信息横坐标
OSD3_HOME_Y|0|21||||屏显3 · 返航信息纵坐标
OSD3_HORIZON_EN||||||屏显3 · 地平仪显示开关
OSD3_HORIZON_X|0|59||||屏显3 · 地平仪横坐标
OSD3_HORIZON_Y|0|21||||屏显3 · 地平仪纵坐标
OSD3_LINK_Q_EN||||||屏显3 · 链路质量显示开关
OSD3_LINK_Q_X|0|59||||屏显3 · 链路质量横坐标
OSD3_LINK_Q_Y|0|21||||屏显3 · 链路质量纵坐标
OSD3_MESSAGE_EN||||||屏显3 · 消息显示开关
OSD3_MESSAGE_X|0|59||||屏显3 · 消息横坐标
OSD3_MESSAGE_Y|0|21||||屏显3 · 消息纵坐标
OSD3_PITCH_EN||||||屏显3 · 俯仰显示开关
OSD3_PITCH_X|0|59||||屏显3 · 俯仰横坐标
OSD3_PITCH_Y|0|21||||屏显3 · 俯仰纵坐标
OSD3_PLUSCODE_EN||||||屏显3 · 位置编码显示开关
OSD3_PLUSCODE_X|0|59||||屏显3 · 位置编码横坐标
OSD3_PLUSCODE_Y|0|21||||屏显3 · 位置编码纵坐标
OSD3_POWER_EN||||||屏显3 · 功率显示开关
OSD3_POWER_X|0|59||||屏显3 · 功率横坐标
OSD3_POWER_Y|0|21||||屏显3 · 功率纵坐标
OSD3_RC_ANT_EN||||||屏显3 · 接收天线显示开关
OSD3_RC_ANT_X|0|59||||屏显3 · 接收天线横坐标
OSD3_RC_ANT_Y|0|21||||屏显3 · 接收天线纵坐标
OSD3_RC_LQ_EN||||||屏显3 · 遥控链路质量显示开关
OSD3_RC_LQ_X|0|59||||屏显3 · 遥控链路质量横坐标
OSD3_RC_LQ_Y|0|21||||屏显3 · 遥控链路质量纵坐标
OSD3_RC_PWR_EN||||||屏显3 · 遥控发射功率显示开关
OSD3_RC_PWR_X|0|59||||屏显3 · 遥控发射功率横坐标
OSD3_RC_PWR_Y|0|21||||屏显3 · 遥控发射功率纵坐标
OSD3_RC_SNR_EN||||||屏显3 · 信噪比显示开关
OSD3_RC_SNR_X|0|59||||屏显3 · 信噪比横坐标
OSD3_RC_SNR_Y|0|21||||屏显3 · 信噪比纵坐标
OSD3_RESTVOLT_EN||||||屏显3 · 静置电压显示开关
OSD3_RESTVOLT_X|0|59||||屏显3 · 静置电压横坐标
OSD3_RESTVOLT_Y|0|21||||屏显3 · 静置电压纵坐标
OSD3_RNGF_EN||||||屏显3 · 测距显示开关
OSD3_RNGF_X|0|59||||屏显3 · 测距横坐标
OSD3_RNGF_Y|0|21||||屏显3 · 测距纵坐标
OSD3_ROLL_EN||||||屏显3 · 横滚显示开关
OSD3_ROLL_X|0|59||||屏显3 · 横滚横坐标
OSD3_ROLL_Y|0|21||||屏显3 · 横滚纵坐标
OSD3_RPM_EN||||||屏显3 · 转速显示开关
OSD3_RPM_X|0|29||||屏显3 · 转速横坐标
OSD3_RPM_Y|0|15||||屏显3 · 转速纵坐标
OSD3_RSSIDBM_EN||||||屏显3 · 信号强度分贝显示开关
OSD3_RSSIDBM_X|0|59||||屏显3 · 信号强度分贝横坐标
OSD3_RSSIDBM_Y|0|21||||屏显3 · 信号强度分贝纵坐标
OSD3_RSSI_EN||||||屏显3 · 接收信号强度显示开关
OSD3_RSSI_X|0|59||||屏显3 · 接收信号强度横坐标
OSD3_RSSI_Y|0|21||||屏显3 · 接收信号强度纵坐标
OSD3_SATS_EN||||||屏显3 · 卫星数显示开关
OSD3_SATS_X|0|59||||屏显3 · 卫星数横坐标
OSD3_SATS_Y|0|21||||屏显3 · 卫星数纵坐标
OSD3_SIDEBARS_EN||||||屏显3 · 侧边栏显示开关
OSD3_SIDEBARS_X|0|59||||屏显3 · 侧边栏横坐标
OSD3_SIDEBARS_Y|0|21||||屏显3 · 侧边栏纵坐标
OSD3_STATS_EN||||||屏显3 · 统计显示开关
OSD3_STATS_X|0|59||||屏显3 · 统计横坐标
OSD3_STATS_Y|0|21||||屏显3 · 统计纵坐标
OSD3_TEMP_EN||||||屏显3 · 温度显示开关
OSD3_TEMP_X|0|59||||屏显3 · 温度横坐标
OSD3_TEMP_Y|0|21||||屏显3 · 温度纵坐标
OSD3_TER_HGT_EN||||||屏显3 · 离地高度显示开关
OSD3_TER_HGT_X|0|59||||屏显3 · 离地高度横坐标
OSD3_TER_HGT_Y|0|21||||屏显3 · 离地高度纵坐标
OSD3_THROTTLE_EN||||||屏显3 · 油门显示开关
OSD3_THROTTLE_X|0|59||||屏显3 · 油门横坐标
OSD3_THROTTLE_Y|0|21||||屏显3 · 油门纵坐标
OSD3_TXT_RES||||||屏显3 · 设置重叠文本解析(仅 MSP 显示端口 )
OSD3_VSPEED_EN||||||屏显3 · 垂直速度显示开关
OSD3_VSPEED_X|0|59||||屏显3 · 垂直速度横坐标
OSD3_VSPEED_Y|0|21||||屏显3 · 垂直速度纵坐标
OSD3_VTX_PWR_EN||||||屏显3 · 图传功率显示开关
OSD3_VTX_PWR_X|0|59||||屏显3 · 图传功率横坐标
OSD3_VTX_PWR_Y|0|21||||屏显3 · 图传功率纵坐标
OSD3_WAYPOINT_EN||||||屏显3 · 航点显示开关
OSD3_WAYPOINT_X|0|59||||屏显3 · 航点横坐标
OSD3_WAYPOINT_Y|0|21||||屏显3 · 航点纵坐标
OSD3_WIND_EN||||||屏显3 · 风速风向显示开关
OSD3_WIND_X|0|59||||屏显3 · 风速风向横坐标
OSD3_WIND_Y|0|21||||屏显3 · 风速风向纵坐标
OSD3_XTRACK_EN||||||屏显3 · 航迹偏差显示开关
OSD3_XTRACK_X|0|59||||屏显3 · 航迹偏差横坐标
OSD3_XTRACK_Y|0|21||||屏显3 · 航迹偏差纵坐标
OSD4_ACRVOLT_EN||||||屏显4 · 电源电压显示开关
OSD4_ACRVOLT_X|0|59||||屏显4 · 电源电压横坐标
OSD4_ACRVOLT_Y|0|21||||屏显4 · 电源电压纵坐标
OSD4_ALTITUDE_EN||||||屏显4 · 高度显示开关
OSD4_ALTITUDE_X|0|59||||屏显4 · 高度横坐标
OSD4_ALTITUDE_Y|0|21||||屏显4 · 高度纵坐标
OSD4_ARMING_EN||||||屏显4 · 解锁状态显示开关
OSD4_ARMING_X|0|59||||屏显4 · 解锁状态横坐标
OSD4_ARMING_Y|0|21||||屏显4 · 解锁状态纵坐标
OSD4_ASPD1_EN||||||屏显4 · 空速计一显示开关
OSD4_ASPD1_X|0|59||||屏显4 · 空速计一横坐标
OSD4_ASPD1_Y|0|21||||屏显4 · 空速计一纵坐标
OSD4_ASPD2_EN||||||屏显4 · 空速计二显示开关
OSD4_ASPD2_X|0|59||||屏显4 · 空速计二横坐标
OSD4_ASPD2_Y|0|21||||屏显4 · 空速计二纵坐标
OSD4_ASPEED_EN||||||屏显4 · 空速显示开关
OSD4_ASPEED_X|0|59||||屏显4 · 空速横坐标
OSD4_ASPEED_Y|0|21||||屏显4 · 空速纵坐标
OSD4_ATEMP_EN||||||屏显4 · 气温显示开关
OSD4_ATEMP_X|0|59||||屏显4 · 气温横坐标
OSD4_ATEMP_Y|0|21||||屏显4 · 气温纵坐标
OSD4_AVGCELLV_EN||||||屏显4 · 平均单体电压显示开关
OSD4_AVGCELLV_X|0|59||||屏显4 · 平均单体电压横坐标
OSD4_AVGCELLV_Y|0|21||||屏显4 · 平均单体电压纵坐标
OSD4_BAT2USED_EN||||||屏显4 · 第二电池用量显示开关
OSD4_BAT2USED_X|0|59||||屏显4 · 第二电池用量横坐标
OSD4_BAT2USED_Y|0|21||||屏显4 · 第二电池用量纵坐标
OSD4_BAT2_VLT_EN||||||屏显4 · 第二电池电压显示开关
OSD4_BAT2_VLT_X|0|59||||屏显4 · 第二电池电压横坐标
OSD4_BAT2_VLT_Y|0|21||||屏显4 · 第二电池电压纵坐标
OSD4_BATTBAR_EN||||||屏显4 · 电量条显示开关
OSD4_BATTBAR_X|0|59||||屏显4 · 电量条横坐标
OSD4_BATTBAR_Y|0|21||||屏显4 · 电量条纵坐标
OSD4_BATUSED_EN||||||屏显4 · 已用容量显示开关
OSD4_BATUSED_X|0|59||||屏显4 · 已用容量横坐标
OSD4_BATUSED_Y|0|21||||屏显4 · 已用容量纵坐标
OSD4_BAT_VOLT_EN||||||屏显4 · 电压显示开关
OSD4_BAT_VOLT_X|0|59||||屏显4 · 电压横坐标
OSD4_BAT_VOLT_Y|0|21||||屏显4 · 电压纵坐标
OSD4_BTEMP_EN||||||屏显4 · 气压计温度显示开关
OSD4_BTEMP_X|0|59||||屏显4 · 气压计温度横坐标
OSD4_BTEMP_Y|0|21||||屏显4 · 气压计温度纵坐标
OSD4_CALLSIGN_EN||||||屏显4 · 呼号显示开关
OSD4_CALLSIGN_X|0|59||||屏显4 · 呼号横坐标
OSD4_CALLSIGN_Y|0|21||||屏显4 · 呼号纵坐标
OSD4_CELLVOLT_EN||||||屏显4 · 单体电压显示开关
OSD4_CELLVOLT_X|0|59||||屏显4 · 单体电压横坐标
OSD4_CELLVOLT_Y|0|21||||屏显4 · 单体电压纵坐标
OSD4_CHAN_MAX|900|2100||||屏显4 · 转发器开关屏幕最大pwm
OSD4_CHAN_MIN|900|2100||||屏显4 · 传输器开关屏幕至少Pwm
OSD4_CLIMBEFF_EN||||||屏显4 · 爬升效率显示开关
OSD4_CLIMBEFF_X|0|59||||屏显4 · 爬升效率横坐标
OSD4_CLIMBEFF_Y|0|21||||屏显4 · 爬升效率纵坐标
OSD4_CLK_EN||||||屏显4 · 时钟显示开关
OSD4_CLK_X|0|59||||屏显4 · 时钟横坐标
OSD4_CLK_Y|0|21||||屏显4 · 时钟纵坐标
OSD4_COMPASS_EN||||||屏显4 · 罗盘显示开关
OSD4_COMPASS_X|0|59||||屏显4 · 罗盘横坐标
OSD4_COMPASS_Y|0|21||||屏显4 · 罗盘纵坐标
OSD4_CRSSHAIR_EN||||||屏显4 · 准星显示开关
OSD4_CRSSHAIR_X|0|59||||屏显4 · 准星横坐标
OSD4_CRSSHAIR_Y|0|21||||屏显4 · 准星纵坐标
OSD4_CURRENT2_EN||||||屏显4 · 第二路电流显示开关
OSD4_CURRENT2_X|0|59||||屏显4 · 第二路电流横坐标
OSD4_CURRENT2_Y|0|21||||屏显4 · 第二路电流纵坐标
OSD4_CURRENT_EN||||||屏显4 · 电流显示开关
OSD4_CURRENT_X|0|59||||屏显4 · 电流横坐标
OSD4_CURRENT_Y|0|21||||屏显4 · 电流纵坐标
OSD4_DIST_EN||||||屏显4 · 距离显示开关
OSD4_DIST_X|0|59||||屏显4 · 距离横坐标
OSD4_DIST_Y|0|21||||屏显4 · 距离纵坐标
OSD4_EFF_EN||||||屏显4 · 效率显示开关
OSD4_EFF_X|0|59||||屏显4 · 效率横坐标
OSD4_EFF_Y|0|21||||屏显4 · 效率纵坐标
OSD4_ENABLE||||||屏显4 · 启用屏幕
OSD4_ESCAMPS_EN||||||屏显4 · 电调电流显示开关
OSD4_ESCAMPS_X|0|59||||屏显4 · 电调电流横坐标
OSD4_ESCAMPS_Y|0|21||||屏显4 · 电调电流纵坐标
OSD4_ESCRPM_EN||||||屏显4 · 电调转速显示开关
OSD4_ESCRPM_X|0|59||||屏显4 · 电调转速横坐标
OSD4_ESCRPM_Y|0|21||||屏显4 · 电调转速纵坐标
OSD4_ESCTEMP_EN||||||屏显4 · 电调温度显示开关
OSD4_ESCTEMP_X|0|59||||屏显4 · 电调温度横坐标
OSD4_ESCTEMP_Y|0|21||||屏显4 · 电调温度纵坐标
OSD4_ESC_IDX|0|32||||屏显4 · ESC_IDX。 爱滋
OSD4_FENCE_EN||||||屏显4 · 围栏显示开关
OSD4_FENCE_X|0|59||||屏显4 · 围栏横坐标
OSD4_FENCE_Y|0|21||||屏显4 · 围栏纵坐标
OSD4_FLTIME_EN||||||屏显4 · 飞行时间显示开关
OSD4_FLTIME_X|0|59||||屏显4 · 飞行时间横坐标
OSD4_FLTIME_Y|0|21||||屏显4 · 飞行时间纵坐标
OSD4_FLTMODE_EN||||||屏显4 · 飞行模式显示开关
OSD4_FLTMODE_X|0|59||||屏显4 · 飞行模式横坐标
OSD4_FLTMODE_Y|0|21||||屏显4 · 飞行模式纵坐标
OSD4_FONT|0|21||||屏显4 · 设置此屏幕的字体索引( 仅 MSP 显示端口 )
OSD4_GPSLAT_EN||||||屏显4 · 纬度显示开关
OSD4_GPSLAT_X|0|59||||屏显4 · 纬度横坐标
OSD4_GPSLAT_Y|0|21||||屏显4 · 纬度纵坐标
OSD4_GPSLONG_EN||||||屏显4 · 经度显示开关
OSD4_GPSLONG_X|0|59||||屏显4 · 经度横坐标
OSD4_GPSLONG_Y|0|21||||屏显4 · 经度纵坐标
OSD4_GSPEED_EN||||||屏显4 · 地速显示开关
OSD4_GSPEED_X|0|59||||屏显4 · 地速横坐标
OSD4_GSPEED_Y|0|21||||屏显4 · 地速纵坐标
OSD4_HDOP_EN||||||屏显4 · 水平精度显示开关
OSD4_HDOP_X|0|59||||屏显4 · 水平精度横坐标
OSD4_HDOP_Y|0|21||||屏显4 · 水平精度纵坐标
OSD4_HEADING_EN||||||屏显4 · 航向显示开关
OSD4_HEADING_X|0|59||||屏显4 · 航向横坐标
OSD4_HEADING_Y|0|21||||屏显4 · 航向纵坐标
OSD4_HOMEDIR_EN||||||屏显4 · 返航方向显示开关
OSD4_HOMEDIR_X|0|59||||屏显4 · 返航方向横坐标
OSD4_HOMEDIR_Y|0|21||||屏显4 · 返航方向纵坐标
OSD4_HOMEDIST_EN||||||屏显4 · 距家距离显示开关
OSD4_HOMEDIST_X|0|59||||屏显4 · 距家距离横坐标
OSD4_HOMEDIST_Y|0|21||||屏显4 · 距家距离纵坐标
OSD4_HOME_EN||||||屏显4 · 返航信息显示开关
OSD4_HOME_X|0|59||||屏显4 · 返航信息横坐标
OSD4_HOME_Y|0|21||||屏显4 · 返航信息纵坐标
OSD4_HORIZON_EN||||||屏显4 · 地平仪显示开关
OSD4_HORIZON_X|0|59||||屏显4 · 地平仪横坐标
OSD4_HORIZON_Y|0|21||||屏显4 · 地平仪纵坐标
OSD4_LINK_Q_EN||||||屏显4 · 链路质量显示开关
OSD4_LINK_Q_X|0|59||||屏显4 · 链路质量横坐标
OSD4_LINK_Q_Y|0|21||||屏显4 · 链路质量纵坐标
OSD4_MESSAGE_EN||||||屏显4 · 消息显示开关
OSD4_MESSAGE_X|0|59||||屏显4 · 消息横坐标
OSD4_MESSAGE_Y|0|21||||屏显4 · 消息纵坐标
OSD4_PITCH_EN||||||屏显4 · 俯仰显示开关
OSD4_PITCH_X|0|59||||屏显4 · 俯仰横坐标
OSD4_PITCH_Y|0|21||||屏显4 · 俯仰纵坐标
OSD4_PLUSCODE_EN||||||屏显4 · 位置编码显示开关
OSD4_PLUSCODE_X|0|59||||屏显4 · 位置编码横坐标
OSD4_PLUSCODE_Y|0|21||||屏显4 · 位置编码纵坐标
OSD4_POWER_EN||||||屏显4 · 功率显示开关
OSD4_POWER_X|0|59||||屏显4 · 功率横坐标
OSD4_POWER_Y|0|21||||屏显4 · 功率纵坐标
OSD4_RC_ANT_EN||||||屏显4 · 接收天线显示开关
OSD4_RC_ANT_X|0|59||||屏显4 · 接收天线横坐标
OSD4_RC_ANT_Y|0|21||||屏显4 · 接收天线纵坐标
OSD4_RC_LQ_EN||||||屏显4 · 遥控链路质量显示开关
OSD4_RC_LQ_X|0|59||||屏显4 · 遥控链路质量横坐标
OSD4_RC_LQ_Y|0|21||||屏显4 · 遥控链路质量纵坐标
OSD4_RC_PWR_EN||||||屏显4 · 遥控发射功率显示开关
OSD4_RC_PWR_X|0|59||||屏显4 · 遥控发射功率横坐标
OSD4_RC_PWR_Y|0|21||||屏显4 · 遥控发射功率纵坐标
OSD4_RC_SNR_EN||||||屏显4 · 信噪比显示开关
OSD4_RC_SNR_X|0|59||||屏显4 · 信噪比横坐标
OSD4_RC_SNR_Y|0|21||||屏显4 · 信噪比纵坐标
OSD4_RESTVOLT_EN||||||屏显4 · 静置电压显示开关
OSD4_RESTVOLT_X|0|59||||屏显4 · 静置电压横坐标
OSD4_RESTVOLT_Y|0|21||||屏显4 · 静置电压纵坐标
OSD4_RNGF_EN||||||屏显4 · 测距显示开关
OSD4_RNGF_X|0|59||||屏显4 · 测距横坐标
OSD4_RNGF_Y|0|21||||屏显4 · 测距纵坐标
OSD4_ROLL_EN||||||屏显4 · 横滚显示开关
OSD4_ROLL_X|0|59||||屏显4 · 横滚横坐标
OSD4_ROLL_Y|0|21||||屏显4 · 横滚纵坐标
OSD4_RPM_EN||||||屏显4 · 转速显示开关
OSD4_RPM_X|0|29||||屏显4 · 转速横坐标
OSD4_RPM_Y|0|15||||屏显4 · 转速纵坐标
OSD4_RSSIDBM_EN||||||屏显4 · 信号强度分贝显示开关
OSD4_RSSIDBM_X|0|59||||屏显4 · 信号强度分贝横坐标
OSD4_RSSIDBM_Y|0|21||||屏显4 · 信号强度分贝纵坐标
OSD4_RSSI_EN||||||屏显4 · 接收信号强度显示开关
OSD4_RSSI_X|0|59||||屏显4 · 接收信号强度横坐标
OSD4_RSSI_Y|0|21||||屏显4 · 接收信号强度纵坐标
OSD4_SATS_EN||||||屏显4 · 卫星数显示开关
OSD4_SATS_X|0|59||||屏显4 · 卫星数横坐标
OSD4_SATS_Y|0|21||||屏显4 · 卫星数纵坐标
OSD4_SIDEBARS_EN||||||屏显4 · 侧边栏显示开关
OSD4_SIDEBARS_X|0|59||||屏显4 · 侧边栏横坐标
OSD4_SIDEBARS_Y|0|21||||屏显4 · 侧边栏纵坐标
OSD4_STATS_EN||||||屏显4 · 统计显示开关
OSD4_STATS_X|0|59||||屏显4 · 统计横坐标
OSD4_STATS_Y|0|21||||屏显4 · 统计纵坐标
OSD4_TEMP_EN||||||屏显4 · 温度显示开关
OSD4_TEMP_X|0|59||||屏显4 · 温度横坐标
OSD4_TEMP_Y|0|21||||屏显4 · 温度纵坐标
OSD4_TER_HGT_EN||||||屏显4 · 离地高度显示开关
OSD4_TER_HGT_X|0|59||||屏显4 · 离地高度横坐标
OSD4_TER_HGT_Y|0|21||||屏显4 · 离地高度纵坐标
OSD4_THROTTLE_EN||||||屏显4 · 油门显示开关
OSD4_THROTTLE_X|0|59||||屏显4 · 油门横坐标
OSD4_THROTTLE_Y|0|21||||屏显4 · 油门纵坐标
OSD4_TXT_RES||||||屏显4 · 设置重叠文本解析(仅 MSP 显示端口 )
OSD4_VSPEED_EN||||||屏显4 · 垂直速度显示开关
OSD4_VSPEED_X|0|59||||屏显4 · 垂直速度横坐标
OSD4_VSPEED_Y|0|21||||屏显4 · 垂直速度纵坐标
OSD4_VTX_PWR_EN||||||屏显4 · 图传功率显示开关
OSD4_VTX_PWR_X|0|59||||屏显4 · 图传功率横坐标
OSD4_VTX_PWR_Y|0|21||||屏显4 · 图传功率纵坐标
OSD4_WAYPOINT_EN||||||屏显4 · 航点显示开关
OSD4_WAYPOINT_X|0|59||||屏显4 · 航点横坐标
OSD4_WAYPOINT_Y|0|21||||屏显4 · 航点纵坐标
OSD4_WIND_EN||||||屏显4 · 风速风向显示开关
OSD4_WIND_X|0|59||||屏显4 · 风速风向横坐标
OSD4_WIND_Y|0|21||||屏显4 · 风速风向纵坐标
OSD4_XTRACK_EN||||||屏显4 · 航迹偏差显示开关
OSD4_XTRACK_X|0|59||||屏显4 · 航迹偏差横坐标
OSD4_XTRACK_Y|0|21||||屏显4 · 航迹偏差纵坐标
OSD5_CHAN_MAX|900|2100||||屏显5 · 转发器开关屏幕最大pwm
OSD5_CHAN_MIN|900|2100||||屏显5 · 传输器开关屏幕至少Pwm
OSD5_ENABLE||||||屏显5 · 启用屏幕
OSD5_PARAM1_EN||||||屏显5 · PARAM1显示开关
OSD5_PARAM1_GRP||||||屏显5 · 参数组
OSD5_PARAM1_IDX||||||屏显5 · 参数指数
OSD5_PARAM1_INCR||||||屏显5 · 参数增量
OSD5_PARAM1_KEY||||||屏显5 · 参数键
OSD5_PARAM1_MAX||||||屏显5 · 参数最大值
OSD5_PARAM1_MIN||||||屏显5 · 最低参数
OSD5_PARAM1_TYPE||||||屏显5 · 参数类型
OSD5_PARAM1_X|0|29||||屏显5 · PARAM1横坐标
OSD5_PARAM1_Y|0|15||||屏显5 · PARAM1纵坐标
OSD5_PARAM2_EN||||||屏显5 · PARAM2显示开关
OSD5_PARAM2_GRP||||||屏显5 · 参数组
OSD5_PARAM2_IDX||||||屏显5 · 参数指数
OSD5_PARAM2_INCR||||||屏显5 · 参数增量
OSD5_PARAM2_KEY||||||屏显5 · 参数键
OSD5_PARAM2_MAX||||||屏显5 · 参数最大值
OSD5_PARAM2_MIN||||||屏显5 · 最低参数
OSD5_PARAM2_TYPE||||||屏显5 · 参数类型
OSD5_PARAM2_X|0|29||||屏显5 · PARAM2横坐标
OSD5_PARAM2_Y|0|15||||屏显5 · PARAM2纵坐标
OSD5_PARAM3_EN||||||屏显5 · PARAM3显示开关
OSD5_PARAM3_GRP||||||屏显5 · 参数组
OSD5_PARAM3_IDX||||||屏显5 · 参数指数
OSD5_PARAM3_INCR||||||屏显5 · 参数增量
OSD5_PARAM3_KEY||||||屏显5 · 参数键
OSD5_PARAM3_MAX||||||屏显5 · 参数最大值
OSD5_PARAM3_MIN||||||屏显5 · 最低参数
OSD5_PARAM3_TYPE||||||屏显5 · 参数类型
OSD5_PARAM3_X|0|29||||屏显5 · PARAM3横坐标
OSD5_PARAM3_Y|0|15||||屏显5 · PARAM3纵坐标
OSD5_PARAM4_EN||||||屏显5 · PARAM4显示开关
OSD5_PARAM4_GRP||||||屏显5 · 参数组
OSD5_PARAM4_IDX||||||屏显5 · 参数指数
OSD5_PARAM4_INCR||||||屏显5 · 参数增量
OSD5_PARAM4_KEY||||||屏显5 · 参数键
OSD5_PARAM4_MAX||||||屏显5 · 参数最大值
OSD5_PARAM4_MIN||||||屏显5 · 最低参数
OSD5_PARAM4_TYPE||||||屏显5 · 参数类型
OSD5_PARAM4_X|0|29||||屏显5 · PARAM4横坐标
OSD5_PARAM4_Y|0|15||||屏显5 · PARAM4纵坐标
OSD5_PARAM5_EN||||||屏显5 · PARAM5显示开关
OSD5_PARAM5_GRP||||||屏显5 · 参数组
OSD5_PARAM5_IDX||||||屏显5 · 参数指数
OSD5_PARAM5_INCR||||||屏显5 · 参数增量
OSD5_PARAM5_KEY||||||屏显5 · 参数键
OSD5_PARAM5_MAX||||||屏显5 · 参数最大值
OSD5_PARAM5_MIN||||||屏显5 · 最低参数
OSD5_PARAM5_TYPE||||||屏显5 · 参数类型
OSD5_PARAM5_X|0|29||||屏显5 · PARAM5横坐标
OSD5_PARAM5_Y|0|15||||屏显5 · PARAM5纵坐标
OSD5_PARAM6_EN||||||屏显5 · PARAM6显示开关
OSD5_PARAM6_GRP||||||屏显5 · 参数组
OSD5_PARAM6_IDX||||||屏显5 · 参数指数
OSD5_PARAM6_INCR||||||屏显5 · 参数增量
OSD5_PARAM6_KEY||||||屏显5 · 参数键
OSD5_PARAM6_MAX||||||屏显5 · 参数最大值
OSD5_PARAM6_MIN||||||屏显5 · 最低参数
OSD5_PARAM6_TYPE||||||屏显5 · 参数类型
OSD5_PARAM6_X|0|29||||屏显5 · PARAM6横坐标
OSD5_PARAM6_Y|0|15||||屏显5 · PARAM6纵坐标
OSD5_PARAM7_EN||||||屏显5 · PARAM7显示开关
OSD5_PARAM7_GRP||||||屏显5 · 参数组
OSD5_PARAM7_IDX||||||屏显5 · 参数指数
OSD5_PARAM7_INCR||||||屏显5 · 参数增量
OSD5_PARAM7_KEY||||||屏显5 · 参数键
OSD5_PARAM7_MAX||||||屏显5 · 参数最大值
OSD5_PARAM7_MIN||||||屏显5 · 最低参数
OSD5_PARAM7_TYPE||||||屏显5 · 参数类型
OSD5_PARAM7_X|0|29||||屏显5 · PARAM7横坐标
OSD5_PARAM7_Y|0|15||||屏显5 · PARAM7纵坐标
OSD5_PARAM8_EN||||||屏显5 · PARAM8显示开关
OSD5_PARAM8_GRP||||||屏显5 · 参数组
OSD5_PARAM8_IDX||||||屏显5 · 参数指数
OSD5_PARAM8_INCR||||||屏显5 · 参数增量
OSD5_PARAM8_KEY||||||屏显5 · 参数键
OSD5_PARAM8_MAX||||||屏显5 · 参数最大值
OSD5_PARAM8_MIN||||||屏显5 · 最低参数
OSD5_PARAM8_TYPE||||||屏显5 · 参数类型
OSD5_PARAM8_X|0|29||||屏显5 · PARAM8横坐标
OSD5_PARAM8_Y|0|15||||屏显5 · PARAM8纵坐标
OSD5_PARAM9_EN||||||屏显5 · PARAM9显示开关
OSD5_PARAM9_GRP||||||屏显5 · 参数组
OSD5_PARAM9_IDX||||||屏显5 · 参数指数
OSD5_PARAM9_INCR||||||屏显5 · 参数增量
OSD5_PARAM9_KEY||||||屏显5 · 参数键
OSD5_PARAM9_MAX||||||屏显5 · 参数最大值
OSD5_PARAM9_MIN||||||屏显5 · 最低参数
OSD5_PARAM9_TYPE||||||屏显5 · 参数类型
OSD5_PARAM9_X|0|29||||屏显5 · PARAM9横坐标
OSD5_PARAM9_Y|0|15||||屏显5 · PARAM9纵坐标
OSD5_SAVE_X|0|25||||屏显5 · SAVE横坐标
OSD5_SAVE_Y|0|15||||屏显5 · SAVE纵坐标
OSD6_CHAN_MAX|900|2100||||屏显6 · 转发器开关屏幕最大pwm
OSD6_CHAN_MIN|900|2100||||屏显6 · 传输器开关屏幕至少Pwm
OSD6_ENABLE||||||屏显6 · 启用屏幕
OSD6_PARAM1_EN||||||屏显6 · PARAM1显示开关
OSD6_PARAM1_GRP||||||屏显6 · 参数组
OSD6_PARAM1_IDX||||||屏显6 · 参数指数
OSD6_PARAM1_INCR||||||屏显6 · 参数增量
OSD6_PARAM1_KEY||||||屏显6 · 参数键
OSD6_PARAM1_MAX||||||屏显6 · 参数最大值
OSD6_PARAM1_MIN||||||屏显6 · 最低参数
OSD6_PARAM1_TYPE||||||屏显6 · 参数类型
OSD6_PARAM1_X|0|29||||屏显6 · PARAM1横坐标
OSD6_PARAM1_Y|0|15||||屏显6 · PARAM1纵坐标
OSD6_PARAM2_EN||||||屏显6 · PARAM2显示开关
OSD6_PARAM2_GRP||||||屏显6 · 参数组
OSD6_PARAM2_IDX||||||屏显6 · 参数指数
OSD6_PARAM2_INCR||||||屏显6 · 参数增量
OSD6_PARAM2_KEY||||||屏显6 · 参数键
OSD6_PARAM2_MAX||||||屏显6 · 参数最大值
OSD6_PARAM2_MIN||||||屏显6 · 最低参数
OSD6_PARAM2_TYPE||||||屏显6 · 参数类型
OSD6_PARAM2_X|0|29||||屏显6 · PARAM2横坐标
OSD6_PARAM2_Y|0|15||||屏显6 · PARAM2纵坐标
OSD6_PARAM3_EN||||||屏显6 · PARAM3显示开关
OSD6_PARAM3_GRP||||||屏显6 · 参数组
OSD6_PARAM3_IDX||||||屏显6 · 参数指数
OSD6_PARAM3_INCR||||||屏显6 · 参数增量
OSD6_PARAM3_KEY||||||屏显6 · 参数键
OSD6_PARAM3_MAX||||||屏显6 · 参数最大值
OSD6_PARAM3_MIN||||||屏显6 · 最低参数
OSD6_PARAM3_TYPE||||||屏显6 · 参数类型
OSD6_PARAM3_X|0|29||||屏显6 · PARAM3横坐标
OSD6_PARAM3_Y|0|15||||屏显6 · PARAM3纵坐标
OSD6_PARAM4_EN||||||屏显6 · PARAM4显示开关
OSD6_PARAM4_GRP||||||屏显6 · 参数组
OSD6_PARAM4_IDX||||||屏显6 · 参数指数
OSD6_PARAM4_INCR||||||屏显6 · 参数增量
OSD6_PARAM4_KEY||||||屏显6 · 参数键
OSD6_PARAM4_MAX||||||屏显6 · 参数最大值
OSD6_PARAM4_MIN||||||屏显6 · 最低参数
OSD6_PARAM4_TYPE||||||屏显6 · 参数类型
OSD6_PARAM4_X|0|29||||屏显6 · PARAM4横坐标
OSD6_PARAM4_Y|0|15||||屏显6 · PARAM4纵坐标
OSD6_PARAM5_EN||||||屏显6 · PARAM5显示开关
OSD6_PARAM5_GRP||||||屏显6 · 参数组
OSD6_PARAM5_IDX||||||屏显6 · 参数指数
OSD6_PARAM5_INCR||||||屏显6 · 参数增量
OSD6_PARAM5_KEY||||||屏显6 · 参数键
OSD6_PARAM5_MAX||||||屏显6 · 参数最大值
OSD6_PARAM5_MIN||||||屏显6 · 最低参数
OSD6_PARAM5_TYPE||||||屏显6 · 参数类型
OSD6_PARAM5_X|0|29||||屏显6 · PARAM5横坐标
OSD6_PARAM5_Y|0|15||||屏显6 · PARAM5纵坐标
OSD6_PARAM6_EN||||||屏显6 · PARAM6显示开关
OSD6_PARAM6_GRP||||||屏显6 · 参数组
OSD6_PARAM6_IDX||||||屏显6 · 参数指数
OSD6_PARAM6_INCR||||||屏显6 · 参数增量
OSD6_PARAM6_KEY||||||屏显6 · 参数键
OSD6_PARAM6_MAX||||||屏显6 · 参数最大值
OSD6_PARAM6_MIN||||||屏显6 · 最低参数
OSD6_PARAM6_TYPE||||||屏显6 · 参数类型
OSD6_PARAM6_X|0|29||||屏显6 · PARAM6横坐标
OSD6_PARAM6_Y|0|15||||屏显6 · PARAM6纵坐标
OSD6_PARAM7_EN||||||屏显6 · PARAM7显示开关
OSD6_PARAM7_GRP||||||屏显6 · 参数组
OSD6_PARAM7_IDX||||||屏显6 · 参数指数
OSD6_PARAM7_INCR||||||屏显6 · 参数增量
OSD6_PARAM7_KEY||||||屏显6 · 参数键
OSD6_PARAM7_MAX||||||屏显6 · 参数最大值
OSD6_PARAM7_MIN||||||屏显6 · 最低参数
OSD6_PARAM7_TYPE||||||屏显6 · 参数类型
OSD6_PARAM7_X|0|29||||屏显6 · PARAM7横坐标
OSD6_PARAM7_Y|0|15||||屏显6 · PARAM7纵坐标
OSD6_PARAM8_EN||||||屏显6 · PARAM8显示开关
OSD6_PARAM8_GRP||||||屏显6 · 参数组
OSD6_PARAM8_IDX||||||屏显6 · 参数指数
OSD6_PARAM8_INCR||||||屏显6 · 参数增量
OSD6_PARAM8_KEY||||||屏显6 · 参数键
OSD6_PARAM8_MAX||||||屏显6 · 参数最大值
OSD6_PARAM8_MIN||||||屏显6 · 最低参数
OSD6_PARAM8_TYPE||||||屏显6 · 参数类型
OSD6_PARAM8_X|0|29||||屏显6 · PARAM8横坐标
OSD6_PARAM8_Y|0|15||||屏显6 · PARAM8纵坐标
OSD6_PARAM9_EN||||||屏显6 · PARAM9显示开关
OSD6_PARAM9_GRP||||||屏显6 · 参数组
OSD6_PARAM9_IDX||||||屏显6 · 参数指数
OSD6_PARAM9_INCR||||||屏显6 · 参数增量
OSD6_PARAM9_KEY||||||屏显6 · 参数键
OSD6_PARAM9_MAX||||||屏显6 · 参数最大值
OSD6_PARAM9_MIN||||||屏显6 · 最低参数
OSD6_PARAM9_TYPE||||||屏显6 · 参数类型
OSD6_PARAM9_X|0|29||||屏显6 · PARAM9横坐标
OSD6_PARAM9_Y|0|15||||屏显6 · PARAM9纵坐标
OSD6_SAVE_X|0|25||||屏显6 · SAVE横坐标
OSD6_SAVE_Y|0|15||||屏显6 · SAVE纵坐标
OSD_ARM_SCR|0|4||||屏显 · 手臂屏幕
OSD_BTN_DELAY|0|3000||||屏显 · 按钮延迟
OSD_CELL_COUNT||||||屏显 · 电池细胞计数
OSD_CHAN||||||屏显 · 屏幕开关发射频道
OSD_DSARM_SCR|0|4||||屏显 · 解除屏幕
OSD_FONT|||||B|屏显 · OSDFont 号 收到
OSD_FS_SCR|0|4||||屏显 · 安全屏蔽
OSD_H_OFFSET|0|63|||B|屏显 · OSD 水平偏移
OSD_MSG_TIME|1|20||||屏显 · 信件显示持续时间以秒计
OSD_OPTIONS||||||屏显 · OSD选项
OSD_SB_H_OFS|0|20||||屏显 · 侧边栏水平偏移
OSD_SB_V_EXT|0|10||||屏显 · 侧边栏垂直扩展
OSD_SW_METHOD||||||屏显 · 屏幕开关法
OSD_TYPE|||||B|屏显 · OSD类型
OSD_TYPE2|||||B|屏显 · OSD类型2
OSD_UNITS||||||屏显 · 显示单位
OSD_V_OFFSET|0|31|||B|屏显 · OSD 垂直冲抵
OSD_W_ACRVOLT|0|100||||屏显 · AVG 恢复电压细胞警告级别
OSD_W_AVGCELLV|0|100||||屏显 · AVGCELLV 警告级别
OSD_W_BATVOLT|0|100||||屏显 · 最佳技术试验警告级别
OSD_W_LQ|0|100||||屏显 · RC 链接质量警告级别(百分比)
OSD_W_NSAT|1|30||||屏显 · NSAT警告级别
OSD_W_RESTVOLT|0|100||||屏显 · RESTVOLT警告级别
OSD_W_RSSI|-128|100||||屏显 · RSSI 警告级别( 单位:% )
OSD_W_SNR|-20|10||||屏显 · RC链接 RSNR 警告级别(百分比)
OSD_W_TERR|-1|3000||meters||屏显 · 地面警报级别
PHLD_BRAKE_ANGLE|2000|4500||centidegrees||最大速度的波斯拉动角度
PHLD_BRAKE_RATE|4|12||degrees per second||保单制动率
PILOT_ACCEL_Z|50|500||centimeters per square second||试验垂直加速
PILOT_SPEED_DN|0|500||centimeters per second||实验最高垂直速度下降
PILOT_SPEED_UP|50|500||centimeters per second||实验最大垂直速度上升
PILOT_THR_BHV||||||喉管行为
PILOT_THR_FILT|0|10||hertz||油门滤波截止频率
PILOT_TKOFF_ALT|0.0|1000.0||centimeters||手动起飞目标高度
PILOT_Y_EXPO|-0.5|1.0||||飞行员控制了雅乌探索
PILOT_Y_RATE|1|360||degrees per second||飞行员控制斜线率
PILOT_Y_RATE_TC|0|1||seconds||实验 yaw 控制率控制输入时间常数
PLDP_DELAY|0|120||seconds||有效载荷 地点攀登延迟
PLDP_RNG_MAX|0|100||meters||最高射程发现高度
PLDP_SPEED_DN|0|5||meters per second||有效载荷 地点 体面的速度
PLDP_THRESH|0.5|0.9||||有效载荷率 地点推进率门槛值
PLND_ACC_P_NSE|0.5|5||||卡尔曼过滤加速度计噪音
PLND_ALT_MAX|0|50||meters||重试前置最大等值
PLND_ALT_MIN|0|5||meters||重试的预产期和最小允许量
PLND_BUS||||||感应器巴士
PLND_CAM_POS_X|-5|5||meters||横向分量
PLND_CAM_POS_Y|-5|5||meters||Y号摄像机位置偏移
PLND_CAM_POS_Z|-5|5||meters||摄像头Z 位置
PLND_ENABLED||||||精确土地启用/残疾
PLND_EST_TYPE||||||精密地压模拟器类型
PLND_LAG|0.02|0.250||seconds|B|精确着陆感应器时滞
PLND_LAND_OFS_X|-20|20||centimeters||转期土地冲抵
PLND_LAND_OFS_Y|-20|20||centimeters||土地折合右转
PLND_OPTIONS||||||精准着陆附加选项
PLND_ORIENT|||||B|摄影师方向
PLND_RET_BEHAVE||||||预科和再演练行为
PLND_RET_MAX|0|10||||着陆失败时退休人数最多
PLND_STRICT||||||严格前行
PLND_TIMEOUT|0|20||seconds||预选和重新测试超时
PLND_TYPE||||||精密型土地
PLND_XY_DIST_MAX|0|10||meters||精确着陆 目标在下降前到达最大距离
PLND_YAW_ALIGN|0|36000||centidegrees||精准降落偏航对准角
PRX1_ADDR|0|127||||避障1 · 传感器的公交车地址
PRX1_IGN_ANG1|0|360||degrees||避障1 · 近距离传感器忽略角度1
PRX1_IGN_ANG2|0|360||degrees||避障1 · 近距离传感器忽略角度2
PRX1_IGN_ANG3|0|360||degrees||避障1 · 近距离传感器忽略角度3
PRX1_IGN_ANG4|0|360||degrees||避障1 · 近距离感应器忽略角度4
PRX1_IGN_WID1|0|127||degrees||避障1 · 近距离感应器忽略宽度 1
PRX1_IGN_WID2|0|127||degrees||避障1 · 近距离感应器忽略宽度2
PRX1_IGN_WID3|0|127||degrees||避障1 · 近距离感应器忽略宽度3
PRX1_IGN_WID4|0|127||degrees||避障1 · 近距离传感器忽略宽度 4
PRX1_MAX|0|500||meters||避障1 · 接近最大范围
PRX1_MIN|0|500||meters||避障1 · 接近度最低幅度
PRX1_ORIENT||||||避障1 · 近距离感应器定向
PRX1_RECV_ID|0|65535||||避障1 · 能够收到身份证
PRX1_TYPE|||||B|避障1 · 近似型号
PRX1_YAW_CORR|-180|180||degrees||避障传感器1偏航修正
PRX2_ADDR|0|127||||避障2 · 传感器的公交车地址
PRX2_IGN_ANG1|0|360||degrees||避障2 · 近距离传感器忽略角度1
PRX2_IGN_ANG2|0|360||degrees||避障2 · 近距离传感器忽略角度2
PRX2_IGN_ANG3|0|360||degrees||避障2 · 近距离传感器忽略角度3
PRX2_IGN_ANG4|0|360||degrees||避障2 · 近距离感应器忽略角度4
PRX2_IGN_WID1|0|127||degrees||避障2 · 近距离感应器忽略宽度 1
PRX2_IGN_WID2|0|127||degrees||避障2 · 近距离感应器忽略宽度2
PRX2_IGN_WID3|0|127||degrees||避障2 · 近距离感应器忽略宽度3
PRX2_IGN_WID4|0|127||degrees||避障2 · 近距离传感器忽略宽度 4
PRX2_MAX|0|500||meters||避障2 · 接近最大范围
PRX2_MIN|0|500||meters||避障2 · 接近度最低幅度
PRX2_ORIENT||||||避障2 · 近距离感应器定向
PRX2_RECV_ID|0|65535||||避障2 · 能够收到身份证
PRX2_TYPE|||||B|避障2 · 近似型号
PRX2_YAW_CORR|-180|180||degrees||避障传感器2偏航修正
PRX3_ADDR|0|127||||避障3 · 传感器的公交车地址
PRX3_IGN_ANG1|0|360||degrees||避障3 · 近距离传感器忽略角度1
PRX3_IGN_ANG2|0|360||degrees||避障3 · 近距离传感器忽略角度2
PRX3_IGN_ANG3|0|360||degrees||避障3 · 近距离传感器忽略角度3
PRX3_IGN_ANG4|0|360||degrees||避障3 · 近距离感应器忽略角度4
PRX3_IGN_WID1|0|127||degrees||避障3 · 近距离感应器忽略宽度 1
PRX3_IGN_WID2|0|127||degrees||避障3 · 近距离感应器忽略宽度2
PRX3_IGN_WID3|0|127||degrees||避障3 · 近距离感应器忽略宽度3
PRX3_IGN_WID4|0|127||degrees||避障3 · 近距离传感器忽略宽度 4
PRX3_MAX|0|500||meters||避障3 · 接近最大范围
PRX3_MIN|0|500||meters||避障3 · 接近度最低幅度
PRX3_ORIENT||||||避障3 · 近距离感应器定向
PRX3_RECV_ID|0|65535||||避障3 · 能够收到身份证
PRX3_TYPE|||||B|避障3 · 近似型号
PRX3_YAW_CORR|-180|180||degrees||避障传感器3偏航修正
PRX4_ADDR|0|127||||避障4 · 传感器的公交车地址
PRX4_IGN_ANG1|0|360||degrees||避障4 · 近距离传感器忽略角度1
PRX4_IGN_ANG2|0|360||degrees||避障4 · 近距离传感器忽略角度2
PRX4_IGN_ANG3|0|360||degrees||避障4 · 近距离传感器忽略角度3
PRX4_IGN_ANG4|0|360||degrees||避障4 · 近距离感应器忽略角度4
PRX4_IGN_WID1|0|127||degrees||避障4 · 近距离感应器忽略宽度 1
PRX4_IGN_WID2|0|127||degrees||避障4 · 近距离感应器忽略宽度2
PRX4_IGN_WID3|0|127||degrees||避障4 · 近距离感应器忽略宽度3
PRX4_IGN_WID4|0|127||degrees||避障4 · 近距离传感器忽略宽度 4
PRX4_MAX|0|500||meters||避障4 · 接近最大范围
PRX4_MIN|0|500||meters||避障4 · 接近度最低幅度
PRX4_ORIENT||||||避障4 · 近距离感应器定向
PRX4_RECV_ID|0|65535||||避障4 · 能够收到身份证
PRX4_TYPE|||||B|避障4 · 近似型号
PRX4_YAW_CORR|-180|180||degrees||避障传感器4偏航修正
PRX5_ADDR|0|127||||避障5 · 传感器的公交车地址
PRX5_IGN_ANG1|0|360||degrees||避障5 · 近距离传感器忽略角度1
PRX5_IGN_ANG2|0|360||degrees||避障5 · 近距离传感器忽略角度2
PRX5_IGN_ANG3|0|360||degrees||避障5 · 近距离传感器忽略角度3
PRX5_IGN_ANG4|0|360||degrees||避障5 · 近距离感应器忽略角度4
PRX5_IGN_WID1|0|127||degrees||避障5 · 近距离感应器忽略宽度 1
PRX5_IGN_WID2|0|127||degrees||避障5 · 近距离感应器忽略宽度2
PRX5_IGN_WID3|0|127||degrees||避障5 · 近距离感应器忽略宽度3
PRX5_IGN_WID4|0|127||degrees||避障5 · 近距离传感器忽略宽度 4
PRX5_MAX|0|500||meters||避障5 · 接近最大范围
PRX5_MIN|0|500||meters||避障5 · 接近度最低幅度
PRX5_ORIENT||||||避障5 · 近距离感应器定向
PRX5_RECV_ID|0|65535||||避障5 · 能够收到身份证
PRX5_TYPE|||||B|避障5 · 近似型号
PRX5_YAW_CORR|-180|180||degrees||避障传感器5偏航修正
PRX_ALT_MIN|0|10||meters||避障 · 接近最低高度 接近最低高度
PRX_FILT|0|20||hertz||避障 · 近距离过滤断开频率
PRX_IGN_GND||||||避障 · 近距离感应器地面探测
PRX_LOG_RAW||||||避障 · 近距离原路对数
PSC_ACCZ_D|0.000|0.400||||位置控制 · 加速( 垂直) 控制器 D 增益
PSC_ACCZ_D_FF|0|0.02||||位置控制 · 轴向(垂直)衍生进料增益
PSC_ACCZ_FF|0|0.5||||位置控制 · 加速( 垂直) 控制器向前进
PSC_ACCZ_FLTD|1|100||hertz||位置控制 · Hz 加速(垂直)控制器衍生物频率
PSC_ACCZ_FLTE|1|100||hertz||位置控制 · Hz 中的加速(垂直)控制器错误频率
PSC_ACCZ_FLTT|1|50||hertz||位置控制 · Hz 中的加速(垂直)控制器目标频率
PSC_ACCZ_I|0.000|3.000||||位置控制 · 加速(垂直)控制器我得到
PSC_ACCZ_IMAX|0|1000||decipercent||位置控制 · 加速( 垂直) 控制器我得到最大值
PSC_ACCZ_NEF|1|8||||位置控制 · Accel( 垂直) 错误点为滤波器索引
PSC_ACCZ_NTF|1|8||||位置控制 · Accel( 垂直) 目标点记分过滤索引
PSC_ACCZ_P|0.200|1.500||||位置控制 · 加速(垂直)控制器 P 收益
PSC_ACCZ_PDMX|0|1000||decipercent||位置控制 · 加速( 垂直) 控制器 PD 和最大值
PSC_ACCZ_SMAX|0|200||||位置控制 · Accel( 垂直) 点数率限制
PSC_ACC_XY_FILT|0.5|5||hertz||位置控制 · XY加速过滤断开频率
PSC_ANGLE_MAX|0|45||degrees||位置控制 · 控制角控制位置 最大值
PSC_JERK_XY|1|20||meters per cubic second||位置控制 · 水平运动输入构造的输入限制
PSC_JERK_Z|5|50||meters per cubic second||位置控制 · 垂直运动输入构造的错误限制
PSC_POSXY_P|0.500|2.000||||位置控制 · P收益控制器
PSC_POSZ_P|1.000|3.000||||位置控制 · 位置(垂直)控制控制器 P 收益
PSC_VELXY_D|0.00|1.00||||位置控制 · D级电速(横向)增益
PSC_VELXY_FF|0|6||||位置控制 · 速度(横向)为前进带来收益
PSC_VELXY_FLTD|0|100||hertz||位置控制 · 速度(横向)输入滤波器
PSC_VELXY_FLTE|0|100||hertz||位置控制 · 速度(横向)输入滤波器
PSC_VELXY_I|0.02|1.00||||位置控制 · 速度( 水平) 我得到
PSC_VELXY_IMAX|0|4500||centimeters per square second||位置控制 · 电速(横向)集成器最大集成器
PSC_VELXY_P|0.1|6.0||||位置控制 · P收益
PSC_VELZ_D|0.00|1.00||||位置控制 · 速度( 垂直) 控制 D 增益
PSC_VELZ_FF|0|1||||位置控制 · 速度( 垂直) 控制器 Feed Fast 增益
PSC_VELZ_FLTD|0|100||hertz||位置控制 · D 术语的速率(垂直)输入滤波器
PSC_VELZ_FLTE|0|100||hertz||位置控制 · 速度(垂直)错误滤波器
PSC_VELZ_I|0.02|1.00||||位置控制 · 速度( 垂直) 控制器我得到
PSC_VELZ_IMAX|1.000|8.000||||位置控制 · 速度( 垂直) 控制器我得到最大
PSC_VELZ_P|1.000|8.000||||位置控制 · 速度(垂直)控制器 P 收益
RALLY_INCL_HOME||||||将家带回家
RALLY_LIMIT_KM||||kilometers||分数限制
RALLY_TOTAL||||||集合总和
RC10_DZ|0|200||PWM in microseconds||遥控通道10 · 死区
RC10_MAX|800|2200||PWM in microseconds||遥控通道10 · 最大脉宽
RC10_MIN|800|2200||PWM in microseconds||遥控通道10 · 最小脉宽
RC10_OPTION||||||遥控通道10 · 辅助功能
RC10_REVERSED||||||遥控通道10 · 反向
RC10_TRIM|800|2200||PWM in microseconds||遥控通道10 · 中立点
RC11_DZ|0|200||PWM in microseconds||遥控通道11 · 死区
RC11_MAX|800|2200||PWM in microseconds||遥控通道11 · 最大脉宽
RC11_MIN|800|2200||PWM in microseconds||遥控通道11 · 最小脉宽
RC11_OPTION||||||遥控通道11 · 辅助功能
RC11_REVERSED||||||遥控通道11 · 反向
RC11_TRIM|800|2200||PWM in microseconds||遥控通道11 · 中立点
RC12_DZ|0|200||PWM in microseconds||遥控通道12 · 死区
RC12_MAX|800|2200||PWM in microseconds||遥控通道12 · 最大脉宽
RC12_MIN|800|2200||PWM in microseconds||遥控通道12 · 最小脉宽
RC12_OPTION||||||遥控通道12 · 辅助功能
RC12_REVERSED||||||遥控通道12 · 反向
RC12_TRIM|800|2200||PWM in microseconds||遥控通道12 · 中立点
RC13_DZ|0|200||PWM in microseconds||遥控通道13 · 死区
RC13_MAX|800|2200||PWM in microseconds||遥控通道13 · 最大脉宽
RC13_MIN|800|2200||PWM in microseconds||遥控通道13 · 最小脉宽
RC13_OPTION||||||遥控通道13 · 辅助功能
RC13_REVERSED||||||遥控通道13 · 反向
RC13_TRIM|800|2200||PWM in microseconds||遥控通道13 · 中立点
RC14_DZ|0|200||PWM in microseconds||遥控通道14 · 死区
RC14_MAX|800|2200||PWM in microseconds||遥控通道14 · 最大脉宽
RC14_MIN|800|2200||PWM in microseconds||遥控通道14 · 最小脉宽
RC14_OPTION||||||遥控通道14 · 辅助功能
RC14_REVERSED||||||遥控通道14 · 反向
RC14_TRIM|800|2200||PWM in microseconds||遥控通道14 · 中立点
RC15_DZ|0|200||PWM in microseconds||遥控通道15 · 死区
RC15_MAX|800|2200||PWM in microseconds||遥控通道15 · 最大脉宽
RC15_MIN|800|2200||PWM in microseconds||遥控通道15 · 最小脉宽
RC15_OPTION||||||遥控通道15 · 辅助功能
RC15_REVERSED||||||遥控通道15 · 反向
RC15_TRIM|800|2200||PWM in microseconds||遥控通道15 · 中立点
RC16_DZ|0|200||PWM in microseconds||遥控通道16 · 死区
RC16_MAX|800|2200||PWM in microseconds||遥控通道16 · 最大脉宽
RC16_MIN|800|2200||PWM in microseconds||遥控通道16 · 最小脉宽
RC16_OPTION||||||遥控通道16 · 辅助功能
RC16_REVERSED||||||遥控通道16 · 反向
RC16_TRIM|800|2200||PWM in microseconds||遥控通道16 · 中立点
RC1_DZ|0|200||PWM in microseconds||遥控通道1 · 死区
RC1_MAX|800|2200||PWM in microseconds||遥控通道1 · 最大脉宽
RC1_MIN|800|2200||PWM in microseconds||遥控通道1 · 最小脉宽
RC1_OPTION||||||遥控通道1 · 辅助功能
RC1_REVERSED||||||遥控通道1 · 反向
RC1_TRIM|800|2200||PWM in microseconds||遥控通道1 · 中立点
RC2_DZ|0|200||PWM in microseconds||遥控通道2 · 死区
RC2_MAX|800|2200||PWM in microseconds||遥控通道2 · 最大脉宽
RC2_MIN|800|2200||PWM in microseconds||遥控通道2 · 最小脉宽
RC2_OPTION||||||遥控通道2 · 辅助功能
RC2_REVERSED||||||遥控通道2 · 反向
RC2_TRIM|800|2200||PWM in microseconds||遥控通道2 · 中立点
RC3_DZ|0|200||PWM in microseconds||遥控通道3 · 死区
RC3_MAX|800|2200||PWM in microseconds||遥控通道3 · 最大脉宽
RC3_MIN|800|2200||PWM in microseconds||遥控通道3 · 最小脉宽
RC3_OPTION||||||遥控通道3 · 辅助功能
RC3_REVERSED||||||遥控通道3 · 反向
RC3_TRIM|800|2200||PWM in microseconds||遥控通道3 · 中立点
RC4_DZ|0|200||PWM in microseconds||遥控通道4 · 死区
RC4_MAX|800|2200||PWM in microseconds||遥控通道4 · 最大脉宽
RC4_MIN|800|2200||PWM in microseconds||遥控通道4 · 最小脉宽
RC4_OPTION||||||遥控通道4 · 辅助功能
RC4_REVERSED||||||遥控通道4 · 反向
RC4_TRIM|800|2200||PWM in microseconds||遥控通道4 · 中立点
RC5_DZ|0|200||PWM in microseconds||遥控通道5 · 死区
RC5_MAX|800|2200||PWM in microseconds||遥控通道5 · 最大脉宽
RC5_MIN|800|2200||PWM in microseconds||遥控通道5 · 最小脉宽
RC5_OPTION||||||遥控通道5 · 辅助功能
RC5_REVERSED||||||遥控通道5 · 反向
RC5_TRIM|800|2200||PWM in microseconds||遥控通道5 · 中立点
RC6_DZ|0|200||PWM in microseconds||遥控通道6 · 死区
RC6_MAX|800|2200||PWM in microseconds||遥控通道6 · 最大脉宽
RC6_MIN|800|2200||PWM in microseconds||遥控通道6 · 最小脉宽
RC6_OPTION||||||遥控通道6 · 辅助功能
RC6_REVERSED||||||遥控通道6 · 反向
RC6_TRIM|800|2200||PWM in microseconds||遥控通道6 · 中立点
RC7_DZ|0|200||PWM in microseconds||遥控通道7 · 死区
RC7_MAX|800|2200||PWM in microseconds||遥控通道7 · 最大脉宽
RC7_MIN|800|2200||PWM in microseconds||遥控通道7 · 最小脉宽
RC7_OPTION||||||遥控通道7 · 辅助功能
RC7_REVERSED||||||遥控通道7 · 反向
RC7_TRIM|800|2200||PWM in microseconds||遥控通道7 · 中立点
RC8_DZ|0|200||PWM in microseconds||遥控通道8 · 死区
RC8_MAX|800|2200||PWM in microseconds||遥控通道8 · 最大脉宽
RC8_MIN|800|2200||PWM in microseconds||遥控通道8 · 最小脉宽
RC8_OPTION||||||遥控通道8 · 辅助功能
RC8_REVERSED||||||遥控通道8 · 反向
RC8_TRIM|800|2200||PWM in microseconds||遥控通道8 · 中立点
RC9_DZ|0|200||PWM in microseconds||遥控通道9 · 死区
RC9_MAX|800|2200||PWM in microseconds||遥控通道9 · 最大脉宽
RC9_MIN|800|2200||PWM in microseconds||遥控通道9 · 最小脉宽
RC9_OPTION||||||遥控通道9 · 辅助功能
RC9_REVERSED||||||遥控通道9 · 反向
RC9_TRIM|800|2200||PWM in microseconds||遥控通道9 · 中立点
RCMAP_PITCH|1|16|||B|管道频道
RCMAP_ROLL|1|16|||B|横滚频道
RCMAP_THROTTLE|1|16|||B|喉咙频道
RCMAP_YAW|1|16|||B|亚乌频道
RC_FS_TIMEOUT|0.5|10.0||seconds||遥控器 · RC 安全故障超时
RC_OPTIONS||||||遥控器 · 驻地协调员备选办法
RC_OVERRIDE_TIME|0.0|120.0||seconds||遥控器 · RC 超时超时
RC_PROTOCOLS||||||遥控器 · 启用了 RC 协议
RC_SPEED|50|490||hertz||遥控器 · ESC更新速度
RELAY10_DEFAULT||||||继电器10 · 中继默认状态
RELAY10_FUNCTION||||||继电器10 · 中继功能
RELAY10_INVERTED||||||继电器10 · 中继回转输出信号
RELAY10_PIN||||||继电器10 · 中弹针
RELAY11_DEFAULT||||||继电器11 · 中继默认状态
RELAY11_FUNCTION||||||继电器11 · 中继功能
RELAY11_INVERTED||||||继电器11 · 中继回转输出信号
RELAY11_PIN||||||继电器11 · 中弹针
RELAY12_DEFAULT||||||继电器12 · 中继默认状态
RELAY12_FUNCTION||||||继电器12 · 中继功能
RELAY12_INVERTED||||||继电器12 · 中继回转输出信号
RELAY12_PIN||||||继电器12 · 中弹针
RELAY13_DEFAULT||||||继电器13 · 中继默认状态
RELAY13_FUNCTION||||||继电器13 · 中继功能
RELAY13_INVERTED||||||继电器13 · 中继回转输出信号
RELAY13_PIN||||||继电器13 · 中弹针
RELAY14_DEFAULT||||||继电器14 · 中继默认状态
RELAY14_FUNCTION||||||继电器14 · 中继功能
RELAY14_INVERTED||||||继电器14 · 中继回转输出信号
RELAY14_PIN||||||继电器14 · 中弹针
RELAY15_DEFAULT||||||继电器15 · 中继默认状态
RELAY15_FUNCTION||||||继电器15 · 中继功能
RELAY15_INVERTED||||||继电器15 · 中继回转输出信号
RELAY15_PIN||||||继电器15 · 中弹针
RELAY16_DEFAULT||||||继电器16 · 中继默认状态
RELAY16_FUNCTION||||||继电器16 · 中继功能
RELAY16_INVERTED||||||继电器16 · 中继回转输出信号
RELAY16_PIN||||||继电器16 · 中弹针
RELAY1_DEFAULT||||||继电器1 · 中继默认状态
RELAY1_FUNCTION||||||继电器1 · 中继功能
RELAY1_INVERTED||||||继电器1 · 中继回转输出信号
RELAY1_PIN||||||继电器1 · 中弹针
RELAY2_DEFAULT||||||继电器2 · 中继默认状态
RELAY2_FUNCTION||||||继电器2 · 中继功能
RELAY2_INVERTED||||||继电器2 · 中继回转输出信号
RELAY2_PIN||||||继电器2 · 中弹针
RELAY3_DEFAULT||||||继电器3 · 中继默认状态
RELAY3_FUNCTION||||||继电器3 · 中继功能
RELAY3_INVERTED||||||继电器3 · 中继回转输出信号
RELAY3_PIN||||||继电器3 · 中弹针
RELAY4_DEFAULT||||||继电器4 · 中继默认状态
RELAY4_FUNCTION||||||继电器4 · 中继功能
RELAY4_INVERTED||||||继电器4 · 中继回转输出信号
RELAY4_PIN||||||继电器4 · 中弹针
RELAY5_DEFAULT||||||继电器5 · 中继默认状态
RELAY5_FUNCTION||||||继电器5 · 中继功能
RELAY5_INVERTED||||||继电器5 · 中继回转输出信号
RELAY5_PIN||||||继电器5 · 中弹针
RELAY6_DEFAULT||||||继电器6 · 中继默认状态
RELAY6_FUNCTION||||||继电器6 · 中继功能
RELAY6_INVERTED||||||继电器6 · 中继回转输出信号
RELAY6_PIN||||||继电器6 · 中弹针
RELAY7_DEFAULT||||||继电器7 · 中继默认状态
RELAY7_FUNCTION||||||继电器7 · 中继功能
RELAY7_INVERTED||||||继电器7 · 中继回转输出信号
RELAY7_PIN||||||继电器7 · 中弹针
RELAY8_DEFAULT||||||继电器8 · 中继默认状态
RELAY8_FUNCTION||||||继电器8 · 中继功能
RELAY8_INVERTED||||||继电器8 · 中继回转输出信号
RELAY8_PIN||||||继电器8 · 中弹针
RELAY9_DEFAULT||||||继电器9 · 中继默认状态
RELAY9_FUNCTION||||||继电器9 · 中继功能
RELAY9_INVERTED||||||继电器9 · 中继回转输出信号
RELAY9_PIN||||||继电器9 · 中弹针
RNGFND1_ADDR|0|127||||测距仪1 · 地址
RNGFND1_FUNCTION||||||测距仪1 · 换算函数
RNGFND1_GNDCLEAR|5|127||centimeters||测距仪1 · 离地间隙
RNGFND1_MAX_CM||||centimeters||测距仪1 · 最大距离
RNGFND1_MIN_CM||||centimeters||测距仪1 · 最小距离
RNGFND1_OFFSET||||volt||测距仪1 · 偏移
RNGFND1_ORIENT||||||测距仪1 · 方向
RNGFND1_PIN||||||测距仪1 · 引脚
RNGFND1_POS_X|-5|5||meters||测距仪1 · 前向位置
RNGFND1_POS_Y|-5|5||meters||测距仪1 · 右向位置
RNGFND1_POS_Z|-5|5||meters||测距仪1 · 下向位置
RNGFND1_PWRRNG|0|32767||meters||测距仪1 · 节电距离
RNGFND1_RECV_ID|0|65535||||测距仪1 · 接收编号
RNGFND1_RMETRIC||||||测距仪1 · 比例测量
RNGFND1_SCALING||||meters per volt||测距仪1 · 量程比例
RNGFND1_SNR_MIN|0|65535||||测距仪1 · 最小信噪比
RNGFND1_STOP_PIN||||||测距仪1 · 停用引脚
RNGFND1_TYPE||||||测距仪1 · 类型
RNGFND1_WSP_AVG|0|255||||测距仪1 · 平均次数
RNGFND1_WSP_BAUD||||||测距仪1 · 波特率
RNGFND1_WSP_FRQ|0|10000||||测距仪1 · 更新频率
RNGFND1_WSP_MAVG|0|255||||测距仪1 · 移动平均
RNGFND1_WSP_MEDF|0|255||||测距仪1 · 中值滤波
RNGFND1_WSP_THR|-1|255||||测距仪1 · 信号阈值
RNGFND2_ADDR|0|127||||测距仪2 · 地址
RNGFND2_FUNCTION||||||测距仪2 · 换算函数
RNGFND2_GNDCLEAR|5|127||centimeters||测距仪2 · 离地间隙
RNGFND2_MAX_CM||||centimeters||测距仪2 · 最大距离
RNGFND2_MIN_CM||||centimeters||测距仪2 · 最小距离
RNGFND2_OFFSET||||volt||测距仪2 · 偏移
RNGFND2_ORIENT||||||测距仪2 · 方向
RNGFND2_PIN||||||测距仪2 · 引脚
RNGFND2_POS_X|-5|5||meters||测距仪2 · 前向位置
RNGFND2_POS_Y|-5|5||meters||测距仪2 · 右向位置
RNGFND2_POS_Z|-5|5||meters||测距仪2 · 下向位置
RNGFND2_PWRRNG|0|32767||meters||测距仪2 · 节电距离
RNGFND2_RECV_ID|0|65535||||测距仪2 · 接收编号
RNGFND2_RMETRIC||||||测距仪2 · 比例测量
RNGFND2_SCALING||||meters per volt||测距仪2 · 量程比例
RNGFND2_SNR_MIN|0|65535||||测距仪2 · 最小信噪比
RNGFND2_STOP_PIN||||||测距仪2 · 停用引脚
RNGFND2_TYPE||||||测距仪2 · 类型
RNGFND2_WSP_AVG|0|255||||测距仪2 · 平均次数
RNGFND2_WSP_BAUD||||||测距仪2 · 波特率
RNGFND2_WSP_FRQ|0|10000||||测距仪2 · 更新频率
RNGFND2_WSP_MAVG|0|255||||测距仪2 · 移动平均
RNGFND2_WSP_MEDF|0|255||||测距仪2 · 中值滤波
RNGFND2_WSP_THR|-1|255||||测距仪2 · 信号阈值
RNGFND3_ADDR|0|127||||测距仪3 · 地址
RNGFND3_FUNCTION||||||测距仪3 · 换算函数
RNGFND3_GNDCLEAR|5|127||centimeters||测距仪3 · 离地间隙
RNGFND3_MAX_CM||||centimeters||测距仪3 · 最大距离
RNGFND3_MIN_CM||||centimeters||测距仪3 · 最小距离
RNGFND3_OFFSET||||volt||测距仪3 · 偏移
RNGFND3_ORIENT||||||测距仪3 · 方向
RNGFND3_PIN||||||测距仪3 · 引脚
RNGFND3_POS_X|-5|5||meters||测距仪3 · 前向位置
RNGFND3_POS_Y|-5|5||meters||测距仪3 · 右向位置
RNGFND3_POS_Z|-5|5||meters||测距仪3 · 下向位置
RNGFND3_PWRRNG|0|32767||meters||测距仪3 · 节电距离
RNGFND3_RECV_ID|0|65535||||测距仪3 · 接收编号
RNGFND3_RMETRIC||||||测距仪3 · 比例测量
RNGFND3_SCALING||||meters per volt||测距仪3 · 量程比例
RNGFND3_SNR_MIN|0|65535||||测距仪3 · 最小信噪比
RNGFND3_STOP_PIN||||||测距仪3 · 停用引脚
RNGFND3_TYPE||||||测距仪3 · 类型
RNGFND3_WSP_AVG|0|255||||测距仪3 · 平均次数
RNGFND3_WSP_BAUD||||||测距仪3 · 波特率
RNGFND3_WSP_FRQ|0|10000||||测距仪3 · 更新频率
RNGFND3_WSP_MAVG|0|255||||测距仪3 · 移动平均
RNGFND3_WSP_MEDF|0|255||||测距仪3 · 中值滤波
RNGFND3_WSP_THR|-1|255||||测距仪3 · 信号阈值
RNGFND4_ADDR|0|127||||测距仪4 · 地址
RNGFND4_FUNCTION||||||测距仪4 · 换算函数
RNGFND4_GNDCLEAR|5|127||centimeters||测距仪4 · 离地间隙
RNGFND4_MAX_CM||||centimeters||测距仪4 · 最大距离
RNGFND4_MIN_CM||||centimeters||测距仪4 · 最小距离
RNGFND4_OFFSET||||volt||测距仪4 · 偏移
RNGFND4_ORIENT||||||测距仪4 · 方向
RNGFND4_PIN||||||测距仪4 · 引脚
RNGFND4_POS_X|-5|5||meters||测距仪4 · 前向位置
RNGFND4_POS_Y|-5|5||meters||测距仪4 · 右向位置
RNGFND4_POS_Z|-5|5||meters||测距仪4 · 下向位置
RNGFND4_PWRRNG|0|32767||meters||测距仪4 · 节电距离
RNGFND4_RECV_ID|0|65535||||测距仪4 · 接收编号
RNGFND4_RMETRIC||||||测距仪4 · 比例测量
RNGFND4_SCALING||||meters per volt||测距仪4 · 量程比例
RNGFND4_SNR_MIN|0|65535||||测距仪4 · 最小信噪比
RNGFND4_STOP_PIN||||||测距仪4 · 停用引脚
RNGFND4_TYPE||||||测距仪4 · 类型
RNGFND4_WSP_AVG|0|255||||测距仪4 · 平均次数
RNGFND4_WSP_BAUD||||||测距仪4 · 波特率
RNGFND4_WSP_FRQ|0|10000||||测距仪4 · 更新频率
RNGFND4_WSP_MAVG|0|255||||测距仪4 · 移动平均
RNGFND4_WSP_MEDF|0|255||||测距仪4 · 中值滤波
RNGFND4_WSP_THR|-1|255||||测距仪4 · 信号阈值
RNGFND5_ADDR|0|127||||测距仪5 · 地址
RNGFND5_FUNCTION||||||测距仪5 · 换算函数
RNGFND5_GNDCLEAR|5|127||centimeters||测距仪5 · 离地间隙
RNGFND5_MAX_CM||||centimeters||测距仪5 · 最大距离
RNGFND5_MIN_CM||||centimeters||测距仪5 · 最小距离
RNGFND5_OFFSET||||volt||测距仪5 · 偏移
RNGFND5_ORIENT||||||测距仪5 · 方向
RNGFND5_PIN||||||测距仪5 · 引脚
RNGFND5_POS_X|-5|5||meters||测距仪5 · 前向位置
RNGFND5_POS_Y|-5|5||meters||测距仪5 · 右向位置
RNGFND5_POS_Z|-5|5||meters||测距仪5 · 下向位置
RNGFND5_PWRRNG|0|32767||meters||测距仪5 · 节电距离
RNGFND5_RECV_ID|0|65535||||测距仪5 · 接收编号
RNGFND5_RMETRIC||||||测距仪5 · 比例测量
RNGFND5_SCALING||||meters per volt||测距仪5 · 量程比例
RNGFND5_SNR_MIN|0|65535||||测距仪5 · 最小信噪比
RNGFND5_STOP_PIN||||||测距仪5 · 停用引脚
RNGFND5_TYPE||||||测距仪5 · 类型
RNGFND5_WSP_AVG|0|255||||测距仪5 · 平均次数
RNGFND5_WSP_BAUD||||||测距仪5 · 波特率
RNGFND5_WSP_FRQ|0|10000||||测距仪5 · 更新频率
RNGFND5_WSP_MAVG|0|255||||测距仪5 · 移动平均
RNGFND5_WSP_MEDF|0|255||||测距仪5 · 中值滤波
RNGFND5_WSP_THR|-1|255||||测距仪5 · 信号阈值
RNGFND6_ADDR|0|127||||测距仪6 · 地址
RNGFND6_FUNCTION||||||测距仪6 · 换算函数
RNGFND6_GNDCLEAR|5|127||centimeters||测距仪6 · 离地间隙
RNGFND6_MAX_CM||||centimeters||测距仪6 · 最大距离
RNGFND6_MIN_CM||||centimeters||测距仪6 · 最小距离
RNGFND6_OFFSET||||volt||测距仪6 · 偏移
RNGFND6_ORIENT||||||测距仪6 · 方向
RNGFND6_PIN||||||测距仪6 · 引脚
RNGFND6_POS_X|-5|5||meters||测距仪6 · 前向位置
RNGFND6_POS_Y|-5|5||meters||测距仪6 · 右向位置
RNGFND6_POS_Z|-5|5||meters||测距仪6 · 下向位置
RNGFND6_PWRRNG|0|32767||meters||测距仪6 · 节电距离
RNGFND6_RECV_ID|0|65535||||测距仪6 · 接收编号
RNGFND6_RMETRIC||||||测距仪6 · 比例测量
RNGFND6_SCALING||||meters per volt||测距仪6 · 量程比例
RNGFND6_SNR_MIN|0|65535||||测距仪6 · 最小信噪比
RNGFND6_STOP_PIN||||||测距仪6 · 停用引脚
RNGFND6_TYPE||||||测距仪6 · 类型
RNGFND6_WSP_AVG|0|255||||测距仪6 · 平均次数
RNGFND6_WSP_BAUD||||||测距仪6 · 波特率
RNGFND6_WSP_FRQ|0|10000||||测距仪6 · 更新频率
RNGFND6_WSP_MAVG|0|255||||测距仪6 · 移动平均
RNGFND6_WSP_MEDF|0|255||||测距仪6 · 中值滤波
RNGFND6_WSP_THR|-1|255||||测距仪6 · 信号阈值
RNGFND7_ADDR|0|127||||测距仪7 · 地址
RNGFND7_FUNCTION||||||测距仪7 · 换算函数
RNGFND7_GNDCLEAR|5|127||centimeters||测距仪7 · 离地间隙
RNGFND7_MAX_CM||||centimeters||测距仪7 · 最大距离
RNGFND7_MIN_CM||||centimeters||测距仪7 · 最小距离
RNGFND7_OFFSET||||volt||测距仪7 · 偏移
RNGFND7_ORIENT||||||测距仪7 · 方向
RNGFND7_PIN||||||测距仪7 · 引脚
RNGFND7_POS_X|-5|5||meters||测距仪7 · 前向位置
RNGFND7_POS_Y|-5|5||meters||测距仪7 · 右向位置
RNGFND7_POS_Z|-5|5||meters||测距仪7 · 下向位置
RNGFND7_PWRRNG|0|32767||meters||测距仪7 · 节电距离
RNGFND7_RECV_ID|0|65535||||测距仪7 · 接收编号
RNGFND7_RMETRIC||||||测距仪7 · 比例测量
RNGFND7_SCALING||||meters per volt||测距仪7 · 量程比例
RNGFND7_SNR_MIN|0|65535||||测距仪7 · 最小信噪比
RNGFND7_STOP_PIN||||||测距仪7 · 停用引脚
RNGFND7_TYPE||||||测距仪7 · 类型
RNGFND7_WSP_AVG|0|255||||测距仪7 · 平均次数
RNGFND7_WSP_BAUD||||||测距仪7 · 波特率
RNGFND7_WSP_FRQ|0|10000||||测距仪7 · 更新频率
RNGFND7_WSP_MAVG|0|255||||测距仪7 · 移动平均
RNGFND7_WSP_MEDF|0|255||||测距仪7 · 中值滤波
RNGFND7_WSP_THR|-1|255||||测距仪7 · 信号阈值
RNGFND8_ADDR|0|127||||测距仪8 · 地址
RNGFND8_FUNCTION||||||测距仪8 · 换算函数
RNGFND8_GNDCLEAR|5|127||centimeters||测距仪8 · 离地间隙
RNGFND8_MAX_CM||||centimeters||测距仪8 · 最大距离
RNGFND8_MIN_CM||||centimeters||测距仪8 · 最小距离
RNGFND8_OFFSET||||volt||测距仪8 · 偏移
RNGFND8_ORIENT||||||测距仪8 · 方向
RNGFND8_PIN||||||测距仪8 · 引脚
RNGFND8_POS_X|-5|5||meters||测距仪8 · 前向位置
RNGFND8_POS_Y|-5|5||meters||测距仪8 · 右向位置
RNGFND8_POS_Z|-5|5||meters||测距仪8 · 下向位置
RNGFND8_PWRRNG|0|32767||meters||测距仪8 · 节电距离
RNGFND8_RECV_ID|0|65535||||测距仪8 · 接收编号
RNGFND8_RMETRIC||||||测距仪8 · 比例测量
RNGFND8_SCALING||||meters per volt||测距仪8 · 量程比例
RNGFND8_SNR_MIN|0|65535||||测距仪8 · 最小信噪比
RNGFND8_STOP_PIN||||||测距仪8 · 停用引脚
RNGFND8_TYPE||||||测距仪8 · 类型
RNGFND8_WSP_AVG|0|255||||测距仪8 · 平均次数
RNGFND8_WSP_BAUD||||||测距仪8 · 波特率
RNGFND8_WSP_FRQ|0|10000||||测距仪8 · 更新频率
RNGFND8_WSP_MAVG|0|255||||测距仪8 · 移动平均
RNGFND8_WSP_MEDF|0|255||||测距仪8 · 中值滤波
RNGFND8_WSP_THR|-1|255||||测距仪8 · 信号阈值
RNGFND9_ADDR|0|127||||测距仪9 · 地址
RNGFND9_FUNCTION||||||测距仪9 · 换算函数
RNGFND9_GNDCLEAR|5|127||centimeters||测距仪9 · 离地间隙
RNGFND9_MAX_CM||||centimeters||测距仪9 · 最大距离
RNGFND9_MIN_CM||||centimeters||测距仪9 · 最小距离
RNGFND9_OFFSET||||volt||测距仪9 · 偏移
RNGFND9_ORIENT||||||测距仪9 · 方向
RNGFND9_PIN||||||测距仪9 · 引脚
RNGFND9_POS_X|-5|5||meters||测距仪9 · 前向位置
RNGFND9_POS_Y|-5|5||meters||测距仪9 · 右向位置
RNGFND9_POS_Z|-5|5||meters||测距仪9 · 下向位置
RNGFND9_PWRRNG|0|32767||meters||测距仪9 · 节电距离
RNGFND9_RECV_ID|0|65535||||测距仪9 · 接收编号
RNGFND9_RMETRIC||||||测距仪9 · 比例测量
RNGFND9_SCALING||||meters per volt||测距仪9 · 量程比例
RNGFND9_SNR_MIN|0|65535||||测距仪9 · 最小信噪比
RNGFND9_STOP_PIN||||||测距仪9 · 停用引脚
RNGFND9_TYPE||||||测距仪9 · 类型
RNGFND9_WSP_AVG|0|255||||测距仪9 · 平均次数
RNGFND9_WSP_BAUD||||||测距仪9 · 波特率
RNGFND9_WSP_FRQ|0|10000||||测距仪9 · 更新频率
RNGFND9_WSP_MAVG|0|255||||测距仪9 · 移动平均
RNGFND9_WSP_MEDF|0|255||||测距仪9 · 中值滤波
RNGFND9_WSP_THR|-1|255||||测距仪9 · 信号阈值
RNGFNDA_ADDR|0|127||||传感器的公交车地址
RNGFNDA_FUNCTION||||||射线员功能
RNGFNDA_GNDCLEAR|5|127||centimeters||从测距器到地面的距离(厘米)
RNGFNDA_MAX_CM||||centimeters||射线最大距离
RNGFNDA_MIN_CM||||centimeters||射线最小距离
RNGFNDA_OFFSET||||volt||范围灰色偏移
RNGFNDA_ORIENT||||||射线员定向
RNGFNDA_PIN||||||射线针
RNGFNDA_POS_X|-5|5||meters||3个P-4
RNGFNDA_POS_Y|-5|5||meters||员额数
RNGFNDA_POS_Z|-5|5||meters||垂直分量
RNGFNDA_PWRRNG|0|32767||meters||能量范围
RNGFNDA_RECV_ID|0|65535||||目标显示器收到身份证明
RNGFNDA_RMETRIC||||||测量率
RNGFNDA_SCALING||||meters per volt||射线显示器缩放
RNGFNDA_SNR_MIN|0|65535||||射程最低信号强度
RNGFNDA_STOP_PIN||||||射线停止针
RNGFNDA_TYPE||||||射线闪闪式
RNGFNDA_WSP_AVG|0|255||||多脉冲平均数
RNGFNDA_WSP_BAUD||||||包率
RNGFNDA_WSP_FRQ|0|10000||||频率
RNGFNDA_WSP_MAVG|0|255||||移动平均距离
RNGFNDA_WSP_MEDF|0|255||||移动中位滤波器
RNGFNDA_WSP_THR|-1|255||||敏度门槛
RNGFND_FILT|0|5||hertz|B|射线滤波器
RPM1_DC_ID|-1|10||||无人机感应器识别号
RPM1_ESC_INDEX|0|10||||ESC 用于写入 RPM 的遥测索引
RPM1_ESC_MASK||||||平均而言,ESC遥测频道的比特图像
RPM1_MAX||||||最大RPM。 最大RPM。 最大RPM
RPM1_MIN||||||最低RPM。 最低RPM。 最低RPM
RPM1_MIN_QUAL||||||最低质量
RPM1_PIN||||||转速计1输入引脚
RPM1_SCALING||||||降压式移动式移动波段缩放
RPM1_TYPE||||||RPM型号
RPM2_DC_ID|-1|10||||无人机感应器识别号
RPM2_ESC_INDEX|0|10||||ESC 用于写入 RPM 的遥测索引
RPM2_ESC_MASK||||||平均而言,ESC遥测频道的比特图像
RPM2_MAX||||||最大RPM。 最大RPM。 最大RPM
RPM2_MIN||||||最低RPM。 最低RPM。 最低RPM
RPM2_MIN_QUAL||||||最低质量
RPM2_PIN||||||转速计2输入引脚
RPM2_SCALING||||||降压式移动式移动波段缩放
RPM2_TYPE||||||RPM型号
RPM3_DC_ID|-1|10||||无人机感应器识别号
RPM3_ESC_INDEX|0|10||||ESC 用于写入 RPM 的遥测索引
RPM3_ESC_MASK||||||平均而言,ESC遥测频道的比特图像
RPM3_MAX||||||最大RPM。 最大RPM。 最大RPM
RPM3_MIN||||||最低RPM。 最低RPM。 最低RPM
RPM3_MIN_QUAL||||||最低质量
RPM3_PIN||||||转速计3输入引脚
RPM3_SCALING||||||降压式移动式移动波段缩放
RPM3_TYPE||||||RPM型号
RPM4_DC_ID|-1|10||||无人机感应器识别号
RPM4_ESC_INDEX|0|10||||ESC 用于写入 RPM 的遥测索引
RPM4_ESC_MASK||||||平均而言,ESC遥测频道的比特图像
RPM4_MAX||||||最大RPM。 最大RPM。 最大RPM
RPM4_MIN||||||最低RPM。 最低RPM。 最低RPM
RPM4_MIN_QUAL||||||最低质量
RPM4_PIN||||||转速计4输入引脚
RPM4_SCALING||||||降压式移动式移动波段缩放
RPM4_TYPE||||||RPM型号
RSSI_ANA_PIN||||||接收器 RSSI 感应针
RSSI_CHANNEL|0|16||||接收 RSSI 频道号
RSSI_CHAN_HIGH|0|2000||PWM in microseconds||RSSI PWM 接收器高价值
RSSI_CHAN_LOW|0|2000||PWM in microseconds||RSSI PWM低价值
RSSI_PIN_HIGH|0|5.0||volt||RSSI Pin的电压最高
RSSI_PIN_LOW|0|5.0||volt||RSSI 针是最低电压
RSSI_TYPE||||||RSSI 类型
RTL_ALT|30|300000||centimeters||RTL 高度
RTL_ALT_FINAL|0|1000||centimeters||RTL 最终高度
RTL_ALT_TYPE||||||RTL 模式高度型
RTL_CLIMB_MIN|0|3000||centimeters||RTL 最低攀登
RTL_CONE_SLOPE|0.5|10.0||||RTL 锥形斜坡
RTL_LOIT_TIME|0|60000||milliseconds||RTL 闲暇时间
RTL_OPTIONS||||||RTL 模式选项
RTL_SPEED|0|2000||centimeters per second||转速速度
SCHED_DEBUG||||||排程调试级别
SCHED_LOOP_RATE|50|400||hertz|B|排出主环速率
SCHED_OPTIONS||||||日程安排选项
SCR_DEBUG_OPTS||||||正在调试级别脚本
SCR_DIR_DISABLE|||||B|目录已禁用
SCR_ENABLE|||||B|脚本功能开关
SCR_HEAP_SIZE|1024|1048576|||B|脚本的肥皂大小
SCR_LD_CHECKSUM||||||已经装入脚本校验和
SCR_RUN_CHECKSUM||||||运行脚本校验和
SCR_SDEV1_PROTO|||||B|编剧序列装置的序列协议
SCR_SDEV2_PROTO|||||B|编剧序列装置的序列协议
SCR_SDEV3_PROTO|||||B|编剧序列装置的序列协议
SCR_SDEV_EN|||||B|设置序列设备脚本启动
SCR_THD_PRIORITY|||||B|正在排程排队
SCR_USER1||||||正在打印用户参数1
SCR_USER2||||||用户参数2 脚本
SCR_USER3||||||用户参数3 脚本
SCR_USER4||||||用户参数4 脚本
SCR_USER5||||||用户参数5 脚本脚本
SCR_USER6||||||用户参数6 脚本
SCR_VM_I_COUNT|1000|1000000||||正在编程虚拟机器教学计数
SERIAL0_BAUD||||||串口0 · 连续输血率
SERIAL0_PROTOCOL|||||B|串口0 · 控制台协议选择
SERIAL1_BAUD||||||串口1 · 电传1号机,鲍德电速率
SERIAL1_OPTIONS|||||B|串口1 · 电传1选项
SERIAL1_PROTOCOL|||||B|串口1 · 远程1协议选择
SERIAL2_BAUD||||||串口2 · 遥测2号包机速率
SERIAL2_OPTIONS|||||B|串口2 · 电传2选项
SERIAL2_PROTOCOL|||||B|串口2 · 遥测2号协议选择
SERIAL3_BAUD||||||串口3 · 系列3鲍德率
SERIAL3_OPTIONS|||||B|串口3 · 序列3选项
SERIAL3_PROTOCOL|||||B|串口3 · 序列3协议选择
SERIAL4_BAUD||||||串口4 · 4号机尾,四号机尾
SERIAL4_OPTIONS|||||B|串口4 · 序列4选项
SERIAL4_PROTOCOL|||||B|串口4 · 序列4协议选择
SERIAL5_BAUD||||||串口5 · 5号机尾,5号机尾
SERIAL5_OPTIONS|||||B|串口5 · 序列5选项
SERIAL5_PROTOCOL|||||B|串口5 · 序列5协议选择
SERIAL6_BAUD||||||串口6 · 6号班级
SERIAL6_OPTIONS|||||B|串口6 · 序列6选项
SERIAL6_PROTOCOL|||||B|串口6 · 序列 6 协议选择
SERIAL7_BAUD||||||串口7 · 7号班级电压
SERIAL7_OPTIONS|||||B|串口7 · 序列7选项
SERIAL7_PROTOCOL|||||B|串口7 · 序列七协议选择
SERIAL8_BAUD||||||串口8 · 第八波航速率
SERIAL8_OPTIONS|||||B|串口8 · 序列8选项
SERIAL8_PROTOCOL|||||B|串口8 · 序列 8 协议选择
SERIAL9_BAUD||||||串口9 · 连续九波波音率
SERIAL9_OPTIONS|||||B|串口9 · 序列9选项
SERIAL9_PROTOCOL|||||B|串口9 · 序列 9 协议选择
SERIAL_PASS1||||||串口 · 直径过路第一端口
SERIAL_PASS2||||||串口 · 横渡第二港口
SERIAL_PASSTIMO|0|120||seconds||串口 · 连续过关超时
SERVO10_FUNCTION|||||B|输出通道10 · 功能分配
SERVO10_MAX|800|2200||PWM in microseconds||输出通道10 · 最大脉宽
SERVO10_MIN|800|2200||PWM in microseconds||输出通道10 · 最小脉宽
SERVO10_REVERSED||||||输出通道10 · 反向
SERVO10_TRIM|800|2200||PWM in microseconds||输出通道10 · 中立脉宽
SERVO11_FUNCTION|||||B|输出通道11 · 功能分配
SERVO11_MAX|800|2200||PWM in microseconds||输出通道11 · 最大脉宽
SERVO11_MIN|800|2200||PWM in microseconds||输出通道11 · 最小脉宽
SERVO11_REVERSED||||||输出通道11 · 反向
SERVO11_TRIM|800|2200||PWM in microseconds||输出通道11 · 中立脉宽
SERVO12_FUNCTION|||||B|输出通道12 · 功能分配
SERVO12_MAX|800|2200||PWM in microseconds||输出通道12 · 最大脉宽
SERVO12_MIN|800|2200||PWM in microseconds||输出通道12 · 最小脉宽
SERVO12_REVERSED||||||输出通道12 · 反向
SERVO12_TRIM|800|2200||PWM in microseconds||输出通道12 · 中立脉宽
SERVO13_FUNCTION|||||B|输出通道13 · 功能分配
SERVO13_MAX|800|2200||PWM in microseconds||输出通道13 · 最大脉宽
SERVO13_MIN|800|2200||PWM in microseconds||输出通道13 · 最小脉宽
SERVO13_REVERSED||||||输出通道13 · 反向
SERVO13_TRIM|800|2200||PWM in microseconds||输出通道13 · 中立脉宽
SERVO14_FUNCTION|||||B|输出通道14 · 功能分配
SERVO14_MAX|800|2200||PWM in microseconds||输出通道14 · 最大脉宽
SERVO14_MIN|800|2200||PWM in microseconds||输出通道14 · 最小脉宽
SERVO14_REVERSED||||||输出通道14 · 反向
SERVO14_TRIM|800|2200||PWM in microseconds||输出通道14 · 中立脉宽
SERVO15_FUNCTION|||||B|输出通道15 · 功能分配
SERVO15_MAX|800|2200||PWM in microseconds||输出通道15 · 最大脉宽
SERVO15_MIN|800|2200||PWM in microseconds||输出通道15 · 最小脉宽
SERVO15_REVERSED||||||输出通道15 · 反向
SERVO15_TRIM|800|2200||PWM in microseconds||输出通道15 · 中立脉宽
SERVO16_FUNCTION|||||B|输出通道16 · 功能分配
SERVO16_MAX|800|2200||PWM in microseconds||输出通道16 · 最大脉宽
SERVO16_MIN|800|2200||PWM in microseconds||输出通道16 · 最小脉宽
SERVO16_REVERSED||||||输出通道16 · 反向
SERVO16_TRIM|800|2200||PWM in microseconds||输出通道16 · 中立脉宽
SERVO17_FUNCTION|||||B|输出通道17 · 功能分配
SERVO17_MAX|800|2200||PWM in microseconds||输出通道17 · 最大脉宽
SERVO17_MIN|800|2200||PWM in microseconds||输出通道17 · 最小脉宽
SERVO17_REVERSED||||||输出通道17 · 反向
SERVO17_TRIM|800|2200||PWM in microseconds||输出通道17 · 中立脉宽
SERVO18_FUNCTION|||||B|输出通道18 · 功能分配
SERVO18_MAX|800|2200||PWM in microseconds||输出通道18 · 最大脉宽
SERVO18_MIN|800|2200||PWM in microseconds||输出通道18 · 最小脉宽
SERVO18_REVERSED||||||输出通道18 · 反向
SERVO18_TRIM|800|2200||PWM in microseconds||输出通道18 · 中立脉宽
SERVO19_FUNCTION|||||B|输出通道19 · 功能分配
SERVO19_MAX|800|2200||PWM in microseconds||输出通道19 · 最大脉宽
SERVO19_MIN|800|2200||PWM in microseconds||输出通道19 · 最小脉宽
SERVO19_REVERSED||||||输出通道19 · 反向
SERVO19_TRIM|800|2200||PWM in microseconds||输出通道19 · 中立脉宽
SERVO1_FUNCTION|||||B|输出通道1 · 功能分配
SERVO1_MAX|800|2200||PWM in microseconds||输出通道1 · 最大脉宽
SERVO1_MIN|800|2200||PWM in microseconds||输出通道1 · 最小脉宽
SERVO1_REVERSED||||||输出通道1 · 反向
SERVO1_TRIM|800|2200||PWM in microseconds||输出通道1 · 中立脉宽
SERVO20_FUNCTION|||||B|输出通道20 · 功能分配
SERVO20_MAX|800|2200||PWM in microseconds||输出通道20 · 最大脉宽
SERVO20_MIN|800|2200||PWM in microseconds||输出通道20 · 最小脉宽
SERVO20_REVERSED||||||输出通道20 · 反向
SERVO20_TRIM|800|2200||PWM in microseconds||输出通道20 · 中立脉宽
SERVO21_FUNCTION|||||B|输出通道21 · 功能分配
SERVO21_MAX|800|2200||PWM in microseconds||输出通道21 · 最大脉宽
SERVO21_MIN|800|2200||PWM in microseconds||输出通道21 · 最小脉宽
SERVO21_REVERSED||||||输出通道21 · 反向
SERVO21_TRIM|800|2200||PWM in microseconds||输出通道21 · 中立脉宽
SERVO22_FUNCTION|||||B|输出通道22 · 功能分配
SERVO22_MAX|800|2200||PWM in microseconds||输出通道22 · 最大脉宽
SERVO22_MIN|800|2200||PWM in microseconds||输出通道22 · 最小脉宽
SERVO22_REVERSED||||||输出通道22 · 反向
SERVO22_TRIM|800|2200||PWM in microseconds||输出通道22 · 中立脉宽
SERVO23_FUNCTION|||||B|输出通道23 · 功能分配
SERVO23_MAX|800|2200||PWM in microseconds||输出通道23 · 最大脉宽
SERVO23_MIN|800|2200||PWM in microseconds||输出通道23 · 最小脉宽
SERVO23_REVERSED||||||输出通道23 · 反向
SERVO23_TRIM|800|2200||PWM in microseconds||输出通道23 · 中立脉宽
SERVO24_FUNCTION|||||B|输出通道24 · 功能分配
SERVO24_MAX|800|2200||PWM in microseconds||输出通道24 · 最大脉宽
SERVO24_MIN|800|2200||PWM in microseconds||输出通道24 · 最小脉宽
SERVO24_REVERSED||||||输出通道24 · 反向
SERVO24_TRIM|800|2200||PWM in microseconds||输出通道24 · 中立脉宽
SERVO25_FUNCTION|||||B|输出通道25 · 功能分配
SERVO25_MAX|800|2200||PWM in microseconds||输出通道25 · 最大脉宽
SERVO25_MIN|800|2200||PWM in microseconds||输出通道25 · 最小脉宽
SERVO25_REVERSED||||||输出通道25 · 反向
SERVO25_TRIM|800|2200||PWM in microseconds||输出通道25 · 中立脉宽
SERVO26_FUNCTION|||||B|输出通道26 · 功能分配
SERVO26_MAX|800|2200||PWM in microseconds||输出通道26 · 最大脉宽
SERVO26_MIN|800|2200||PWM in microseconds||输出通道26 · 最小脉宽
SERVO26_REVERSED||||||输出通道26 · 反向
SERVO26_TRIM|800|2200||PWM in microseconds||输出通道26 · 中立脉宽
SERVO27_FUNCTION|||||B|输出通道27 · 功能分配
SERVO27_MAX|800|2200||PWM in microseconds||输出通道27 · 最大脉宽
SERVO27_MIN|800|2200||PWM in microseconds||输出通道27 · 最小脉宽
SERVO27_REVERSED||||||输出通道27 · 反向
SERVO27_TRIM|800|2200||PWM in microseconds||输出通道27 · 中立脉宽
SERVO28_FUNCTION|||||B|输出通道28 · 功能分配
SERVO28_MAX|800|2200||PWM in microseconds||输出通道28 · 最大脉宽
SERVO28_MIN|800|2200||PWM in microseconds||输出通道28 · 最小脉宽
SERVO28_REVERSED||||||输出通道28 · 反向
SERVO28_TRIM|800|2200||PWM in microseconds||输出通道28 · 中立脉宽
SERVO29_FUNCTION|||||B|输出通道29 · 功能分配
SERVO29_MAX|800|2200||PWM in microseconds||输出通道29 · 最大脉宽
SERVO29_MIN|800|2200||PWM in microseconds||输出通道29 · 最小脉宽
SERVO29_REVERSED||||||输出通道29 · 反向
SERVO29_TRIM|800|2200||PWM in microseconds||输出通道29 · 中立脉宽
SERVO2_FUNCTION|||||B|输出通道2 · 功能分配
SERVO2_MAX|800|2200||PWM in microseconds||输出通道2 · 最大脉宽
SERVO2_MIN|800|2200||PWM in microseconds||输出通道2 · 最小脉宽
SERVO2_REVERSED||||||输出通道2 · 反向
SERVO2_TRIM|800|2200||PWM in microseconds||输出通道2 · 中立脉宽
SERVO30_FUNCTION|||||B|输出通道30 · 功能分配
SERVO30_MAX|800|2200||PWM in microseconds||输出通道30 · 最大脉宽
SERVO30_MIN|800|2200||PWM in microseconds||输出通道30 · 最小脉宽
SERVO30_REVERSED||||||输出通道30 · 反向
SERVO30_TRIM|800|2200||PWM in microseconds||输出通道30 · 中立脉宽
SERVO31_FUNCTION|||||B|输出通道31 · 功能分配
SERVO31_MAX|800|2200||PWM in microseconds||输出通道31 · 最大脉宽
SERVO31_MIN|800|2200||PWM in microseconds||输出通道31 · 最小脉宽
SERVO31_REVERSED||||||输出通道31 · 反向
SERVO31_TRIM|800|2200||PWM in microseconds||输出通道31 · 中立脉宽
SERVO32_FUNCTION|||||B|输出通道32 · 功能分配
SERVO32_MAX|800|2200||PWM in microseconds||输出通道32 · 最大脉宽
SERVO32_MIN|800|2200||PWM in microseconds||输出通道32 · 最小脉宽
SERVO32_REVERSED||||||输出通道32 · 反向
SERVO32_TRIM|800|2200||PWM in microseconds||输出通道32 · 中立脉宽
SERVO3_FUNCTION|||||B|输出通道3 · 功能分配
SERVO3_MAX|800|2200||PWM in microseconds||输出通道3 · 最大脉宽
SERVO3_MIN|800|2200||PWM in microseconds||输出通道3 · 最小脉宽
SERVO3_REVERSED||||||输出通道3 · 反向
SERVO3_TRIM|800|2200||PWM in microseconds||输出通道3 · 中立脉宽
SERVO4_FUNCTION|||||B|输出通道4 · 功能分配
SERVO4_MAX|800|2200||PWM in microseconds||输出通道4 · 最大脉宽
SERVO4_MIN|800|2200||PWM in microseconds||输出通道4 · 最小脉宽
SERVO4_REVERSED||||||输出通道4 · 反向
SERVO4_TRIM|800|2200||PWM in microseconds||输出通道4 · 中立脉宽
SERVO5_FUNCTION|||||B|输出通道5 · 功能分配
SERVO5_MAX|800|2200||PWM in microseconds||输出通道5 · 最大脉宽
SERVO5_MIN|800|2200||PWM in microseconds||输出通道5 · 最小脉宽
SERVO5_REVERSED||||||输出通道5 · 反向
SERVO5_TRIM|800|2200||PWM in microseconds||输出通道5 · 中立脉宽
SERVO6_FUNCTION|||||B|输出通道6 · 功能分配
SERVO6_MAX|800|2200||PWM in microseconds||输出通道6 · 最大脉宽
SERVO6_MIN|800|2200||PWM in microseconds||输出通道6 · 最小脉宽
SERVO6_REVERSED||||||输出通道6 · 反向
SERVO6_TRIM|800|2200||PWM in microseconds||输出通道6 · 中立脉宽
SERVO7_FUNCTION|||||B|输出通道7 · 功能分配
SERVO7_MAX|800|2200||PWM in microseconds||输出通道7 · 最大脉宽
SERVO7_MIN|800|2200||PWM in microseconds||输出通道7 · 最小脉宽
SERVO7_REVERSED||||||输出通道7 · 反向
SERVO7_TRIM|800|2200||PWM in microseconds||输出通道7 · 中立脉宽
SERVO8_FUNCTION|||||B|输出通道8 · 功能分配
SERVO8_MAX|800|2200||PWM in microseconds||输出通道8 · 最大脉宽
SERVO8_MIN|800|2200||PWM in microseconds||输出通道8 · 最小脉宽
SERVO8_REVERSED||||||输出通道8 · 反向
SERVO8_TRIM|800|2200||PWM in microseconds||输出通道8 · 中立脉宽
SERVO9_FUNCTION|||||B|输出通道9 · 功能分配
SERVO9_MAX|800|2200||PWM in microseconds||输出通道9 · 最大脉宽
SERVO9_MIN|800|2200||PWM in microseconds||输出通道9 · 最小脉宽
SERVO9_REVERSED||||||输出通道9 · 反向
SERVO9_TRIM|800|2200||PWM in microseconds||输出通道9 · 中立脉宽
SERVO_32_ENABLE||||||使产出17至31实现
SERVO_BLH_3DMASK|||||B|3D频道的BLHELI位像图
SERVO_BLH_AUTO|||||B|双热利通过车道自动安装多机机发动机
SERVO_BLH_BDMASK|||||B|双向弹射频道的BLHELI位图
SERVO_BLH_DEBUG||||||BLHELI调试级别
SERVO_BLH_MASK|||||B|布莱利海峡Bitmask
SERVO_BLH_OTYPE|||||B|BLHELI输出类型超载
SERVO_BLH_POLES|1|127|||B|布莱利机动波兰人
SERVO_BLH_PORT||||||管制港口
SERVO_BLH_RVMASK|||||B|逆向频道的BLHELI位图
SERVO_BLH_TEST||||||BLHELI内部界面测试
SERVO_BLH_TMOUT|0|300||seconds||布莱里协议超时
SERVO_BLH_TRATE|0|500||hertz||BLHELI遥测率
SERVO_DSHOT_ESC||||||塞尔沃DSHotESC类型
SERVO_DSHOT_RATE||||||塞尔沃 DSHot 输出率
SERVO_FTW_MASK|||||B|塞尔沃频道输出位图
SERVO_FTW_POLES|2|50||||电线杆
SERVO_FTW_RVMASK||||||塞尔沃频道逆向旋转位图
SERVO_GPIO_MASK|||||B|戴GPIO面具的Servo
SERVO_RATE|25|400||hertz||塞沃默认输出率
SERVO_RC_FS_MSK||||||塞尔沃·RC 失保面具
SERVO_ROB_POSMAX|0|4095||||机器人是servo 位置最大
SERVO_ROB_POSMIN|0|4095||||机械手Servo 位置分钟
SERVO_SBUS_RATE|25|250||hertz||SBUS 默认输出率
SERVO_VOLZ_MASK||||||频道比特马斯克
SERVO_VOLZ_RANGE||||degrees||旅行范围
SID_AXIS||||||系统识别轴
SID_F_START_HZ|0.01|100||hertz||系统识别启动频率
SID_F_STOP_HZ|0.01|100||hertz||系统识别停止频率
SID_MAGNITUDE||||||系统识别千兆字节
SID_T_FADE_IN|0|20||seconds||系统识别系统及时失效
SID_T_FADE_OUT|0|5||seconds||系统识别时间取消
SID_T_REC|0|255||seconds||系统识别总长度
SIMPLE||||||简单模式位图
SIM_ACC1_BIAS_X||||||仿真 · ACCEL 1偏向
SIM_ACC1_BIAS_Y||||||仿真 · ACCEL 1偏向
SIM_ACC1_BIAS_Z||||||仿真 · ACCEL 1偏向
SIM_ACC1_RND||||||仿真 · Accel 1 机动噪音因子
SIM_ACC1_SCAL_X||||||仿真 · Accel 1 缩放因数
SIM_ACC1_SCAL_Y||||||仿真 · Accel 1 缩放因数
SIM_ACC1_SCAL_Z||||||仿真 · Accel 1 缩放因数
SIM_ACC2_BIAS_X||||||仿真 · 2号机有偏差
SIM_ACC2_BIAS_Y||||||仿真 · 2号机有偏差
SIM_ACC2_BIAS_Z||||||仿真 · 2号机有偏差
SIM_ACC2_RND||||||仿真 · Accel 2 机动噪音因子
SIM_ACC2_SCAL_X||||||仿真 · Accel 2 缩放因数
SIM_ACC2_SCAL_Y||||||仿真 · Accel 2 缩放因数
SIM_ACC2_SCAL_Z||||||仿真 · Accel 2 缩放因数
SIM_ACC3_BIAS_X||||||仿真 · 3号机有偏差
SIM_ACC3_BIAS_Y||||||仿真 · 3号机有偏差
SIM_ACC3_BIAS_Z||||||仿真 · 3号机有偏差
SIM_ACC3_RND||||||仿真 · 3号机动噪音因数
SIM_ACC3_SCAL_X||||||仿真 · Accel 3 缩放因数
SIM_ACC3_SCAL_Y||||||仿真 · Accel 3 缩放因数
SIM_ACC3_SCAL_Z||||||仿真 · Accel 3 缩放因数
SIM_ACC4_BIAS_X||||||仿真 · 4号机的偏差
SIM_ACC4_BIAS_Y||||||仿真 · 4号机的偏差
SIM_ACC4_BIAS_Z||||||仿真 · 4号机的偏差
SIM_ACC4_RND||||||仿真 · Accel 4 机动车噪音因数
SIM_ACC4_SCAL_X||||||仿真 · Accel 4 缩放因数
SIM_ACC4_SCAL_Y||||||仿真 · Accel 4 缩放因数
SIM_ACC4_SCAL_Z||||||仿真 · Accel 4 缩放因数
SIM_ACC5_BIAS_X||||||仿真 · 5号机有偏差
SIM_ACC5_BIAS_Y||||||仿真 · 5号机有偏差
SIM_ACC5_BIAS_Z||||||仿真 · 5号机有偏差
SIM_ACC5_RND||||||仿真 · Accel 5 机动噪音因子
SIM_ACC5_SCAL_X||||||仿真 · Accel 4 缩放因数
SIM_ACC5_SCAL_Y||||||仿真 · Accel 4 缩放因数
SIM_ACC5_SCAL_Z||||||仿真 · Accel 4 缩放因数
SIM_ACCEL1_FAIL||||||仿真 · 失败
SIM_ACCEL2_FAIL||||||仿真 · 失败2
SIM_ACCEL3_FAIL||||||仿真 · 失败3
SIM_ACCEL4_FAIL||||||仿真 · 失败
SIM_ACCEL5_FAIL||||||仿真 · 失败
SIM_ACC_FAIL_MSK||||||仿真 · 加速度计失灵掩体
SIM_ACC_FILE_RW||||||仿真 · 文件进出加速度计数据
SIM_ADSB_ALT||||meters||仿真 · 另一架飞机的ADSB高度
SIM_ADSB_COUNT||||||仿真 · 高级审计和审计准则理事会飞机数目
SIM_ADSB_RADIUS||||meters||仿真 · 另一架飞机的ADSB半径标准标准
SIM_ADSB_TX||||||仿真 · ADSB 传输启动
SIM_ADSB_TYPES||||||仿真 · 模拟ADSB型面具
SIM_ARSPD2_FAIL||||||仿真 · 速度传感器故障
SIM_ARSPD2_FAILP||||pascal||仿真 · 高速传感器失灵压力
SIM_ARSPD2_PITOT||||pascal||第二空速管故障压力
SIM_ARSPD2_RATIO||||||仿真 · 高速速率
SIM_ARSPD2_SIGN||||||仿真 · 高速信号灯
SIM_ARSPD_FAIL||||||仿真 · 速度传感器故障
SIM_ARSPD_FAILP||||pascal||仿真 · 高速传感器失灵压力
SIM_ARSPD_PITOT||||pascal||空速管故障压力
SIM_ARSPD_RATIO||||||仿真 · 高速速率
SIM_ARSPD_SIGN||||||仿真 · 高速信号灯
SIM_BAR2_DELAY||||milliseconds||仿真 · 气压计延迟
SIM_BAR2_DISABLE||||||仿真 · 气压计失效
SIM_BAR2_DRIFT||||meters per second||仿真 · 气压高度漂移
SIM_BAR2_FREEZE||||||仿真 · 气压计冻结
SIM_BAR2_GLITCH||||meters||仿真 · 气压裂缝
SIM_BAR2_RND||||meters||仿真 · 气压计噪音
SIM_BAR2_WCF_BAK||||||仿真 · 风速系数落后
SIM_BAR2_WCF_DN||||||仿真 · 风速系数下降
SIM_BAR2_WCF_FWD||||||仿真 · 风速系数向前
SIM_BAR2_WCF_LFT||||||仿真 · 风速系数还剩
SIM_BAR2_WCF_RGT||||||仿真 · 风能系数右翼
SIM_BAR2_WCF_UP||||||仿真 · 风速系数上升
SIM_BAR3_DELAY||||milliseconds||仿真 · 气压计延迟
SIM_BAR3_DISABLE||||||仿真 · 气压计失效
SIM_BAR3_DRIFT||||meters per second||仿真 · 气压高度漂移
SIM_BAR3_FREEZE||||||仿真 · 气压计冻结
SIM_BAR3_GLITCH||||meters||仿真 · 气压裂缝
SIM_BAR3_RND||||meters||仿真 · 气压计噪音
SIM_BAR3_WCF_BAK||||||仿真 · 风速系数落后
SIM_BAR3_WCF_DN||||||仿真 · 风速系数下降
SIM_BAR3_WCF_FWD||||||仿真 · 风速系数向前
SIM_BAR3_WCF_LFT||||||仿真 · 风速系数还剩
SIM_BAR3_WCF_RGT||||||仿真 · 风能系数右翼
SIM_BAR3_WCF_UP||||||仿真 · 风速系数上升
SIM_BARO_COUNT|0|3||||仿真 · 男爵数数
SIM_BARO_DELAY||||milliseconds||仿真 · 气压计延迟
SIM_BARO_DISABLE||||||仿真 · 气压计失效
SIM_BARO_DRIFT||||meters per second||仿真 · 气压高度漂移
SIM_BARO_FREEZE||||||仿真 · 气压计冻结
SIM_BARO_GLITCH||||meters||仿真 · 气压裂缝
SIM_BARO_RND||||meters||仿真 · 气压计噪音
SIM_BARO_WCF_BAK||||||仿真 · 风速系数落后
SIM_BARO_WCF_DN||||||仿真 · 风速系数下降
SIM_BARO_WCF_FWD||||||仿真 · 风速系数向前
SIM_BARO_WCF_LFT||||||仿真 · 风速系数还剩
SIM_BARO_WCF_RGT||||||仿真 · 风能系数右翼
SIM_BARO_WCF_UP||||||仿真 · 风速系数上升
SIM_BATT_CAP_AH||||ampere hour||仿真 · 模拟电池容量
SIM_BATT_VOLTAGE||||volt||仿真 · 电池模拟电压
SIM_BAUDLIMIT_EN||||||仿真 · 遥测带宽限制
SIM_CAN_SRV_MSK||||||仿真 · CAN 服务站/ESC的遮罩
SIM_CAN_TYPE1||||||仿真 · 第一个 CAN 界面的 选项类型
SIM_CAN_TYPE2||||||仿真 · 第二个 CAN 界面的 选项类型
SIM_CLAMP_CH||||||仿真 · 模拟的 控制屏频道
SIM_DRIFT_SPEED||||||仿真 · 热流速度
SIM_DRIFT_TIME||||||仿真 · 热流时间
SIM_EFI_TYPE||||||仿真 · 电子燃料注射类型
SIM_ENGINE_FAIL||||||仿真 · 引擎故障遮罩
SIM_ENGINE_MUL||||milliseconds||仿真 · 引擎故障推力仪
SIM_ESC_ARM_RPM||||||仿真 · 武器时,ESC RPM
SIM_ESC_TELEM||||||仿真 · 模拟ESC遥测仪
SIM_FLOAT_EXCEPT||||||仿真 · 产生浮点例外
SIM_FLOW_DELAY||||milliseconds||仿真 · 延迟
SIM_FLOW_ENABLE||||||仿真 · 用户源启用
SIM_FLOW_POS_X||||meters||仿真 · 呼差波斯
SIM_FLOW_POS_Y||||meters||仿真 · 呼差波斯
SIM_FLOW_POS_Z||||meters||仿真 · 呼差波斯
SIM_FLOW_RATE||||hertz||仿真 · 用户流量率
SIM_FLOW_RND||||radians per second||仿真 · 呼声
SIM_GLD_BLN_BRST||||meters||仿真 · 气球爆裂高度
SIM_GLD_BLN_RATE||||meters per second||仿真 · 气球升升速率
SIM_GND_BEHAV||||||仿真 · 地面行为
SIM_GPS2_ACC||||||仿真 · GPS 2 准确度
SIM_GPS2_ALT_OFS||||meters||仿真 · GPS 2 高度偏移
SIM_GPS2_BYTELOS||||percent||仿真 · 2 个PGS 2 字节
SIM_GPS2_DISABLE||||||仿真 · GPS 2 已经失效
SIM_GPS2_DRFTALT||||meters||仿真 · 2 全球定位系统2 高度漂流
SIM_GPS2_GLTCH_X||||||仿真 · 2GPS Glitch 定位系统
SIM_GPS2_GLTCH_Y||||||仿真 · 2GPS Glitch 定位系统
SIM_GPS2_GLTCH_Z||||||仿真 · 2GPS Glitch 定位系统
SIM_GPS2_HDG||||||仿真 · 2号GPS正标题
SIM_GPS2_HZ||||hertz||仿真 · 2赫赫的全球定位系统
SIM_GPS2_JAM||||||仿真 · GPS干扰装置
SIM_GPS2_LAG_MS||||milliseconds||仿真 · 2号全球定位系统
SIM_GPS2_LCKTIME||||seconds||仿真 · GPS 2 锁定时间
SIM_GPS2_NOISE||||meters||仿真 · GPS 2 噪音
SIM_GPS2_NUMSATS||||||仿真 · 2 GPS Num卫星
SIM_GPS2_POS_X||||meters||仿真 · 2号定位
SIM_GPS2_POS_Y||||meters||仿真 · 2号定位
SIM_GPS2_POS_Z||||meters||仿真 · 2号定位
SIM_GPS2_TYPE||||||仿真 · 全球定位系统2型
SIM_GPS2_VERR_X||||||仿真 · 2 速度错误
SIM_GPS2_VERR_Y||||||仿真 · 2 速度错误
SIM_GPS2_VERR_Z||||||仿真 · 2 速度错误
SIM_GPS_ACC||||||仿真 · 1 精确度
SIM_GPS_ALT_OFS||||meters||仿真 · 1 高度偏移
SIM_GPS_BYTELOSS||||percent||仿真 · GPS字节损失
SIM_GPS_DISABLE||||||仿真 · 1号全球定位系统已失效
SIM_GPS_DRIFTALT||||meters||仿真 · 1 全球定位系统1 高度漂流
SIM_GPS_GLITCH_X||||||仿真 · GPS 1 Glitch 定位系统
SIM_GPS_GLITCH_Y||||||仿真 · GPS 1 Glitch 定位系统
SIM_GPS_GLITCH_Z||||||仿真 · GPS 1 Glitch 定位系统
SIM_GPS_HDG||||||仿真 · 1 导航系统1 方向
SIM_GPS_HZ||||hertz||仿真 · 全球定位系统1赫兹
SIM_GPS_JAM||||||仿真 · GPS干扰装置
SIM_GPS_LAG_MS||||milliseconds||仿真 · 1号全球定位系统
SIM_GPS_LOCKTIME||||seconds||仿真 · 1 锁定时间
SIM_GPS_LOG_NUM||||||仿真 · GPS 日志号
SIM_GPS_NOISE||||meters||仿真 · 1 GPS 1 噪音
SIM_GPS_NUMSATS||||||仿真 · 1 GPS Num卫星
SIM_GPS_POS_X||||meters||仿真 · 1号定位
SIM_GPS_POS_Y||||meters||仿真 · 1号定位
SIM_GPS_POS_Z||||meters||仿真 · 1号定位
SIM_GPS_TYPE||||||仿真 · 1型全球定位系统
SIM_GPS_VERR_X||||||仿真 · 1 加速度错误
SIM_GPS_VERR_Y||||||仿真 · 1 加速度错误
SIM_GPS_VERR_Z||||||仿真 · 1 加速度错误
SIM_GRPE_ENABLE||||||仿真 · Gripper servo Sim 启用/ 禁用
SIM_GRPE_PIN|0|15||||仿真 · 格里普尔的胸针
SIM_GRPS_ENABLE||||||仿真 · Gripper servo Sim 启用/ 禁用
SIM_GRPS_GRAB|1000|2000||PWM in microseconds||仿真 · 格里普·拉克·帕姆
SIM_GRPS_PIN|0|15||||仿真 · 格里普尔·瑟沃针
SIM_GRPS_RELEASE|1000|2000||PWM in microseconds||仿真 · 格里普尔释放PWM
SIM_GRPS_REVERSE||||||仿真 · 格利普尔近方向
SIM_GYR1_BIAS_X||||radians per second||仿真 · X轴的第一处热偏向
SIM_GYR1_BIAS_Y||||radians per second||仿真 · Y轴上的第一道热向偏向
SIM_GYR1_BIAS_Z||||radians per second||仿真 · Z轴上的第一次热偏向于热向
SIM_GYR1_RND||||||仿真 · 热1 动脉噪音因子
SIM_GYR1_SCALE_X||||||仿真 · 火花1级缩放因数
SIM_GYR1_SCALE_Y||||||仿真 · 火花1级缩放因数
SIM_GYR1_SCALE_Z||||||仿真 · 火花1级缩放因数
SIM_GYR2_BIAS_X||||radians per second||仿真 · X轴上的第二位热点偏差
SIM_GYR2_BIAS_Y||||radians per second||仿真 · Y轴上的第二位热偏向
SIM_GYR2_BIAS_Z||||radians per second||仿真 · Z轴上的第二位热点偏差
SIM_GYR2_RND||||||仿真 · 2 型热电波噪音因子
SIM_GYR2_SCALE_X||||||仿真 · 热2级比例系数
SIM_GYR2_SCALE_Y||||||仿真 · 热2级比例系数
SIM_GYR2_SCALE_Z||||||仿真 · 热2级比例系数
SIM_GYR3_BIAS_X||||radians per second||仿真 · X轴上的第三个热点偏差
SIM_GYR3_BIAS_Y||||radians per second||仿真 · Y轴上的第三个热点偏差
SIM_GYR3_BIAS_Z||||radians per second||仿真 · Z轴上的第三个热点偏差
SIM_GYR3_RND||||||仿真 · 3 型热电波噪音因子
SIM_GYR3_SCALE_X||||||仿真 · 3 冲洗因子
SIM_GYR3_SCALE_Y||||||仿真 · 3 冲洗因子
SIM_GYR3_SCALE_Z||||||仿真 · 3 冲洗因子
SIM_GYR4_BIAS_X||||radians per second||仿真 · X轴上的第四位热偏向
SIM_GYR4_BIAS_Y||||radians per second||仿真 · Y轴上的第四位热偏向
SIM_GYR4_BIAS_Z||||radians per second||仿真 · Z轴上的第四位热点偏差
SIM_GYR4_RND||||||仿真 · 4 型热4 型发动机噪音因子
SIM_GYR4_SCALE_X||||||仿真 · 4 位比例系数
SIM_GYR4_SCALE_Y||||||仿真 · 4 位比例系数
SIM_GYR4_SCALE_Z||||||仿真 · 4 位比例系数
SIM_GYR5_BIAS_X||||radians per second||仿真 · X轴上的第五位热点偏差
SIM_GYR5_BIAS_Y||||radians per second||仿真 · Y轴上的第五位热点偏差
SIM_GYR5_BIAS_Z||||radians per second||仿真 · Z轴上的第五根热偏向
SIM_GYR5_RND||||||仿真 · 5 型热电波噪音因子
SIM_GYR5_SCALE_X||||||仿真 · 5 位比例系数
SIM_GYR5_SCALE_Y||||||仿真 · 5 位比例系数
SIM_GYR5_SCALE_Z||||||仿真 · 5 位比例系数
SIM_GYR_FAIL_MSK||||||仿真 · 陀螺仪失败面具
SIM_GYR_FILE_RW||||||仿真 · 进入/取出文件的 Gyro 数据
SIM_IMUT_END||||||仿真 · 静脉温度结束
SIM_IMUT_FIXED||||||仿真 · IMU固定温度
SIM_IMUT_START||||||仿真 · 综合症候群开始发热
SIM_IMUT_TCONST||||||仿真 · 内温温度恒定时间
SIM_IMU_COUNT||||||仿真 · IMU数
SIM_IMU_ORIENT||||||仿真 · IMU定向
SIM_IMU_POS_X||||meters||仿真 · IMU 偏移
SIM_IMU_POS_Y||||meters||仿真 · IMU 偏移
SIM_IMU_POS_Z||||meters||仿真 · IMU 偏移
SIM_INIT_ALT_OFS||||||仿真 · 初始高度偏移
SIM_INIT_LAT_OFS||||||仿真 · 初始纬度偏移
SIM_INIT_LON_OFS||||||仿真 · 初始经度偏移
SIM_INS_THR_MIN||||||仿真 · 最低油门INS噪音
SIM_JSON_MASTER||||||仿真 · JSON 硕士生
SIM_LED_LAYOUT||||||仿真 · LED布局
SIM_LOOP_DELAY||||microseconds||仿真 · 每一个主环都额外延迟
SIM_MAG1_DEVID||||||仿真 · MAG1 设备识别码
SIM_MAG1_FAIL||||||仿真 · MAG1失败
SIM_MAG1_ORIENT||||||仿真 · MAG1 定向
SIM_MAG1_SCALING||||||仿真 · MAG1 缩放因数
SIM_MAG2_DEVID||||||仿真 · MAG2设备识别码
SIM_MAG2_FAIL||||||仿真 · MAG2失败
SIM_MAG2_ORIENT||||||仿真 · MAG2 定向
SIM_MAG2_SCALING||||||仿真 · MAG2 缩放因数
SIM_MAG3_DEVID||||||仿真 · MAG3 设备识别码
SIM_MAG3_FAIL||||||仿真 · MAG3 失败
SIM_MAG3_ORIENT||||||仿真 · MAG3 定向
SIM_MAG3_SCALING||||||仿真 · MAG3 缩放因数
SIM_MAG4_DEVID||||||仿真 · MAG2设备识别码
SIM_MAG5_DEVID||||||仿真 · MAG5 设备识别码
SIM_MAG6_DEVID||||||仿真 · MAG6 设备识别码
SIM_MAG7_DEVID||||||仿真 · MAG7 设备识别码
SIM_MAG8_DEVID||||||仿真 · MAG8 设备识别码
SIM_MAG_ALY_HGT||||meters||仿真 · 磁异常高度
SIM_MAG_DELAY||||milliseconds||仿真 · 测算延迟
SIM_MAG_RND||||||仿真 · 发动机噪音系数
SIM_MAG_SAVE_IDS||||||仿真 · 启动时保存 MAG 的变换
SIM_ODOM_ENABLE||||||仿真 · 失修功能启动
SIM_OH_MASK||||||仿真 · SIM-on-硬件输出启用遮罩
SIM_OH_RELAY_MSK||||||仿真 · SIM-on-硬件中继启用掩码
SIM_OPOS_ALT||||||仿真 · 原位置(高度)
SIM_OPOS_HDG||||||仿真 · 原职位(负责人)
SIM_OPOS_LAT||||||仿真 · 原始位置(纬度)
SIM_OPOS_LNG||||||仿真 · 原位置( 纬度)
SIM_OSD_COLUMNS|10|100||||仿真 · 模拟文本列的 OSD 编号
SIM_OSD_ROWS|10|100||||仿真 · 模拟文本行的 OSD 数
SIM_PIN_MASK||||||仿真 · 气相热核素模拟器
SIM_PLD_ALT_LIMIT|0|100||meters||仿真 · 精锐装置平流层
SIM_PLD_DIST_LIMIT|5|100||meters||仿真 · 普伦克兰装置横向范围
SIM_PLD_ENABLE||||||仿真 · Sim 启用/禁用
SIM_PLD_HEIGHT|0|10000||meters||仿真 · 普列克兰装置中心高度SITL来源
SIM_PLD_LAT|-90|90||degrees||仿真 · 普伦克兰装置中心纬度
SIM_PLD_LON|-180|180||degrees||仿真 · 柏兰装置中心经度
SIM_PLD_OPTIONS||||||仿真 · SIM_ 预设附加选项
SIM_PLD_ORIENT||||||仿真 · 普伦兰装置定向
SIM_PLD_RATE|0|200||hertz||仿真 · 预设装置更新速度
SIM_PLD_SHIP||||||仿真 · SIM -普罗克兰跟踪船
SIM_PLD_TYPE||||||仿真 · 原始设备光亮类型
SIM_PLD_YAW|-180|+180||degrees||仿真 · 北端的先天装置系统旋转
SIM_RATE_HZ||||hertz||仿真 · 循环率
SIM_RC_CHANCOUNT||||||仿真 · RC 频道计数
SIM_RC_FAIL||||||仿真 · 模拟的RC信号故障
SIM_RFL_OPTS||||||仿真 · 飞行轴心选项
SIM_SB_ALT_TARG||||meters||仿真 · 高度目标
SIM_SB_ARM_LEN||||meters||仿真 · 长长
SIM_SB_CLMB_RT||||meters per second||仿真 · 目标攀升率
SIM_SB_COL||||meters||仿真 · 升降中心
SIM_SB_DRAG_FWD||||||仿真 · 向前拖动
SIM_SB_DRAG_SIDE||||||仿真 · 向后拖动方向
SIM_SB_DRAG_UP||||||仿真 · 向上拖动
SIM_SB_FLR||||||仿真 · 自由升降率
SIM_SB_HMASS||||kilograms||模拟氦气质量
SIM_SB_MASS||||kilograms||仿真 · 质量
SIM_SB_MOI_PITCH||||||仿真 · 投球时的惯性时刻
SIM_SB_MOI_ROLL||||||仿真 · 惯性时刻在横滚
SIM_SB_MOI_YAW||||||仿真 · 偏航角
SIM_SB_MOT_ANG||||degrees||仿真 · 运动角
SIM_SB_MOT_THST||||Newtons||仿真 · 发动机推进
SIM_SB_WVANE||||meters||模拟迎风偏移
SIM_SB_YAW_RT||||degrees per second||仿真 · 粗速走来走去
SIM_SERVO_DELAY||||seconds||仿真 · 塞沃延迟
SIM_SERVO_FILTER||||hertz||仿真 · 滤波器
SIM_SERVO_SPEED||||seconds||仿真 · 瑟沃速度
SIM_SHOVE_TIME||||milliseconds||仿真 · 推车时间长度
SIM_SHOVE_X||||meters per square second||仿真 · 加速推x
SIM_SHOVE_Y||||meters per square second||仿真 · 加速推你
SIM_SHOVE_Z||||meters per square second||仿真 · 加速推子z
SIM_SLUP_DRAG|0|10||meters||仿真 · 超额有效载荷拖动系数
SIM_SLUP_ENABLE||||||仿真 · Sung Payload Sim 启用/ 禁用
SIM_SLUP_LINELEN|0|100||meters||仿真 · 超载有效载荷线长度
SIM_SLUP_SYSID|0|255||||仿真 · 双重有效载荷MAVLink系统识别码
SIM_SLUP_WEIGHT|0|15||kilograms||仿真 · 超载重量
SIM_SONAR_GLITCH|0|1||||仿真 · 声纳小故障的不易分解
SIM_SONAR_RND||||||仿真 · 声纳噪音因素
SIM_SONAR_ROT||||||仿真 · 声纳旋转
SIM_SONAR_SCALE||||meters per volt||仿真 · 声纳转换比例尺
SIM_SPEEDUP|1|10||||仿真 · 希姆加速
SIM_SPR_ENABLE||||||仿真 · Sim 喷雾器启动/禁用
SIM_SPR_PUMP|0|15||||仿真 · 喷雾泵针
SIM_SPR_SPIN|0|15||||仿真 · 喷雾喷雾器螺旋桨针
SIM_TEMP_BFACTOR||||||仿真 · 气温系数
SIM_TEMP_BRD_OFF||||degrees Celsius||仿真 · 体温(巴罗)
SIM_TEMP_START||||degrees Celsius||仿真 · 开始温度
SIM_TEMP_TCONST||||degrees Celsius||仿真 · 温暖的时间不变
SIM_TERRAIN||||||仿真 · 地力启动
SIM_THML_SCENARI||||||仿真 · 热场景
SIM_TIDE_DIR||||degrees||仿真 · 潮流方向
SIM_TIDE_SPEED||||meters per second||仿真 · 潮汐速度
SIM_TIME_JITTER||||microseconds||仿真 · 循环时间紧张
SIM_TWIST_TIME||||milliseconds||仿真 · 时间到了
SIM_TWIST_X||||radians per square second||仿真 · 转动X
SIM_TWIST_Y||||radians per square second||仿真 · 转动你
SIM_TWIST_Z||||radians per square second||仿真 · 垂直分量
SIM_UART_LOSS||||percent||仿真 · UART字节损失百分比
SIM_VIB_MOT_HMNC||||||仿真 · 汽车口音
SIM_VIB_MOT_MASK||||||仿真 · 机动面具
SIM_VIB_MOT_MAX||||hertz||仿真 · 最大电动振动频率
SIM_VIB_MOT_MULT||||||仿真 · 振动发动机尺寸
SIM_VICON_FAIL||||||仿真 · SITL 病毒失败
SIM_VICON_GLIT_X||||meters||仿真 · SITL 维康位置 北面有故障
SIM_VICON_GLIT_Y||||meters||仿真 · SITL 维康位置 东侧有故障
SIM_VICON_GLIT_Z||||meters||仿真 · SITL 维康位置故障
SIM_VICON_POS_X|0|10||meters||仿真 · 前面方向的车辆上SITL 影像位置
SIM_VICON_POS_Y|0|10||meters||仿真 · SITL 飞行器上向右方向的 静脉定位
SIM_VICON_POS_Z|0|10||meters||仿真 · SITL 向下方向的车辆上方的 静脉定位
SIM_VICON_TMASK||||||仿真 · SITL 病毒型面具
SIM_VICON_VGLI_X||||meters per second||仿真 · 北SITL 维康速度故障
SIM_VICON_VGLI_Y||||meters per second||仿真 · 东SITL 维康速度故障
SIM_VICON_VGLI_Z||||meters per second||仿真 · 电动电动速度故障
SIM_VICON_YAW|0|360||degrees||仿真 · SITL 在地框中以 SITL 维可 yaw 角度
SIM_VICON_YAWERR|-180|180||degrees||仿真 · SITL 维康雅错误
SIM_WAVE_AMP||||meters||仿真 · 波幅的波动
SIM_WAVE_DIR||||degrees||仿真 · 挥波方向
SIM_WAVE_ENABLE||||||仿真 · 波浪启用
SIM_WAVE_LENGTH||||meters||仿真 · 浪长
SIM_WAVE_SPEED||||meters per second||仿真 · 波浪速度
SIM_WIND_DIR||||degrees||仿真 · 模拟方向风从这里传来
SIM_WIND_DIR_Z||||degrees||仿真 · 模拟风向垂直方向
SIM_WIND_SPD||||meters per second||仿真 · 模拟风速
SIM_WIND_T||||||仿真 · 风速特征类型
SIM_WIND_TC||||seconds||仿真 · 风速变化时间不变
SIM_WIND_TURB||||meters per second||仿真 · 模拟风向变异
SIM_WIND_T_ALT||||meters||仿真 · 风向高度
SIM_WIND_T_COEF||||||仿真 · 线性风弯曲科夫
SIM_WOW_PIN||||||仿真 · 轮子皮的重量
SPRAY_ENABLE||||||喷雾器启用/禁用
SPRAY_PUMP_MIN|0|100||percent||泵速最低
SPRAY_PUMP_RATE|0|100||percent||更新频率
SPRAY_SPEED_MIN|0|1000||centimeters per second||速度最低
SPRAY_SPINNER|1000|2000||milliseconds||旋转速度
SR0_ADSB|0|50||hertz|B|遥测端口0 · 航空监视频率
SR0_EXTRA1|0|50|||B|遥测端口0 · 附加消息一频率
SR0_EXTRA2|0|50||hertz|B|遥测端口0 · 附加消息二频率
SR0_EXTRA3||||||遥测端口0 · 附加消息三频率
SR0_EXT_STAT|0|50||hertz|B|遥测端口0 · 扩展状态频率
SR0_PARAMS|0|50||hertz|B|遥测端口0 · 参数消息频率
SR0_POSITION|0|50||hertz|B|遥测端口0 · 位置消息频率
SR0_RAW_CTRL|0|50||hertz|B|遥测端口0 · 控制量频率
SR0_RAW_SENS|0|50||hertz|B|遥测端口0 · 原始传感器频率
SR0_RC_CHAN|0|50||hertz|B|遥测端口0 · 遥控数据频率
SR1_ADSB|0|50||hertz|B|遥测端口1 · 航空监视频率
SR1_EXTRA1|0|50|||B|遥测端口1 · 附加消息一频率
SR1_EXTRA2|0|50||hertz|B|遥测端口1 · 附加消息二频率
SR1_EXTRA3||||||遥测端口1 · 附加消息三频率
SR1_EXT_STAT|0|50||hertz|B|遥测端口1 · 扩展状态频率
SR1_PARAMS|0|50||hertz|B|遥测端口1 · 参数消息频率
SR1_POSITION|0|50||hertz|B|遥测端口1 · 位置消息频率
SR1_RAW_CTRL|0|50||hertz|B|遥测端口1 · 控制量频率
SR1_RAW_SENS|0|50||hertz|B|遥测端口1 · 原始传感器频率
SR1_RC_CHAN|0|50||hertz|B|遥测端口1 · 遥控数据频率
SR2_ADSB|0|50||hertz|B|遥测端口2 · 航空监视频率
SR2_EXTRA1|0|50|||B|遥测端口2 · 附加消息一频率
SR2_EXTRA2|0|50||hertz|B|遥测端口2 · 附加消息二频率
SR2_EXTRA3||||||遥测端口2 · 附加消息三频率
SR2_EXT_STAT|0|50||hertz|B|遥测端口2 · 扩展状态频率
SR2_PARAMS|0|50||hertz|B|遥测端口2 · 参数消息频率
SR2_POSITION|0|50||hertz|B|遥测端口2 · 位置消息频率
SR2_RAW_CTRL|0|50||hertz|B|遥测端口2 · 控制量频率
SR2_RAW_SENS|0|50||hertz|B|遥测端口2 · 原始传感器频率
SR2_RC_CHAN|0|50||hertz|B|遥测端口2 · 遥控数据频率
SR3_ADSB|0|50||hertz|B|遥测端口3 · 航空监视频率
SR3_EXTRA1|0|50|||B|遥测端口3 · 附加消息一频率
SR3_EXTRA2|0|50||hertz|B|遥测端口3 · 附加消息二频率
SR3_EXTRA3||||||遥测端口3 · 附加消息三频率
SR3_EXT_STAT|0|50||hertz|B|遥测端口3 · 扩展状态频率
SR3_PARAMS|0|50||hertz|B|遥测端口3 · 参数消息频率
SR3_POSITION|0|50||hertz|B|遥测端口3 · 位置消息频率
SR3_RAW_CTRL|0|50||hertz|B|遥测端口3 · 控制量频率
SR3_RAW_SENS|0|50||hertz|B|遥测端口3 · 原始传感器频率
SR3_RC_CHAN|0|50||hertz|B|遥测端口3 · 遥控数据频率
SR4_ADSB|0|50||hertz|B|遥测端口4 · 航空监视频率
SR4_EXTRA1|0|50|||B|遥测端口4 · 附加消息一频率
SR4_EXTRA2|0|50||hertz|B|遥测端口4 · 附加消息二频率
SR4_EXTRA3||||||遥测端口4 · 附加消息三频率
SR4_EXT_STAT|0|50||hertz|B|遥测端口4 · 扩展状态频率
SR4_PARAMS|0|50||hertz|B|遥测端口4 · 参数消息频率
SR4_POSITION|0|50||hertz|B|遥测端口4 · 位置消息频率
SR4_RAW_CTRL|0|50||hertz|B|遥测端口4 · 控制量频率
SR4_RAW_SENS|0|50||hertz|B|遥测端口4 · 原始传感器频率
SR4_RC_CHAN|0|50||hertz|B|遥测端口4 · 遥控数据频率
SR5_ADSB|0|50||hertz|B|遥测端口5 · 航空监视频率
SR5_EXTRA1|0|50|||B|遥测端口5 · 附加消息一频率
SR5_EXTRA2|0|50||hertz|B|遥测端口5 · 附加消息二频率
SR5_EXTRA3||||||遥测端口5 · 附加消息三频率
SR5_EXT_STAT|0|50||hertz|B|遥测端口5 · 扩展状态频率
SR5_PARAMS|0|50||hertz|B|遥测端口5 · 参数消息频率
SR5_POSITION|0|50||hertz|B|遥测端口5 · 位置消息频率
SR5_RAW_CTRL|0|50||hertz|B|遥测端口5 · 控制量频率
SR5_RAW_SENS|0|50||hertz|B|遥测端口5 · 原始传感器频率
SR5_RC_CHAN|0|50||hertz|B|遥测端口5 · 遥控数据频率
SR6_ADSB|0|50||hertz|B|遥测端口6 · 航空监视频率
SR6_EXTRA1|0|50|||B|遥测端口6 · 附加消息一频率
SR6_EXTRA2|0|50||hertz|B|遥测端口6 · 附加消息二频率
SR6_EXTRA3||||||遥测端口6 · 附加消息三频率
SR6_EXT_STAT|0|50||hertz|B|遥测端口6 · 扩展状态频率
SR6_PARAMS|0|50||hertz|B|遥测端口6 · 参数消息频率
SR6_POSITION|0|50||hertz|B|遥测端口6 · 位置消息频率
SR6_RAW_CTRL|0|50||hertz|B|遥测端口6 · 控制量频率
SR6_RAW_SENS|0|50||hertz|B|遥测端口6 · 原始传感器频率
SR6_RC_CHAN|0|50||hertz|B|遥测端口6 · 遥控数据频率
SRTL_ACCURACY|0|10||meters||SmartRTL 精确度
SRTL_OPTIONS||||||智能智能选择
SRTL_POINTS|0|500|||B|SmartRTL 路径上最大点数的点数
STAT_BOOTCNT|||||R|靴子伯爵
STAT_FLTTIME||||seconds|R|飞行时间总算
STAT_RESET||||seconds|R|统计重置时间
STAT_RUNTIME||||seconds|R|完全运行时间
SUPER_SIMPLE||||||超级简单模式
SURFTRAK_MODE|||||B|水陆跟踪模式
SURFTRAK_TC|0|5||seconds||水下跟踪过滤时间常数
SYSID_ENFORCE||||||GCS 系统强制执行
SYSID_MYGCS|1|255||||地面站系统编号
SYSID_THISMAV|1|255||||本机系统编号
TCAL_BARO_EXP|||||R|温度校准气压计计前列
TCAL_ENABLED||||||温度校准启动
TCAL_TEMP_MAX||||degrees Celsius|R|温度校准最高可学到温度
TCAL_TEMP_MIN||||degrees Celsius|R|温度校准分钟学习温度
TELEM_DELAY|0|30||seconds||遥测启动延迟
TEMP1_A0||||||温度传感器1 · 常数项
TEMP1_A1||||||温度传感器1 · 一阶系数
TEMP1_A2||||||温度传感器1 · 二阶系数
TEMP1_A3||||||温度传感器1 · 三阶系数
TEMP1_A4||||||温度传感器1 · 四阶系数
TEMP1_A5||||||温度传感器1 · 五阶系数
TEMP1_ADDR|0|127|||B|温度传感器1 · 地址
TEMP1_BUS|0|3|||B|温度传感器1 · 总线
TEMP1_PIN||||||温度传感器1 · 引脚
TEMP1_SRC||||||温度传感器1 · 来源
TEMP1_SRC_ID||||||温度传感器1 · 来源编号
TEMP1_TYPE|||||B|温度传感器1 · 类型
TEMP2_A0||||||温度传感器2 · 常数项
TEMP2_A1||||||温度传感器2 · 一阶系数
TEMP2_A2||||||温度传感器2 · 二阶系数
TEMP2_A3||||||温度传感器2 · 三阶系数
TEMP2_A4||||||温度传感器2 · 四阶系数
TEMP2_A5||||||温度传感器2 · 五阶系数
TEMP2_ADDR|0|127|||B|温度传感器2 · 地址
TEMP2_BUS|0|3|||B|温度传感器2 · 总线
TEMP2_PIN||||||温度传感器2 · 引脚
TEMP2_SRC||||||温度传感器2 · 来源
TEMP2_SRC_ID||||||温度传感器2 · 来源编号
TEMP2_TYPE|||||B|温度传感器2 · 类型
TEMP3_A0||||||温度传感器3 · 常数项
TEMP3_A1||||||温度传感器3 · 一阶系数
TEMP3_A2||||||温度传感器3 · 二阶系数
TEMP3_A3||||||温度传感器3 · 三阶系数
TEMP3_A4||||||温度传感器3 · 四阶系数
TEMP3_A5||||||温度传感器3 · 五阶系数
TEMP3_ADDR|0|127|||B|温度传感器3 · 地址
TEMP3_BUS|0|3|||B|温度传感器3 · 总线
TEMP3_PIN||||||温度传感器3 · 引脚
TEMP3_SRC||||||温度传感器3 · 来源
TEMP3_SRC_ID||||||温度传感器3 · 来源编号
TEMP3_TYPE|||||B|温度传感器3 · 类型
TEMP4_A0||||||温度传感器4 · 常数项
TEMP4_A1||||||温度传感器4 · 一阶系数
TEMP4_A2||||||温度传感器4 · 二阶系数
TEMP4_A3||||||温度传感器4 · 三阶系数
TEMP4_A4||||||温度传感器4 · 四阶系数
TEMP4_A5||||||温度传感器4 · 五阶系数
TEMP4_ADDR|0|127|||B|温度传感器4 · 地址
TEMP4_BUS|0|3|||B|温度传感器4 · 总线
TEMP4_PIN||||||温度传感器4 · 引脚
TEMP4_SRC||||||温度传感器4 · 来源
TEMP4_SRC_ID||||||温度传感器4 · 来源编号
TEMP4_TYPE|||||B|温度传感器4 · 类型
TEMP5_A0||||||温度传感器5 · 常数项
TEMP5_A1||||||温度传感器5 · 一阶系数
TEMP5_A2||||||温度传感器5 · 二阶系数
TEMP5_A3||||||温度传感器5 · 三阶系数
TEMP5_A4||||||温度传感器5 · 四阶系数
TEMP5_A5||||||温度传感器5 · 五阶系数
TEMP5_ADDR|0|127|||B|温度传感器5 · 地址
TEMP5_BUS|0|3|||B|温度传感器5 · 总线
TEMP5_PIN||||||温度传感器5 · 引脚
TEMP5_SRC||||||温度传感器5 · 来源
TEMP5_SRC_ID||||||温度传感器5 · 来源编号
TEMP5_TYPE|||||B|温度传感器5 · 类型
TEMP6_A0||||||温度传感器6 · 常数项
TEMP6_A1||||||温度传感器6 · 一阶系数
TEMP6_A2||||||温度传感器6 · 二阶系数
TEMP6_A3||||||温度传感器6 · 三阶系数
TEMP6_A4||||||温度传感器6 · 四阶系数
TEMP6_A5||||||温度传感器6 · 五阶系数
TEMP6_ADDR|0|127|||B|温度传感器6 · 地址
TEMP6_BUS|0|3|||B|温度传感器6 · 总线
TEMP6_PIN||||||温度传感器6 · 引脚
TEMP6_SRC||||||温度传感器6 · 来源
TEMP6_SRC_ID||||||温度传感器6 · 来源编号
TEMP6_TYPE|||||B|温度传感器6 · 类型
TEMP7_A0||||||温度传感器7 · 常数项
TEMP7_A1||||||温度传感器7 · 一阶系数
TEMP7_A2||||||温度传感器7 · 二阶系数
TEMP7_A3||||||温度传感器7 · 三阶系数
TEMP7_A4||||||温度传感器7 · 四阶系数
TEMP7_A5||||||温度传感器7 · 五阶系数
TEMP7_ADDR|0|127|||B|温度传感器7 · 地址
TEMP7_BUS|0|3|||B|温度传感器7 · 总线
TEMP7_PIN||||||温度传感器7 · 引脚
TEMP7_SRC||||||温度传感器7 · 来源
TEMP7_SRC_ID||||||温度传感器7 · 来源编号
TEMP7_TYPE|||||B|温度传感器7 · 类型
TEMP8_A0||||||温度传感器8 · 常数项
TEMP8_A1||||||温度传感器8 · 一阶系数
TEMP8_A2||||||温度传感器8 · 二阶系数
TEMP8_A3||||||温度传感器8 · 三阶系数
TEMP8_A4||||||温度传感器8 · 四阶系数
TEMP8_A5||||||温度传感器8 · 五阶系数
TEMP8_ADDR|0|127|||B|温度传感器8 · 地址
TEMP8_BUS|0|3|||B|温度传感器8 · 总线
TEMP8_PIN||||||温度传感器8 · 引脚
TEMP8_SRC||||||温度传感器8 · 来源
TEMP8_SRC_ID||||||温度传感器8 · 来源编号
TEMP8_TYPE|||||B|温度传感器8 · 类型
TEMP9_A0||||||温度传感器9 · 常数项
TEMP9_A1||||||温度传感器9 · 一阶系数
TEMP9_A2||||||温度传感器9 · 二阶系数
TEMP9_A3||||||温度传感器9 · 三阶系数
TEMP9_A4||||||温度传感器9 · 四阶系数
TEMP9_A5||||||温度传感器9 · 五阶系数
TEMP9_ADDR|0|127|||B|温度传感器9 · 地址
TEMP9_BUS|0|3|||B|温度传感器9 · 总线
TEMP9_PIN||||||温度传感器9 · 引脚
TEMP9_SRC||||||温度传感器9 · 来源
TEMP9_SRC_ID||||||温度传感器9 · 来源编号
TEMP9_TYPE|||||B|温度传感器9 · 类型
TEMP_LOG||||||伐木
TERRAIN_CACHE_SZ|0|128||||地铁缓冲器大小
TERRAIN_ENABLE||||||地势数据启动
TERRAIN_MARGIN|0.05|50000||meters||接受幅度
TERRAIN_OFS_MAX|0|50||meters||以最大幅度偏移地面参考量
TERRAIN_OPTIONS||||||地势选择
TERRAIN_SPACING||||meters||地网间距
THROW_ALT_MAX||||meters||抛出模式最大高度
THROW_ALT_MIN||||meters||抛掷模式最低高度
THROW_MOT_START||||||发现扔石之前先启动马达
THROW_NEXTMODE||||||丢弃模式的追踪模式
THROW_TYPE||||||类型类型
THR_DZ|0|300||PWM in microseconds||喉咙死亡区
TKOFF_RPM_MAX|0|10000||||登机检查RPM最大值
TKOFF_RPM_MIN|0|10000||||最低起飞检查时间
TKOFF_SLEW_TIME|0.25|5.0||seconds||起飞时的慢速油门时间
TKOFF_THR_MAX|0.0|0.9||||起飞时最大速度起飞 起飞时起降
TMODE_ACTION1||||||行动模式1
TMODE_ACTION2||||||2. 行动模式2
TMODE_ACTION3||||||行动3模式
TMODE_ACTION4||||||4. 行动模式4
TMODE_ACTION5||||||行动模式5
TMODE_ACTION6||||||行动6模式
TMODE_ENABLE||||||模式启动
TMODE_FLAGS||||||模式旗帜
TMODE_LEFT||||||左方模式左方动作
TMODE_LEFT_LONG||||||模式留下了很长的动作
TMODE_LOAD_FILT|0|100||||装入测试滤波器
TMODE_LOAD_MUL|0|1||||装荷测试乘数
TMODE_LOAD_TYPE||||||装入测试类型
TMODE_MODE1||||||模式第一模式
TMODE_MODE2||||||第二模式模式 亚历克斯·科德曼 亚历克斯·科德曼 亚历克斯·科德曼 纽约州
TMODE_RIGHT||||||正确的动作模式
TMODE_TMAX|0|1||||最大推力乘数
TMODE_TMIN|0|1||||最小推进倍增
TMODE_TRIM_AUTO|0|100||||自动修剪限制
TMODE_VMAX|0|5||||输出限制的最大电压
TMODE_VMIN|0|5||||限制产出的最小电压
TUNE||||||6频道 6 塔宁
TUNE_MAX||||||最高调试
TUNE_MIN||||||最低调试
VISO_DELAY_MS|0|250||milliseconds||视觉odophy传感器延迟
VISO_ORIENT||||||视觉强力摄像头定向
VISO_POS_M_NSE|0.1|10.0||meters||视觉odo度量位置噪音
VISO_POS_X|-5|5||meters||视像镜X位置偏移
VISO_POS_Y|-5|5||meters||视像odo测定相机 Y 位置偏移
VISO_POS_Z|-5|5||meters||视像odographic相机Z位置位置
VISO_QUAL_MIN|-1|100||percent||视觉观察最低质量
VISO_SCALE||||||视觉odo量度比例系数
VISO_TYPE|||||B|视觉odographic相机连接类型
VISO_VEL_M_NSE|0.05|5.0||meters per second||视觉odo测量速度的噪音
VISO_YAW_M_NSE|0.05|1.0||radians||视觉观察测重器测量噪音
VTX_BAND||||||视频传送乐队
VTX_CHANNEL|0|7||||视频传送频道
VTX_ENABLE||||||是否启用了视频传输器
VTX_FREQ|1000|6000|||R|视频传输频率
VTX_MAX_POWER|25|1000||||视频传输器 Max Power 级别
VTX_OPTIONS||||||视频传输选项
VTX_POWER|1|1000||||视频传输电源水平
WINCH_OPTIONS||||||温奇的选项
WINCH_POS_P|0.01|10.0||||温奇控制位置错误 P收益
WINCH_RATE_MAX|0|10||meters per second||温奇部署或收回最高费率
WINCH_TYPE||||||温奇特
WPNAV_ACCEL|50|500||centimeters per square second||航点导航 · 加速路段
WPNAV_ACCEL_C|0|500||centimeters per square second||航点导航 · 车道角加速
WPNAV_ACCEL_Z|50|500||centimeters per square second||航点导航 · 垂直加速航道
WPNAV_JERK|1|20||meters per cubic second||航点导航 · 路口的混蛋
WPNAV_RADIUS|5|1000||centimeters||航点导航 · 中途半径
WPNAV_RFND_USE||||||航点导航 · 路点特派团使用射线员进行地形跟踪
WPNAV_SPEED|10|2000||centimeters per second||航点导航 · 水平速度目标
WPNAV_SPEED_DN|10|500||centimeters per second||航点导航 · 中继跳跃速度目标
WPNAV_SPEED_UP|10|1000||centimeters per second||航点导航 · 中途攀登速度目标
WPNAV_TER_MARGIN|0.1|100||meters||航点导航 · 航道地道沿海拔边距
WP_NAVALT_MIN|0|5||||最低航行高度
WP_YAW_BEHAVIOR||||||访问期间的雅乌行为
WVANE_ANG_MIN|0|10||degrees||气象微小角度
WVANE_ENABLE||||||启用
WVANE_GAIN|0.5|4||||天气好景
WVANE_HGT_MIN|0|50||meters||天气最优的时空高度
WVANE_LAND||||||着陆控制
WVANE_OPTIONS||||||天气预报选项
WVANE_SPD_MAX|0|50||meters per second||超速超速地面速度
WVANE_TAKEOFF||||||起飞控制
WVANE_VELZ_MAX|0|5||meters per second||超速垂直速度
ZIGZ_AUTO_ENABLE||||||ZigZag 自动启用/禁用
ZIGZ_DIRECTION||||||齐格扎格汽车的侧向方向
ZIGZ_LINE_NUM|-1|32767||||线路总数
ZIGZ_SIDE_DIST|0.1|100||meters||ZigZag汽车的侧侧距离
ZIGZ_SPRAYER||||||齐格扎格的自动喷雾器
ZIGZ_WP_DELAY|0|127||seconds||zigzag 中点的延迟"""
