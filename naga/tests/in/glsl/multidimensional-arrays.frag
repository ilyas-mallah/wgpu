#version 450

// a, b, c, m and n are 2 arrays of 3 floats, p is 3 arrays of 2 floats, and q is 4 of 5 of 2 of 3.

struct S {
    float m[2][3];
    float[2][3] n;
    float[2] p[3];
};

layout(std430, set = 0, binding = 0) buffer Growing {
    float n[2][3];
    float rows[][3];
} growing_buf;

layout(location = 0) out vec4 o_color;

float corner(float c[2][3]) {
    return c[1][2];
}

void main() {
    float a[2][3];
    float[2][3] b = float[2][3](float[3](1.0, 2.0, 3.0), float[3](4.0, 5.0, 6.0));
    float[2] p[3];
    float[2][3] q[4][5];
    S g;

    a[1][2] = 1.0;
    p[2][1] = 2.0;
    q[3][4][1][2] = 3.0;
    g.m[1][2] = 4.0;
    g.n[1][2] = 5.0;
    g.p[2][1] = 6.0;
    growing_buf.n[1][2] = 7.0;
    growing_buf.rows[1][2] = 8.0;

    o_color = vec4(float(a.length()), float(a[0].length()), corner(b), 1.0);
}
