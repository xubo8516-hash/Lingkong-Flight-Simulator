shader_type sky;
uniform sampler2D panorama : source_color, filter_linear, repeat_enable;
uniform float overcast=0.;
void sky() {
 vec3 hdr=texture(panorama,SKY_COORDS).rgb;
 float elevation=smoothstep(-.05,.75,EYEDIR.y);
 float intensity=dot(hdr,vec3(.2126,.7152,.0722));
 float cloud=smoothstep(.18,.58,intensity)*smoothstep(.03,.21,hdr.r/max(.1,hdr.b)-.37);
 vec3 air=mix(vec3(.52,.74,.94),vec3(.055,.25,.61),sqrt(elevation));
 vec3 color=mix(hdr*1.14,air,.36*(1.-cloud));
 color=mix(color,vec3(1.0,.984,.96)*min(intensity*1.25,1.2),cloud*.53);
 vec3 grey=vec3(.66,.76,.84)*(.33+min(.57,intensity));
 // The compatibility renderer expects display-referred output here.
 color=mix(color,vec3(.79,.89,1.),.17*(1.-elevation));
 color=pow(max(color,vec3(.0001)),vec3(.74));
 COLOR=mix(color,grey,overcast);
}