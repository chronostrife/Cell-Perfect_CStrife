#if __VERSION__ >= 450
layout(binding = 1) uniform UniformBufferObject {
	vec4 x1x2x4x3;
	vec4 tint;
	vec3 add;
	vec3 mult;
	float alpha, gray, hue, scroll;
	int mask;
	bool isFlat, isRgba, isTrapez, neg;
	float iTime;
	vec2 iResolution;
	float aspectRatio;
	float sTime;
	bool supersample;
};
layout(push_constant, std430) uniform u {
	vec4 spriteUV;
	vec4 palUV;
	vec4 tex1UV;
	vec4 tex2UV;
	float param[16];
};
layout(binding = 4) uniform sampler2D bgl_RenderedTexture;
layout(location = 0) out vec4 FragColor;
#else
#ifdef GL_ES
precision highp float;
#endif
uniform vec2 iResolution;
uniform float aspectRatio;
uniform float param[16];
uniform sampler2D bgl_RenderedTexture;
out vec4 FragColor;
#endif

void main(void) {
	vec2 screenUV = gl_FragCoord.xy / iResolution;
	vec2 lightCenter = vec2(param[0], param[1]);
	vec2 delta = screenUV - lightCenter;
	delta.x *= aspectRatio;

	float radius = max(param[4], 0.001);
	float distanceFromLight = length(delta);
	float halo = 1.0 - smoothstep(radius * 0.12, radius, distanceFromLight);
	float localLight = param[3] * halo;

	vec3 sceneColor = texture(bgl_RenderedTexture, screenUV).rgb;
	vec3 color = sceneColor * (1.0 - param[2] + localLight);
	color += vec3(localLight * 0.18);
	color = mix(color, vec3(1.0), clamp(param[5], 0.0, 1.0));

	FragColor = vec4(color, 1.0);
}
