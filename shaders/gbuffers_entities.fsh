#version 120

// ===== ENTITIES FRAGMENT SHADER =====
// Enhanced lighting for entities

uniform sampler2D lightmap;
uniform sampler2D texture;

varying vec2 lmcoord;
varying vec2 texcoord;
varying vec4 glcolor;
varying vec3 worldPos;
varying vec4 shadowPos;

uniform sampler2D shadowtex0;
uniform float shadowBias = 0.0001;

void main() {
    vec4 color = texture2D(texture, texcoord) * glcolor;
    
    // Fix for pink world border - better handling with sky blend
    if (color.r > 0.8 && color.g < 0.2 && color.b > 0.8 && color.a > 0.9) {
        color = vec4(0.5, 0.7, 1.0, 1.0) * 0.8; // Sky blue tint
    }
    
    color *= texture2D(lightmap, lmcoord);
    
    // Improved shadow sampling with simple PCF
    float shadow = 0.0;
    vec3 projCoords = shadowPos.xyz / shadowPos.w * 0.5 + 0.5;
    float currentDepth = projCoords.z;
    
    // Sample 4 points for basic softening
    for (int x = -1; x <= 1; x += 2) {
        for (int y = -1; y <= 1; y += 2) {
            float pcfDepth = texture2D(shadowtex0, projCoords.xy + vec2(x, y) * 0.001).r;
            shadow += currentDepth - shadowBias > pcfDepth ? 0.0 : 1.0;
        }
    }
    shadow /= 4.0;
    
    // Apply shadow to entity lighting (reduce brightness in shadow)
    color.rgb *= mix(0.3, 1.0, shadow); // Darker in shadow, full in light
    
    // Slight brightness boost for entities to make them pop
    color.rgb *= 1.05;

/* DRAWBUFFERS:0 */
    gl_FragData[0] = color;
}