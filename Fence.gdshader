shader_type spatial;
render_mode cull_disabled, shadows_disabled;
varying vec2 coord;
void vertex() {
 coord = VERTEX.xy;
}
void fragment() {
 vec2 cell = coord / 0.06;
 vec2 footprint = max(fwidth(cell), vec2(0.0001));
 vec2 gap = abs(fract(cell+0.5)-0.5);
 vec2 wire = (1.0 - smoothstep(vec2(0.0), max(footprint, vec2(0.06)), gap)) * min(vec2(1.), 0.073/footprint);
 float coverage = 1.0 - (1.0-wire.x)*(1.0-wire.y);
 ALBEDO = vec3(0.35,0.30,0.14);
 ROUGHNESS = 0.87;
 ALPHA = mix(coverage,0.10,smoothstep(0.28,0.8,max(footprint.x,footprint.y))) * (1.0-smoothstep(35.0,90.0,length(VERTEX)));
}
