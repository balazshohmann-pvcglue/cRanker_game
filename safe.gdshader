
shader_type canvas_item;

uniform sampler2D safe_pattern : repeat_enable;
uniform float horizontal_padding : hint_range(0.0, 1.0) = 0.2;

uniform vec4 fill_color : source_color = vec4(0.2, 0.8, 0.35, 0.20);
uniform vec4 text_color : source_color = vec4(0.5, 1.0, 0.6, 0.45);
uniform vec4 border_color : source_color = vec4(0.05, 0.25, 0.1, 0.8);

uniform vec2 zone_size = vec2(400.0, 300.0);

uniform float scroll_speed = 0.15;
uniform float text_scale = 3.0;

uniform float border_width = 5.0;
uniform float wave_amplitude = 2.0;
uniform float wave_frequency = 0.035;
uniform float wave_speed = 1.5;

void fragment() {
    
    /// Diagonally scrolling pattern
    vec2 pattern_uv = UV * zone_size / 100.0 * text_scale;

    pattern_uv += vec2(
        TIME * scroll_speed,
        TIME * scroll_speed * 0.7
    );

    // Stagger every second row
    float row = floor(pattern_uv.y);
    pattern_uv.x += mod(row, 2.0) * 0.5;

    // Horizontal spacing without squishing the texture
    float cell_width = 1.0 + horizontal_padding;
    float cell_x = mod(pattern_uv.x, cell_width);

    float pattern = 0.0;

    if (cell_x < 1.0) {
        vec2 sample_uv = pattern_uv;
        sample_uv.x = cell_x;

        pattern = texture(safe_pattern, sample_uv).a;
    }





    // Base fill and text
    vec4 result = fill_color;
    result.rgb = mix(result.rgb, text_color.rgb, pattern);
    result.a = max(result.a, pattern * text_color.a);

    // Distance from the nearest edge, in pixels
    float left = UV.x * zone_size.x;
    float right = (1.0 - UV.x) * zone_size.x;
    float top = UV.y * zone_size.y;
    float bottom = (1.0 - UV.y) * zone_size.y;

    float dist = min(min(left, right), min(top, bottom));

    // Position along the nearest edge
    float along;
    if (min(left, right) < min(top, bottom)) {
        along = UV.y * zone_size.y;
    } else {
        along = UV.x * zone_size.x;
    }

    // Subtle animated wave
    float wave = sin(along * wave_frequency + TIME * wave_speed)
        * wave_amplitude;

    float aa = max(fwidth(dist), 0.5);
    float border = 1.0 - smoothstep(
        border_width - aa,
        border_width + aa,
        dist - wave
    );

    // Apply darker border
    result.rgb = mix(result.rgb, border_color.rgb, border);
    result.a = mix(result.a, border_color.a, border);

    COLOR = result;
}
