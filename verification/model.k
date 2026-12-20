import std;
import math;
import inference_coreml from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op in 0..4 {
        for x_i in -1..2 {
            let ops = [0, op];
            let ps = [2.0, 1.0];
            let x = x_i * 1.0;
            let res = inference_coreml::run_prediction(ops[..], ps[..], x);
            let expected = op <= 2;
            let post = if expected {
                res.rc == 0 && res.nodes_run == 2 && res.failed_node == -1
            } else {
                res.rc == 2 && res.failed_node == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
