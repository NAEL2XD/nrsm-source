// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (center at [0,0], range [-1,1])
    vec2 uv = (fragCoord * 2.0 - iResolution.xy) / iResolution.y;
    
    // Create ray direction (camera at origin looking forward)
    vec3 rayDir = normalize(vec3(uv, 1.0));
    
    // Apply rotation (time-based)
    float time = iTime * 0.5;
    float cosa = cos(time);
    float sina = sin(time);
    
    // Rotate around Y and X axes
    rayDir.yz = vec2(
        cosa * rayDir.y - sina * rayDir.z,
        sina * rayDir.y + cosa * rayDir.z
    );
    rayDir.xz = vec2(
        cosa * rayDir.x + sina * rayDir.z,
        -sina * rayDir.x + cosa * rayDir.z
    );
    
    // Convert to spherical coordinates
    float phi = atan(rayDir.z, rayDir.x);
    float theta = acos(rayDir.y);
    
    // Convert to UV coordinates (0-1 range)
    vec2 texUV = vec2(
        phi / (2.0 * 3.1415926535) + 0.5,
        theta / 3.1415926535
    );
    
    // Sample texture with anti-aliasing
    fragColor = texture(iChannel0, texUV);
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}