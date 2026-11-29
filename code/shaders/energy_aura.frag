
#version 450

layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform AuraData
{
    vec3 auraColor;
    float intensity;
    float radius;
    float aspectRatio;
    float time;
    float pulseStrength;
} aura;

void main()
{
    // Center the coordinates around the energy ball
    vec2 p = (fragUV - vec2(0.5)) * 2.0;

    // Correct for quad aspect ratio
    p.x *= aura.aspectRatio;

    float dist = length(p);

    // Gentle energy pulse
    float pulse = 1.0 +
        sin(aura.time * 2.0) * aura.pulseStrength;

    float r = dist / aura.radius;

    // Broad outer glow
    float outerGlow = exp(-r * r * 3.5);

    // Concentrated inner glow
    float innerGlow = exp(-r * r * 12.0);

    // Soft boundary
    float fade = 1.0 - smoothstep(
        0.65,
        1.0,
        r
    );

    // Combine lighting layers
    float glow =
        (outerGlow * 0.65 +
         innerGlow * 0.35) *
         fade;

    glow *= aura.intensity * pulse;

    // Additive glow output
    outColor = vec4(
        aura.auraColor,
        clamp(glow, 0.0, 1.0)
    );
}
