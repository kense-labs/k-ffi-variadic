import std;
import ffi_variadic from "..";

fn main() {
    let args = [4, 1, 5]; // i64 fixed, i8->i32(4), f32->f64(8)
    let r = ffi_variadic::call_variadic(1, args[..]);
    assert(r.ok && r.total_args == 3 && r.varargs == 2 && r.promoted_bytes == 20);

    let bad = ffi_variadic::call_variadic(0, args[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(ffi_variadic::variadic_diagnostic(bad.rc) == "invalid fixed arity or argument count");

    let bad_t = [4, 9];
    assert(!ffi_variadic::call_variadic(1, bad_t[..]).ok);
    assert(ffi_variadic::variadic_diagnostic(99) == "unsupported variadic argument type code");
    print("E2E OK");
}
