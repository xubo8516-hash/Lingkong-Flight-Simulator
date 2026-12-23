shader_type spatial;
render_mode cull_disabled;
uniform sampler2D art : source_color, filter_linear_mipmap_anisotropic, repeat_disable;
uniform int part;
varying vec3 local;
void vertex(){ local=VERTEX; }
void fragment(){
 vec2 uv;
 if(part==1){
  float u=(local.z+.85)/1.79;
  float v=(.525-local.y)/.408;
  if(local.x>0.0 && u>.54 && u<.95){u=1.47-u;}
  uv=vec2(u,v);
 }else{
  uv=vec2(abs(local.x)/1.625,(.56-local.z)/.43);
  if(local.x>0. && uv.x>.19 && uv.x<.65)uv.x=.87-uv.x;
 }
 ALBEDO=texture(art,uv).rgb*.73;
 ROUGHNESS=.49;
 SPECULAR=.27;
}
