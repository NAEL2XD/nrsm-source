// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

// ShaderToy-compatible version

#define MAX_SAMPLES 128

uniform float focusPower;   // Range: e.g., 0.0 - 30.0
uniform float focusDetail;  // Range: e.g., 1.0 - MAX_SAMPLES

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec2 pos = vec2(0.5, 0.5);
    vec2 focus = uv - pos;

    vec4 color = vec4(0.0);
    float totalWeight = 0.0;

    float samples = clamp(focusDetail, 1.0, float(MAX_SAMPLES));

    for (int i=0; i<MAX_SAMPLES; i++) {
        float fi = float(i);

        // Smoothly fade in the next sample using the fractional part of focusDetail
        float weight = 1.0;
        if (fi > samples - 1.0) weight = 0.0;
        else if (fi > samples - 2.0) weight = clamp(samples - fi, 0.0, 1.0);

        float power = 1.0 - focusPower * (1.0/iResolution.x) * fi;
        color += texture(iChannel0, focus * power + pos) * weight;
        totalWeight += weight;
    }

    color /= max(totalWeight, 1e-5);

    fragColor = color;
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}