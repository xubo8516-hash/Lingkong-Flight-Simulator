shader_type spatial;
render_mode alpha_to_coverage, cull_disabled, diffuse_lambert_wrap, specular_disabled;
uniform sampler2D atlas : source_color, filter_linear_mipmap, repeat_disable;
uniform vec2 breeze;
varying vec3 leaf_color;
varying vec3 leaf_normal;
void vertex() {
 vec3 offset=MODEL_MATRIX[3].xyz;
 float near_weight=1.-smoothstep(12.,55.,distance(offset,CAMERA_POSITION_WORLD));
 VERTEX.xz+=breeze*.011*sin(TIME*1.28+offset.z+VERTEX.y*.72)*smoothstep(2.,8.,VERTEX.y)*near_weight;
 float hue=fract(sin(dot(offset.xz,vec2(.654,1.319)))*781.62);
 // Stable clump variation follows the local canopy instead of the camera.
 float dapple=sin(dot(VERTEX,vec3(1.76,1.32,2.27))+hue*6.28);
 float shade=mix(.61,1.12,smoothstep(2.8,9.8,VERTEX.y))*(1.+.106*dapple);
 float crown=smoothstep(3.,8.,VERTEX.y);
 VERTEX.xz+=vec2(hue-.5, .31-hue)*crown*.74;
 VERTEX.y+=crown*(.19*dapple+.26*(hue-.5));
 if (VERTEX.y<1.85) shade=.88;
 leaf_color=shade*mix(vec3(.71,.92,.67),vec3(1.04,1.01,.76),hue);
 vec3 radial=normalize(vec3(VERTEX.x, max(.26,VERTEX.y-4.6),VERTEX.z));
 leaf_normal=normalize((MODELVIEW_MATRIX*vec4(.7*radial+vec3(0.,.73,0.),0.)).xyz);
}
void fragment(){
 vec4 v=texture(atlas,UV,0.16);
 ALPHA=v.a;
 ALPHA_SCISSOR_THRESHOLD=.38;
 ALPHA_ANTIALIASING_EDGE=.26;
 ALPHA_TEXTURE_COORDINATE=UV*vec2(textureSize(atlas,0));
 float luma=dot(v.rgb,vec3(.21,.72,.07));
 ALBEDO=max(vec3(.0),mix(vec3(luma),v.rgb,1.11))*leaf_color;
 EMISSION=ALBEDO*vec3(.052,.059,.041);
 NORMAL=normalize(leaf_normal);
 ROUGHNESS=.92;
}
