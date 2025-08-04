shader_type canvas_item;

uniform float radius = 64.0;
uniform float intensity = 1.0;
uniform vec4 light_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);

void fragment() {
    float dist = length(UV - vec2(0.5));
    float falloff = clamp(1.0 - dist * 2.0, 0.0, 1.0);
    falloff = pow(falloff, 3.0); // exponential falloff

    COLOR = light_color * falloff * intensity;
}
