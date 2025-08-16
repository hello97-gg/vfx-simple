#version 120

// ===== SIMPLE SHADOW VERTEX SHADER =====
// Basic shadow mapping without complex distortion

// Input attributes
attribute vec4 mc_Entity;

// Uniforms
uniform mat4 shadowProjection;
uniform mat4 shadowModelView;

// Varying outputs
varying vec2 texcoord;
varying vec4 glcolor;

void main() {
    vec4 position = gl_Vertex;
    
    // Pass through texture coordinates and color
    texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    glcolor = gl_Color;
    
    // Transform to shadow space
    gl_Position = shadowProjection * shadowModelView * position;
}