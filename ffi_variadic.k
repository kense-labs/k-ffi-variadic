namespace ffi_variadic;

import std;
import .internal.ffi_variadic_core;

struct VariadicCall {
    ok:             bool = false,
    rc:             i64  = 0,
    total_args:     i64  = 0,
    varargs:        i64  = 0,
    promoted_bytes: i64  = 0,
}

inline fn variadic_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid fixed arity or argument count"; }
    return "unsupported variadic argument type code";
}

inline fn call_variadic(fixed_count: i64, arg_types: const i64[:]) -> VariadicCall {
    if fixed_count < 1 || arg_types.len < fixed_count || arg_types.len > 8 {
        return VariadicCall { ok: false, rc: 1, .. };
    }
    var bytes: i64 = 0;
    for i in 0..arg_types.len {
        let b = ffi_variadic_core::promoted_bytes(arg_types[i]);
        if b < 0 {
            return VariadicCall { ok: false, rc: 2, .. };
        }
        bytes += b;
    }
    return VariadicCall {
        ok:             true,
        rc:             0,
        total_args:     arg_types.len,
        varargs:        arg_types.len - fixed_count,
        promoted_bytes: bytes,
    };
}
