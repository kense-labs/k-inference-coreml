namespace inference_coreml_core;

import std;

inline fn apply_node(op: i64, x: f64, param: f64) -> f64 {
    if op == 0 { return x * param; }
    if op == 1 { return x + param; }
    return if x > 0.0 { x } else { 0.0 };
}
