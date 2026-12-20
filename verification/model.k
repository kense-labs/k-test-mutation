import std;
import test_mutation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..4 {
        for s in 0..3 {
            for t in 0..3 {
                let tot = k + s + t;
                let sc = if tot > 0 { (k * 1000) / tot } else { 0 };
                let exp = tot > 0 && sc >= 750;
                let r = test_mutation::apply_mutant(k, s, t, 750);
                let post = if exp {
                    r.rc == 0 && r.total == tot && r.score_permille == sc
                } else {
                    r.rc > 0 && (if tot == 0 { r.rc == 1 } else { r.rc == 2 && r.score_permille == sc })
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
