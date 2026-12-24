extends RefCounted
# 遥控器通用识别与校准工具。只做数值处理，不依赖场景和节点。
# SM600 等 USB 模拟遥控器在不同档位下轴顺序可能不同，这里按“实际推杆”识别。

const AXIS_COUNT=8
const STICK_COUNT=4

static func normalized_name(s:String)->String:
    return s.to_upper().replace(" ","").replace("-","").replace("_","")

static func is_sm600(s:String)->bool:
    var n=normalized_name(s)
    for key in ["SM600","FLYSKY","FS-SM","PHOENIX","REFLEX"]:
        if n.find(key)>=0:return true
    return false

static func sm600_index(names:Array)->int:
    for i in names.size():
        if is_sm600(str(names[i])):return i
    return -1

static func axis_value(raw:float,center:float,span:float,sgn:float)->float:
    if span<=0.01:return 0.
    var v=(raw-center)*sgn/span
    v=clampf(v,-1.,1.)
    if absf(v)<.06:return 0.
    return signf(v)*(absf(v)-.06)/.94

static func axis_value_range(raw:float,center:float,neg_span:float,pos_span:float,sgn:float)->float:
    if pos_span<=0.01 or neg_span<=0.01:return 0.
    var v=(raw-center)*sgn
    v=v/pos_span if v>=0. else v/neg_span
    v=clampf(v,-1.,1.)
    if absf(v)<.06:return 0.
    return signf(v)*(absf(v)-.06)/.94

static func detect_axis(start:Array,peak:Array)->Dictionary:
    var best_axis=0
    var best_delta=0.
    for i in range(mini(start.size(),peak.size())):
        var d=absf(float(peak[i])-float(start[i]))
        if d>best_delta:
            best_delta=d
            best_axis=i
    var delta=float(peak[best_axis])-float(start[best_axis]) if best_axis<peak.size() and best_axis<start.size() else 0.
    return {"axis":best_axis,"sign":1. if delta>=0. else -1.,"travel":best_delta}

static func center_of(lo:float,hi:float,fallback:float)->float:
    if hi-lo<0.5:return fallback
    return (lo+hi)*.5

static func span_of(lo:float,hi:float,fallback:float=1.)->float:
    var half=(hi-lo)*.5
    if half<0.25:return fallback
    return minf(half,1.5)

static func compact_axis_text(value:float)->String:
    return "%+.2f"%clampf(value,-1.,1.)
