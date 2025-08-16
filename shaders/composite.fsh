#version 120

uniform sampler2D colortex0;

varying vec2 texcoord;

void main() {
    vec4 color = texture2D(colortex0, texcoord);
    
    // Only fix pink artifacts, nothing else
    if (color.r > 0.9 && color.g < 0.1 && color.b > 0.9) {
        color = vec4(0.7, 0.8, 0.9, 1.0); // Sky color
    }
    
    gl_FragColor = color;
}