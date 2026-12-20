import std;
import test_mutation from "..";

fn main() {
    let ok = test_mutation::apply_mutant(8, 1, 1, 800); // 8/10 = 800
    assert(ok.ok && ok.total == 10 && ok.score_permille == 800);

    // Timeout must NOT count as killed: 7/10 = 700 < 800
    let fail = test_mutation::apply_mutant(7, 0, 3, 800);
    assert(!fail.ok && fail.rc == 2 && fail.score_permille == 700);
    assert(test_mutation::mutation_diagnostic(fail.rc) == "mutation_score_below_threshold");
    assert(test_mutation::mutation_diagnostic(99) == "unknown_error");
    let e1a = test_mutation::apply_mutant(-1, 0, 0, 800);
    assert(!e1a.ok && e1a.rc == 1);
    let e1b = test_mutation::apply_mutant(0, 0, 0, 800);
    assert(!e1b.ok && e1b.rc == 1);
    print("E2E OK");
}
