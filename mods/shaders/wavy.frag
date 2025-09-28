// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

uniform float waveAmount;
uniform float speed;
uniform bool allowRGB;

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord / iResolution.xy;

    uv.x += sin(uv.y * 20.0 + iTime * speed) * waveAmount;
    uv.y += sin(uv.x * 20.0 + iTime * speed) * waveAmount * 0.5;
    
    // RGB color channel shift for extra glitchiness
    float glitchStrength = 0.005; // Strength of the chromatic shift
    vec2 rOffset = vec2(sin(iTime * 10.0) * glitchStrength, 0.0);
    vec2 bOffset = vec2(cos(iTime * 10.0) * glitchStrength, 0.0);

    float r = texture(iChannel0, uv).r;
    float g = texture(iChannel0, uv).g;
    float b = texture(iChannel0, uv).b;

    if (allowRGB) {
        r = texture(iChannel0, uv + rOffset).r;
        b = texture(iChannel0, uv + bOffset).b;
    }

    fragColor = vec4(r,  g,  b, texture(iChannel0, fragCoord / iResolution.xy).a);
}


void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}