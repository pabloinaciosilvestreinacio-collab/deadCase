shader_type spatial;
uniform sampler2D fabric : source_color, filter_linear_mipmap;
uniform sampler2D weave : hint_normal, filter_linear_mipmap;
uniform vec3 dye : source_color;
uniform float seed;
uniform bool heavy;

float noise_at(vec2 uv) {
	vec2 p = floor(uv);
	vec2 f = smoothstep(vec2(0.),vec2(1.),fract(uv));
	vec4 x = dot(p, vec2(1.,57.)) + vec4(0.,1.,57.,58.) + seed;
	vec4 h = fract(sin(x)*4375.15);
	return mix(mix(h.x,h.y,f.x),mix(h.z,h.w,f.x),f.y);
}

void fragment() {
	vec3 cloth = texture(fabric,UV).rgb;
	float stain = noise_at(UV*9.)*.56 + noise_at(UV*37.)*.29 + noise_at(UV*141.)*.15;
	float dust = smoothstep(.48,.78,stain);
	vec3 worn = mix(cloth*dye, vec3(.115,.059,.027)*(.18+cloth),dust*.88);
	if (heavy) {
		// Zonas do atlas m158. O tecido de alta visibilidade acompanha as dobras.
		float luma = dot(cloth,vec3(.21,.72,.07));
		float panel = step(.295,UV.x)*step(UV.x,.707)*step(UV.y,.682);
		float stripes = 1.-smoothstep(.014,.017,abs(abs(UV.y-.4)-.11));
		vec3 canvas = vec3(.59,.152,.036)*clamp(.15+9.*luma,.12,1.);
		canvas = mix(canvas,vec3(.71,.68,.46),stripes*.82);
		worn = mix(worn,canvas,panel*(1.-dust*.78));
	}
	ALBEDO = worn;
	NORMAL_MAP = texture(weave,UV).rgb;
	ROUGHNESS = mix(.89,.56,dust);
}
