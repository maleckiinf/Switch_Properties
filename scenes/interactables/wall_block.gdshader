shader_type spatial;

uniform vec4 base_color : source_color =
    vec4(1.0, 1.0, 1.0, 1.0);

uniform vec4 top_color : source_color =
    vec4(1.0, 1.0, 1.0, 1.0);

void fragment() {
    vec3 world_normal =
        normalize((INV_VIEW_MATRIX * vec4(NORMAL, 0.0)).xyz);

    if (world_normal.y > 0.9) {
        ALBEDO = top_color.rgb;
	}
	else if (world_normal.y < -0.9) {
        ALBEDO = top_color.rgb;
    } else {
        ALBEDO = base_color.rgb;
    }
}