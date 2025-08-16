#version 120

// ===== ENHANCED SKY VERTEX SHADER =====
// For custom sky rendering with effects

varying vec4 glcolor;
varying vec2 texcoord;

void main() {
    gl_Position = ftransform();
    glcolor = gl_Color;
    
    // Pass texture coordinates for sky effects
    texcoord = gl_MultiTexCoord0.xy;
}