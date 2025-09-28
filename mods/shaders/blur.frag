// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

uniform float blurSize;

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord / iResolution.xy;
    vec2 texel = 1.0 / iResolution.xy; // Pixel size

    // Sample surrounding pixels
    vec4 color = vec4(0.0);
    color += texture(iChannel0, uv + texel * vec2(-blurSize, -blurSize)) * 0.111;
    color += texture(iChannel0, uv + texel * vec2( 0.0,    -blurSize)) * 0.111;
    color += texture(iChannel0, uv + texel * vec2( blurSize, -blurSize)) * 0.111;
    color += texture(iChannel0, uv + texel * vec2(-blurSize,  0.0)) * 0.111;
    color += texture(iChannel0, uv) * 0.111;
    color += texture(iChannel0, uv + texel * vec2( blurSize,  0.0)) * 0.111;
    color += texture(iChannel0, uv + texel * vec2(-blurSize,  blurSize)) * 0.111;
    color += texture(iChannel0, uv + texel * vec2( 0.0,    blurSize)) * 0.111;
    color += texture(iChannel0, uv + texel * vec2( blurSize,  blurSize)) * 0.111;

    fragColor = color;
}


void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}