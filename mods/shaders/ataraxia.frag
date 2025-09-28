// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  vec2 uv = 4.*(fragCoord.xy - 0.5 * iResolution.xy) / iResolution.y;
  float t = 0.95*iTime;
  float r0 = length(uv);
  uv += 0.5*r0*vec2(sin(t), cos(t));
  float a = atan(uv.y, uv.x);
  uv = vec2(0.9/r0 + 0.8*t, a);
  vec3 color = vec3(0.05, 0.02, 0.01)*r0;
  float f = 0., w = 1.;
  for (int i = 0; i < 5; ++i) {
    uv = sin(2.*uv);
    a = atan(uv.y, uv.x);
    float r = length(uv);
    f += w*max(smoothstep(0.1, 0., abs(r - 0.8) * abs(sin((2. + 2.*float(i))*a + (1. + 2.*float(i))*t))), smoothstep(0.1, 0.0, abs(r - 0.3)));
    if (f > 0.95) { break; }
    w *= 0.57;
    uv = 2.*vec2(r, a);
  }
#if 0
  color = mix(color, vec3(0.36,0.69,0.21)+vec3(0.69,0.02,0.02)*cos(6.28318*(vec3(0.86,0.07,0.95)*f+vec3(0.33,0.25,0.89))), f)*clamp(r0, 0., 2.);
#else
  color = mix(color, vec3(0.97,0.45,0.0), f)*r0;
#endif
  fragColor = vec4(color, texture(iChannel0, fragCoord / iResolution.xy).a);
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}