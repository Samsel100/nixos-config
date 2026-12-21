vec4 animation(vec2 uv) {
    float progress = umbriel_clamped_progress;

    float screen_height = umbriel_size.y;
    float window_height = umbriel_size.y;

    vec4 color = umbriel_sample(uv - vec2(0.0, 1.0 - progress));

    return color;
}