shader_type spatial;
render_mode cull_disabled, diffuse_burley;
uniform sampler2D albedo_map : source_color,filter_linear_mipmap_anisotropic,repeat_enable;
uniform sampler2D detail : filter_linear_mipmap,repeat_enable;
uniform sampler2D bump_map : hint_normal,filter_linear_mipmap_anisotropic,repeat_enable;
uniform vec4 tint : source_color;
uniform int mode;
uniform int weather;
varying vec3 position;
void vertex(){position=(MODEL_MATRIX*vec4(VERTEX,1.)).xyz;}
float hash(vec2 p){
 vec3 v=fract(vec3(p.xyx)*.1031);
 v+=dot(v,v.yzx+33.33);
 return fract((v.x+v.y)*v.z);
}
float noise2(vec2 x){
 vec2 f=fract(x),i=floor(x);
 f=f*f*(3.-2.*f);
 return mix(mix(hash(i),hash(i+vec2(1.,0.)),f.x),mix(hash(i+vec2(0.,1.)),hash(i+1.),f.x),f.y);
}
void fragment(){
 vec2 p=position.xz;
 float grain=texture(detail,p*.26).r;
 float tone=noise2(p*.24)*.6+noise2(p*1.9)*.4;
 vec3 base=texture(albedo_map,UV).rgb*tint.rgb;
 ROUGHNESS=.86;
 if(mode==1){
  float upland=smoothstep(4.,86.,position.y);
  float patch=noise2(p*.012)*.6+noise2(p*.052)*.4;
  float slope=1.-abs((mat3(INV_VIEW_MATRIX)*NORMAL).y);
  vec3 meadow=mix(vec3(.035,.093,.018),vec3(.169,.248,.064),tone+.24*(grain-.5));
  vec3 woods=mix(vec3(.009,.058,.032),vec3(.089,.196,.048),patch*.84+.16*tone);
  ALBEDO=mix(meadow,woods,.9*upland);
  ALBEDO=mix(ALBEDO,vec3(.143,.117,.073)*(.84+patch*.4),smoothstep(.32,.64,slope));
 }else if(mode==2){
  float n=noise2(p*vec2(.75,3.2))+.44*noise2(p*vec2(1.7,8.));
  ALBEDO=mix(vec3(.013,.062,.067),vec3(.057,.178,.152),.54*noise2(p*.026)+.16*n);
  ROUGHNESS=.19+.085*tone;
  METALLIC=.24;
  NORMAL=normalize(NORMAL+vec3((n-.7)*.064,.06*(tone-.5),.01));
 }else if(mode==3 || mode==4){
  NORMAL_MAP=texture(bump_map,UV).xyz;
  NORMAL_MAP_DEPTH=mode==3 ? 1.27 : .64;
  float fade=.86+.19*tone+.09*noise2(p*.084);
  if(mode==3){
   vec2 seams=abs(fract((p+vec2(0.,10.))/vec2(10.,20.)+.5)-.5)*vec2(10.,20.);
   float edge=min(seams.x,seams.y);
   fade*=.92+.14*hash(floor((p+vec2(0.,10.))/vec2(10.,20.)));
   fade*=.76+.24*smoothstep(.0,.18,edge+grain*.07);
   fade*=.67+.33*smoothstep(.0,1.5,min(20.-abs(p.x),40.-abs(p.y)));
  }
  vec2 grit=texture(detail,p*1.37).rg;
  if(mode==3){
   float closeup=1.-smoothstep(8.,38.,distance(CAMERA_POSITION_WORLD,position));
   NORMAL_MAP.xy+=(grit-.48)*.19*closeup;
   fade*=.74+.13*grain+.15*noise2(p*.4)+closeup*(grit.r-.46)*.28;
  }
  ALBEDO=base*fade;
  ROUGHNESS=.54+.27*tone+.14*grit.r;
 }else if(mode==5){
  ALBEDO=tint.rgb*(.67+.23*tone+.14*grain);
 }else{
  float row=sin(p.y*3.6+p.x*.93);
  ALBEDO=base*(.89+.21*tone+.15*row);
 }
 if(weather==1 && mode!=2){ALBEDO*=.68;ROUGHNESS=.18+.24*tone;}
 if(weather==2 && mode!=2 && mode!=5){ALBEDO=mix(ALBEDO,vec3(.78,.83,.89),.34+.45*tone);}
}
