#version 420 core

in vec2 texCoord;
uniform sampler2D color_texture;
layout(location=0) out vec4 FragColor;

void main() {
	FragColor = texture(color_texture, texCoord);
}
