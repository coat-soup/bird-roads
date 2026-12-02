shader_type spatial;
render_mode depth_draw_opaque, cull_disabled;

uniform sampler2D noise;
uniform sampler3D displacement_noise;

uniform vec3 tint : source_color = vec3(1.0);

uniform float displacement_strength = 1.0;

void vertex() {
	vec3 world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	
	VERTEX = VERTEX + NORMAL * texture(displacement_noise, world_pos).r * 0.3 * displacement_strength;
}


void fragment() {
	ALPHA_SCISSOR_THRESHOLD = 0.5;
	ALBEDO = tint * COLOR.rgb;
	float dissolve = texture(noise, UV).r + 0.5;
	ALPHA = dissolve * COLOR.a;
}
