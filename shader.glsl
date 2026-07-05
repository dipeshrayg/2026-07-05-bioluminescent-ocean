precision highp float;

uniform float u_time;
uniform vec2 u_resolution;
uniform float u_viscosity;
uniform float u_velocity;
uniform float u_waveFrequency;

// Function to generate pseudo-random numbers
float random(vec2 st) {
    return fract(sin(dot(st.xy, vec2(12.9898,78.233))) * 43758.5453123);
}

// Fade function for smooth transitions
vec3 fade(vec3 t) {
    return t * t * t * (t * (t * 6.0 - 15.0) + 10.0);
}

// Noise function based on Simplex Noise
float noise(vec2 st) {
    vec2 i = floor(st);
    vec2 f = fract(st);

    float a = random(i);
    float b = random(i + vec2(1.0, 0.0));
    float c = random(i + vec2(0.0, 1.0));
    float d = random(i + vec2(1.0, 1.0));

    vec2 u = fade(f);

    return mix(a, b, u.x) + 
           (c - a) * u.y * (1.0 - u.x) + 
           (d - b) * u.x * u.y;
}

// Bioluminescent coloring based on intensity
vec3 bioluminescenceColor(float intensity) {
    vec3 color = mix(vec3(0.0, 0.2, 0.3), vec3(0.1, 0.8, 1.0), intensity);
    return color * intensity;
}

void main() {
    vec2 uv = gl_FragCoord.xy / u_resolution.xy;
    vec2 pos = (uv - 0.5) * 2.0;
    pos.x *= u_resolution.x / u_resolution.y;

    float time = u_time * u_velocity;
    
    // Simulate wave motion using sine waves and noise
    float wave = sin(pos.x * 10.0 + time) * cos(pos.y * 10.0 - time);
    wave += 0.1 * noise(pos * 10.0 + vec2(time * 0.2, time * 0.3));
    wave *= u_viscosity;

    // Adjust luminescence based on wave intensity
    float lum = smoothstep(0.1, 0.3, abs(wave));
    vec3 color = bioluminescenceColor(lum);

    // Apply cinematic lighting effect
    float vignette = smoothstep(1.2, 0.8, length(uv - 0.5));
    color *= vignette;

    gl_FragColor = vec4(color, 1.0);
}