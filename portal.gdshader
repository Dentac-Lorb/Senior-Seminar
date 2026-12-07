shader_type canvas_item;

uniform float radius;
uniform vec4 color;
uniform vec2 center;

void vertex() {
	// Called for every vertex the material is visible on.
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
	float dist = distance(FRAGCOORD.xy, center) - radius * 7.0/8.0 + (radius/8.0 * sin(8.0*theta));
	COLOR.rgb = color.rgb;
	COLOR.a = 0.5 * smoothstep(0, 2, -dist);
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
