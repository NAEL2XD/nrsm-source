// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

uniform float strength;

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Convert to range [-1,1] for distortion
    float dist = length(uv); // Get distance from center

    // Apply distortion
    uv = mix(uv, normalize(uv) * sqrt(dist), strength);

    // Convert back to [0,1] range
    uv = (uv + 1.0) / 2.0;

    // If out of bounds, make transparent
    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0)
        discard;

    // Sample from texture
    fragColor = texture(iChannel0, uv);
}


void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}