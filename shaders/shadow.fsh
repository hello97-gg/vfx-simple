#version 120

// ===== SIMPLE SHADOW FRAGMENT SHADER =====
// Basic depth rendering for shadows

// Uniforms
uniform sampler2D texture;

// Varying inputs
varying vec2 texcoord;
varying vec4 glcolor;

void main() {
    // Sample texture
    vec4 color = texture2D(texture, texcoord) * glcolor;
    
    // Discard transparent pixels
    if (color.a < 0.5) discard;
    
    // Simple depth output
    gl_FragColor = vec4(1.0);
}