shader_type canvas_item;

uniform float radius;
uniform vec4 color;
uniform vec2 center;

void vertex() {
	// Called for every vertex the material is visible on.
}

vec4 get_color(float dist) {
	float alpha = smoothstep(0, 2, -dist);
	float rim = smoothstep(-radius/5.0 -2.0, -radius/5.0, dist);
	float grad = -dist/radius;
	float darken = max(rim, grad);
	vec4 c = vec4(color.rgb, alpha);
	vec4 darker = vec4(color.rgb / 1.5, alpha);
	return mix(darker, c, darken);
}

void fragment() {
	float dist = distance(FRAGCOORD.xy, center) - radius;
	COLOR = get_color(dist);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
