struct S {
    m: array<array<f32, 3>, 2>,
    n: array<array<f32, 3>, 2>,
    p: array<array<f32, 2>, 3>,
}

struct Growing {
    n: array<array<f32, 3>, 2>,
    rows: array<array<f32, 3>>,
}

struct FragmentOutput {
    @location(0) o_color: vec4<f32>,
}

@group(0) @binding(0)
var<storage, read_write> growing_buf: Growing;
var<private> o_color: vec4<f32>;

fn corner(c: array<array<f32, 3>, 2>) -> f32 {
    var c_1: array<array<f32, 3>, 2>;

    c_1 = c;
    let _e4 = c_1[1][2];
    return _e4;
}

fn main_1() {
    var a: array<array<f32, 3>, 2>;
    var b: array<array<f32, 3>, 2> = array<array<f32, 3>, 2>(array<f32, 3>(1f, 2f, 3f), array<f32, 3>(4f, 5f, 6f));
    var p: array<array<f32, 2>, 3>;
    var q: array<array<array<array<f32, 3>, 2>, 5>, 4>;
    var g: S;

    a[1i][2i] = 1f;
    p[2i][1i] = 2f;
    q[3i][4i][1i][2i] = 3f;
    g.m[1i][2i] = 4f;
    g.n[1i][2i] = 5f;
    g.p[2i][1i] = 6f;
    growing_buf.n[1i][2i] = 7f;
    growing_buf.rows[1i][2i] = 8f;
    let _e67 = b;
    let _e68 = corner(_e67);
    o_color = vec4<f32>(2f, 3f, _e68, 1f);
    return;
}

@fragment
fn main() -> FragmentOutput {
    main_1();
    let _e1 = o_color;
    return FragmentOutput(_e1);
}
