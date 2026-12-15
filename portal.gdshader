shader_type canvas_item;

uniform float radius;
uniform vec4 color;
uniform vec2 center;
uniform float time;

void vertex() {
	// Called for every vertex the material is visible on.
}

float sinstar(vec2 offset, float rad, float rotation){
	float theta;
	if (offset.x == 0.0){
		theta = PI/2.0;
		if (offset.y < 0.0){
			theta *= 3.0;
		}
	} else {
		theta = atan(offset.y/offset.x);
	}
	theta += rotation;
	float dist = distance(offset, vec2(0.0)) - rad * 7.0/8.0 + (rad/8.0 * sin(8.0*theta));
	return dist;
}

void fragment() {
	vec2 offset = FRAGCOORD.xy - center;
	float theta;
	if (offset.x == 0.0){
		theta = PI/2.0;
		if (offset.y < 0.0){
			theta *= 3.0;
		}
	} else {
		theta = atan(offset.y/offset.x);
	}
	//float theta = asin((FRAGCOORD.x - center.x)/radius);
	float dist = sinstar(offset, radius, time);
	float dist2 = sinstar(offset, radius * 0.8, time * -0.79);
	float dist3 = sinstar(offset, radius * 0.5, time * 1.13);
	COLOR.rgb = color.rgb;
	COLOR.a = 0.25 * smoothstep(0, 2, -dist) + 0.25 * smoothstep(0, 2, -dist2) + 0.25 * smoothstep(0, 2, -dist3);
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
