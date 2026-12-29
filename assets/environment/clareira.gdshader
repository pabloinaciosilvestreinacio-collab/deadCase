shader_type spatial;
uniform sampler2D soil : source_color, repeat_enable, filter_linear_mipmap;
uniform sampler2D litter : source_color, repeat_enable, filter_linear_mipmap;
uniform sampler2D relief : hint_normal, repeat_enable, filter_linear_mipmap;
varying vec2 terrain;

void vertex(){
	terrain = VERTEX.xz;
}

void fragment(){
	vec2 p = terrain;
	vec3 dirt = texture(soil,p*0.32).rgb;
	vec3 leaves = texture(litter,p*0.23).rgb;
	float wear = texture(soil,p*0.083).r;
	float border = max(abs(p.x)/8.0,abs(p.y)/6.5);
	float edge = smoothstep(0.57,1.05,border + wear*0.33);
	float bend = max(0.0,-p.x-1.6);
	float track = abs(abs(p.y+1.0-bend*bend*0.075+wear*0.09)-0.9);
	float groove = 1.0-smoothstep(0.08,0.20,track);
	float tread = smoothstep(0.3,0.8,sin((p.x+track*0.72)*32.0));
	float wet = smoothstep(0.11,0.21,wear+0.055*groove);
	ALBEDO = mix(dirt*vec3(0.36,0.31,0.25),leaves*0.46,edge)*(1.0-groove*(0.27+0.19*tread));
	NORMAL_MAP = texture(relief,p*0.32).rgb;
	NORMAL_MAP_DEPTH = 0.85-0.5*wet;
	ROUGHNESS = mix(0.92,0.42,wet);
}
