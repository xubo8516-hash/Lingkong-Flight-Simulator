extends RefCounted
# Chinese teaching notes. Names not simulated locally are labelled separately.
const AXES=["横滚","俯仰","偏航"]
const PID=[
 ["角度比例 P","把角度误差换算为目标角速度。增大时回正更快，过大可能冲过目标或来回摆动。减小后响应变缓。"],
 ["角速度比例 P","按当前角速度误差纠偏。增大时跟杆更紧，过大可能连续振荡。减小后响应较慢，抗扰能力下降。"],
 ["角速度积分 I","累积持续的角速度误差。增大能更快抵消偏载，过大可能回中拖尾或慢摆。过小可能留下偏差。"],
 ["角速度微分 D","根据角速度变化提供阻尼。适当增大能减小超调，过大会放大快速变化并引起抖动。减小则制动较弱。"],
 ["角速度前馈 FF","按目标角速度提前给出力矩。增大后起动更直接，过大可能超调。减小后更依赖反馈纠正误差。"],
 ["积分输出上限","限制积分项最多能给出的纠偏量。增大可抵消较大偏载，但可能延长回正。减小可减少积累，过小则纠偏不足。"],
 ["目标速率滤波","设定目标角速度的低通截止频率。频率越高指令越直接，降低可让动作更平顺，但会增加延迟。"],
 ["误差滤波","限制角速度误差中的高频成分。降低截止频率能减弱噪声，也会延后纠偏。零表示旁路。"],
 ["微分滤波","设定微分项的截止频率。增大时制动更及时，也更容易受高频干扰。过低会增加相位滞后。"],
 ["目标变化前馈","按目标角速度的变化率预先给出力矩。增大时起动和刹停更强，过大会产生尖峰。零关闭此项。"],
 ["比例与微分限幅","限制比例与微分合计输出幅度。正值越小，限幅越早，响应可能变迟缓。零表示不限幅。"]
]
const SCALE=["速率总增益 K","同时缩放速率环的比例、积分和微分增益。增大能加强纠偏，过大可能出现快速振荡。减小则整体变缓。"]
const CORE={
 "ANGLE_MAX":["最大倾斜角","单位为百分之一度。增大使满杆能倾斜得更多，水平加速更强，保持高度需要更多推力。"],
 "MPC_MAN_TILT_MAX":["手动最大倾角","增大使横滚和俯仰满杆的倾角更大，水平加速更强。减小会限制机身倾斜。"],
 "ATC_INPUT_TC":["姿态指令时间常数","增大使横滚与俯仰的指令过渡更柔和，减小则跟杆更快。"],
 "PILOT_Y_RATE":["手动最大偏航速率","增大使同样的方向杆量产生更快的转向，减小则有利于精细转向。"],
 "PILOT_Y_RATE_TC":["偏航平滑时间","增大后转向加减速更平缓，减小后起转和停止更直接。"],
 "PILOT_SPEED_UP":["最大上升速度","限制满油门时的目标爬升速度。增大可爬升更快，实际速度还受推力限制。"],
 "PILOT_SPEED_DN":["最大下降速度","增大后下拉油门时下降更快。此台架中零表示沿用最大上升速度。"],
 "PSC_VELZ_P":["垂直速度比例 P","把垂直速度误差换算成加速度。增大时升降跟随更快，过大可能引起高度起伏。"],
 "MOT_THST_HOVER":["悬停推力估计","表示维持悬停所需的归一化推力。高估时容易上浮，低估时可能掉高。"],
 "MPC_THR_MIN":["最小推力","限制最低推力。提高下限会减少下降余量，降低后可更快下降。"],
 "MPC_THR_MAX":["最大推力","限制可用总推力。降低会减小爬升和倾斜保高能力。过低可能无法悬停。"],
 "MPC_ACC_UP_MAX":["最大上升加速度","增大允许更快建立上升速度，减小可缓和起升和下降刹停。"],
 "MPC_ACC_DOWN_MAX":["最大下降加速度","增大允许更快向下加速，减小会使下降起步和上升刹停更平缓。"]
}
const ALIAS={"MPC_MAN_Y_MAX":"PILOT_Y_RATE","MPC_MAN_Y_TAU":"PILOT_Y_RATE_TC","MPC_Z_VEL_MAX_UP":"PILOT_SPEED_UP","MPC_THR_HOVER":"MOT_THST_HOVER","MPC_Z_VEL_P_ACC":"PSC_VELZ_P"}
static func make(t):
 var notes=CORE.duplicate()
 for key in ALIAS:notes[key]=CORE[ALIAS[key]]
 notes["MPC_Z_VEL_MAX_DN"]=["最大下降速度","增大后下拉油门时的目标下降速度更大，减小可限制下降速度。"]
 for axis in 3:
  var ids=t.names(axis)
  for k in ids.size():
   var row=PID[k] if not t.firmware or k<5 else (SCALE if k==5 else PID[5])
   notes[ids[k]]=[AXES[axis]+" · "+row[0],row[1]]
  var lim=["ATC_RATE_R_MAX","ATC_RATE_P_MAX","ATC_RATE_Y_MAX"][axis] if not t.firmware else ["MC_ROLLRATE_MAX","MC_PITCHRATE_MAX","MC_YAWRATE_MAX"][axis]
  notes[lim]=[AXES[axis]+" · 角速度上限","增大可允许转动更快。降低后会更早限制大角度指令的转动速度。"+("零取消该限制。" if not t.firmware else "")]
  notes[["MPC_XY_MAN_EXPO","MPC_Z_MAN_EXPO","MPC_YAW_EXPO"][axis]]=[["水平杆","升降杆","方向杆"][axis]+"指数曲线","调节杆量在中位附近的灵敏度。数值增大时小杆量响应更柔和，两端最大指令不变。"]
 return notes
static func effect(id,r):
 if "R" in r[5]:return "此值由设备或固件报告，只能用于核对状态。不可手动调整。"
 if id.begins_with("OSD") and (id.ends_with("_X") or id.ends_with("_Y")):
  return "调整画面上该读数的位置。数值增加时向"+("右" if id.ends_with("_X") else "下")+"移动，减小时反向移动。需先开启对应显示项。"
 if id.begins_with("RC") and id.ends_with("_DZ"):return "增大死区能过滤摇杆回中抖动，但需要更大的杆量才会产生响应。"
 if id.ends_with("_REVERSED"):return "切换输入或输出的正反方向。改变后同样的指令会产生相反的动作。"
 if id.ends_with("_CAPACITY"):return "决定满电容量基准。容量填得偏高会高估可用电量，填得偏低会提早提示不足。"
 if "_POS_" in id or id.begins_with("CA_ROTOR") and "_P" in id:return "定义组件相对于机身参考点的位置。改变数值会改变所用位置补偿或力臂，方向按机体坐标系解释。"
 if "_NOISE" in id:return "设置估计器采用的噪声量。增大测量噪声通常会降低该观测在融合中的权重。"
 if id.ends_with("_GAIN"):return "增大系数会放大对应环节的输出，减小会削弱该环节的响应。调整前核对对象与单位。"
 if "_BAUD" in id:return "设置接口通信速率。通信双方必须使用兼容的速率，选错时可能无法解析数据。"
 if id.ends_with("_ID") or id.ends_with("_ADDR"):return "按设备或节点编号选择通信对象。更改会改变匹配关系，编号大小不影响性能。"
 if id.ends_with("_EN") or "ENABLE" in id:return "控制此功能是否启用。关闭后对应功能不参与运行，部分项目需要重启。"
 if "_MASK" in id or "_OPTS" in id or "_OPTIONS" in id:return "各二进制位选择独立功能，可组合使用。改变数值会切换对应选项。"
 if "_FUNC" in id or "_TYPE" in id or "_MODE" in id or "_PROTOCOL" in id:return "按固件枚举选择功能、类型或工作方式。编号大小不代表效果强弱。"
 if "_MAX" in id or "_MIN" in id:return "修改允许范围的边界，达到边界时会限制输出或触发对应判断。"
 if "_DELAY" in id or "_TIME" in id:return "决定等待或持续时间。时间越长，该条件需要保持更久才会生效。"
 if "_OFFSET" in id or "_OFFS" in id or "_TRIM" in id:return "修正基准值或零点。偏移不当会造成读数或输出出现固定偏差。"
 if "_FREQ" in id or "_HZ" in id:return "调整对应频率。更高的更新频率通常增加处理负荷，滤波器频率会改变通过的信号范围。"
 if id.ends_with("_P"):return "比例增益决定当前误差产生多强的纠正量。增大时跟随更快，过大可能过冲或振荡。"
 if id.ends_with("_I"):return "更大的积分增益能更快消除持续误差，也可能加大超调或低频摆动。"
 if id.ends_with("_D"):return "增大微分项会加强对快速变化的响应，过高会放大噪声。"
 if id.ends_with("_X") or id.ends_with("_Y") or id.ends_with("_Z"):return "设定相应轴向的分量。更改符号会改变方向，实际效果取决于该设备所用的坐标系。"
 return "按固件定义的单位或选项设置。该项的具体影响取决于模块与机型，当前没有验证增减效果。"
