#version 450

layout(location = 0) out vec4 o;

// N is 5, the length of B.
const float A[1] = float[1](1.0);
const float B[5] = float[5](1.0, 2.0, 3.0, 4.0, 5.0);
const int N = B.length();

void main() {
    o = vec4(float(N));
}
