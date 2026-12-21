namespace inference_coreml;

import std;
import .internal.inference_coreml_core;

struct CoremlOut {
    ok:          bool = false,
    rc:          i64  = 0,
    failed_node: i64  = -1,
    nodes_run:   i64  = 0,
    output:      f64  = 0.0,
}

inline fn coreml_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty or mismatched model graph"; }
    return "unsupported operator node in model";
}

// ops: 0=SCALE(param), 1=ADD_BIAS(param), 2=RELU
inline fn run_prediction(ops: const i64[:], params: const f64[:], input: f64) -> CoremlOut {
    let n = ops.len;
    if n < 1 || params.len != n {
        return CoremlOut { ok: false, rc: 1, .. };
    }
    var cur = input;
    for i in 0..n {
        let op = ops[i];
        if op < 0 || op > 2 {
            return CoremlOut { ok: false, rc: 2, failed_node: i, nodes_run: i, output: 0.0 };
        }
        cur = inference_coreml_core::apply_node(op, cur, params[i]);
    }
    return CoremlOut { ok: true, rc: 0, failed_node: -1, nodes_run: n, output: cur };
}
