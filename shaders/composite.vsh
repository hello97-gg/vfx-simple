#version 120

// ===== COMPOSITE VERTEX SHADER =====
// Simple pass-through for full-screen quad processing

varying vec2 texcoord;

void main() {
    // Pass through texture coordinates
    texcoord = gl_MultiTexCoord0.xy;
    
    // Output vertex position for full-screen quad
    gl_Position = ftransform();
}