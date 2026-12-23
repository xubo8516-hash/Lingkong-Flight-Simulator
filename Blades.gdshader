shader_type spatial;
render_mode cull_disabled, diffuse_lambert_wrap, specular_disabled;
uniform vec3 wind;
varying vec3 blade;
void vertex(){
 vec3 p=MODEL_MATRIX[3].xyz;
 float t=clamp(VERTEX.y*6.,0.,1.);
 float f=sin(dot(p.xz,vec2(3.41,6.1)));
 float fade=1.-smoothstep(19.,32.,distance(p,CAMERA_POSITION_WORLD));
 VERTEX.y*=fade;
 vec3 offset=wind*.006*(1.+.28*sin(TIME*3.+p.x*.83+p.z*.61));
 VERTEX+=(transpose(mat3(MODEL_MATRIX))*offset)*t*t*fade;
 blade=mix(vec3(.055,.10,.016),vec3(.27,.37,.098),t)*(.83+.19*f);
 NORMAL=vec3(0.,1.,0.);
}
void fragment(){ALBEDO=blade; EMISSION=blade*.63; ROUGHNESS=.96;}
