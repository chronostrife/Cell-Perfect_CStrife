// #version 450 core

in vec2 texcoord;
out vec4 FragColor;

uniform sampler2D tex;

// Ikemen shader parameters
uniform float p0; // Glow intensity
uniform float p1; // Blur radius in pixels
uniform float p2; // Pulse strength

uniform float sTime;

// Aura color
const vec3 AURA_COLOR = vec3(0.68, 0.84, 1.0);

// Extract brightness from the original sprite
float getBrightness(vec2 uv)
{
    vec4 sampleColor = texture(tex, uv);

    float brightness = dot(
        sampleColor.rgb,
        vec3(0.299, 0.587, 0.114)
    );

    return brightness * sampleColor.a;
}

// Soft Gaussian blur
float getGlow(vec2 uv)
{
    vec2 pixel = 1.0 / vec2(textureSize(tex, 0));
    vec2 offset = pixel * p1;

    float glow = 0.0;

    // Center
    glow += getBrightness(uv) * 0.25;

    // Cardinal directions
    glow += getBrightness(uv + vec2(offset.x, 0.0)) * 0.125;
    glow += getBrightness(uv - vec2(offset.x, 0.0)) * 0.125;
    glow += getBrightness(uv + vec2(0.0, offset.y)) * 0.125;
    glow += getBrightness(uv - vec2(0.0, offset.y)) * 0.125;

    // Diagonal directions
    glow += getBrightness(uv + offset) * 0.0625;
    glow += getBrightness(uv - offset) * 0.0625;
    glow += getBrightness(uv + vec2(offset.x, -offset.y)) * 0.0625;
    glow += getBrightness(uv + vec2(-offset.x, offset.y)) * 0.0625;

    return glow;
}

void main()
{
    float glow = getGlow(texcoord);

    // Subtle animated energy fluctuation
    float pulse = 1.0 +
        sin(sTime * 0.06) * p2;

    glow *= p0 * pulse;

    // Keep the output within a useful range
    glow = clamp(glow, 0.0, 1.0);

    FragColor = vec4(
        AURA_COLOR,
        glow
    );
}
