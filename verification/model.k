import std;
import ffi_variadic from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for fc in 0..4 {
        for t1 in 0..7 {
            let args = [4, t1];
            let exp = fc >= 1 && fc <= 2 && t1 >= 1 && t1 <= 6;
            let b1 = if t1 <= 3 { 4 } else { 8 };
            let r = ffi_variadic::call_variadic(fc, args[..]);
            let post = if exp {
                r.rc == 0 && r.varargs == 2 - fc && r.promoted_bytes == 8 + b1
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
