// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord / iResolution.xy;

    // Distortion effect (like heat waves)
    float distortion = 0.005 * sin(uv.y * 6.0 + iTime * 5.0);
    uv.x += distortion;
    
    // Sample texture with distortion
    vec4 color = texture(iChannel0, uv);
    
    // Darken the image
    color.rgb *= 0.5; // Reduce brightness

    // Add a reddish hell-like tint
    color.r += 0.2;  // Boost red channel slightly
    color.b *= 0.7;  // Reduce blue channel to keep it warm
    
    fragColor = color;
}


void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}