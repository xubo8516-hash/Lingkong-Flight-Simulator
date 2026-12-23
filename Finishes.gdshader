shader_type spatial;
render_mode cull_disabled;
uniform vec4 tone : source_color;
uniform int kind;
varying vec3 p;
void vertex(){p=(MODEL_MATRIX*vec4(VERTEX,1.)).xyz;}
float rand2(vec2 x){
 vec3 u=fract(vec3(x.xyx)*.1031);
 u+=dot(u,u.yzx+33.33);
 return fract((u.x+u.y)*u.z);
}
float noise2(vec2 x){
 vec2 i=floor(x),f=fract(x);
 f=f*f*(3.-2.*f);
 return mix(mix(rand2(i),rand2(i+vec2(1,0)),f.x),mix(rand2(i+vec2(0,1)),rand2(i+1.),f.x),f.y);
}
void fragment(){
 if(kind==1){
  vec2 q=UV*vec2(44.,5.);
  float stripe=noise2(q+2.1*noise2(q*.27));
  float detail=noise2(q*3.);
  float level=.68+stripe*.41+detail*.19;
  ALBEDO=tone.rgb*level*.79;
  ROUGHNESS=.93;
 }else if(kind==2){
  vec2 q=vec2(p.x+p.z*.3,p.y)*vec2(92.,4.5);
  float s=noise2(q+noise2(q*.28)*2.);
  ALBEDO=tone.rgb*(.76+.33*s+.095*noise2(q*.1));
  ROUGHNESS=.56;
 }else{
  vec3 r=reflect(-VIEW,NORMAL);
  r=mat3(INV_VIEW_MATRIX)*r;
  float k=.07*noise2(r.xz*19.)+.19*noise2(r.xz*6.);
  float sky=smoothstep(k-.12,k+.07,r.y);
  vec3 glass=mix(vec3(.082,.114,.11),vec3(.45,.57,.65),sky);
  float glint=pow(1.-clamp(dot(NORMAL,VIEW),0.,1.),4.);
  ALBEDO=mix(tone.rgb,glass,.42);
  EMISSION=glass*(.075+glint*.13);
  METALLIC=.29;
  ROUGHNESS=.21;
 }
}
