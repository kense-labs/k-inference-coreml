import std;
import math;
import inference_coreml from "..";

fn main() {
    let ops = [0, 1, 2];
    let ps = [2.0, -5.0, 0.0];
    let r1 = inference_coreml::run_prediction(ops[..], ps[..], 4.0);
    let r2 = inference_coreml::run_prediction(ops[..], ps[..], 4.0);
    assert(r1.ok && r1.nodes_run == 3 && abs(r1.output - 3.0) < 1.0e-12 && abs(r1.output - r2.output) < 1.0e-12);

    let bad_ops = [0, 9, 2];
    let bad = inference_coreml::run_prediction(bad_ops[..], ps[..], 1.0);
    assert(!bad.ok && bad.rc == 2 && bad.failed_node == 1);
    assert(inference_coreml::coreml_diagnostic(bad.rc) == "unsupported operator node in model");
    print("E2E OK");
}
