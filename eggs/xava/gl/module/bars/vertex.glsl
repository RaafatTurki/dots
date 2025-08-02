#version 420 core

in vec4 fft_bars;
in vec4 foreground_color;
uniform mat4 projection_matrix;
out vec4 color;

void main() {
	color = foreground_color;
	gl_Position = fft_bars * projection_matrix;
}
