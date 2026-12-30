struct Data {
    count: u32,
    values: array<u32>,
}

@group(0) @binding(0)
var<storage, read_write> data: Data;

fn main_1() {
    data.count = u32(i32(arrayLength((&data.values))));
    data.values[0i] = 4u;
    return;
}

@compute @workgroup_size(1, 1, 1)
fn main() {
    main_1();
    return;
}
