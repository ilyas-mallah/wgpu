struct FragmentOutput {
    @location(0) o: vec4<f32>,
}

const A: array<f32, 1> = array<f32, 1>(1f);
const B: array<f32, 5> = array<f32, 5>(1f, 2f, 3f, 4f, 5f);
const N: i32 = 5i;

var<private> o: vec4<f32>;

fn main_1() {
    o = vec4(5f);
    return;
}

@fragment
fn main() -> FragmentOutput {
    main_1();
    let _e1 = o;
    return FragmentOutput(_e1);
}
