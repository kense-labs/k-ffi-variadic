namespace ffi_variadic_core;

import std;

// type codes: 1=i8, 2=i16, 3=i32, 4=i64, 5=f32, 6=f64
inline fn promoted_bytes(t: i64) -> i64 {
    if t == 1 || t == 2 || t == 3 { return 4; }
    if t == 4 || t == 5 || t == 6 { return 8; }
    return -1;
}
