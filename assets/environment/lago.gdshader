shader_type spatial;
render_mode shadows_disabled, cull_disabled, diffuse_burley, specular_schlick_ggx;
uniform sampler2D waves : hint_normal, repeat_enable, filter_linear_mipmap;
varying vec2 water_uv;
void vertex() {
	water_uv = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz * 0.09;
}
void fragment() {
	vec3 a = texture(waves, water_uv + vec2(TIME*0.008, TIME*0.003)).rgb;
	vec3 b = texture(waves, water_uv*1.73 - vec2(TIME*0.005, TIME*0.007)).rgb;
	
	
	NORMAL_MAP = mix(a, b, 0.4);
	NORMAL_MAP_DEPTH = 0.55;
	float fresnel = pow(1.0-max(dot(NORMAL, VIEW), 0.0), 3.0);
	ALBEDO = mix(vec3(0.065, 0.125, 0.112), vec3(0.17, 0.23, 0.25), fresnel) * (0.92 + 0.08 * mix(a.r, b.g, 0.4));
	ROUGHNESS = 0.24;
	METALLIC = 0.15;
}


