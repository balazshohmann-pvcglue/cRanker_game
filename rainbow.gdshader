
shader_type canvas_item;

uniform float speed = 0.5;
uniform float frequency = 3.0;
uniform float angle : hint_range(0.0, 360.0) = 90.0;

void fragment() {
    float angle_rad = radians(angle);

    vec2 direction = vec2(
        cos(angle_rad),
        sin(angle_rad)
    );

    float hue = dot(UV - vec2(0.5), direction) * frequency
        - TIME * speed;

    vec3 rainbow = vec3(
        0.5 + 0.5 * cos(TAU * hue),
        0.5 + 0.5 * cos(TAU * (hue - 0.333)),
        0.5 + 0.5 * cos(TAU * (hue - 0.666))
    );

    vec4 original = texture(TEXTURE, UV);

    COLOR = vec4(rainbow, original.a);
}
