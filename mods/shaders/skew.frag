// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

uniform float skewAmount;

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord / iResolution.xy;
    
    // Skew effect: shift X based on Y
    uv.x += (uv.y - 0.5) * skewAmount;
    
    // If out of bounds, discard the fragment (make it invisible)
    if (uv.x < 0.0 || uv.x > 1.0)
        discard;

    // Sample from iChannel0 (assuming a texture is used)
    fragColor = texture(iChannel0, uv);
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}