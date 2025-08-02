#version 420 core

in vec4 v_texCoord;
in vec2 m_texCoord;
out vec2 texCoord;

void main() {
	gl_Position = v_texCoord;
	texCoord = m_texCoord;
}
