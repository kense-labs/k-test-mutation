namespace test_mutation;

import std;
import .internal.test_mutation_core;

struct MutationVerdict {
    ok:             bool = false,
    rc:             i64  = 0,
    total:          i64  = 0,
    score_permille: i64  = 0,
}

inline fn mutation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_mutation_counts"; }
    if rc == 2 { return "mutation_score_below_threshold"; }
    return "unknown_error";
}

inline fn apply_mutant(killed: i64, survived: i64, timed_out: i64, min_permille: i64) -> MutationVerdict {
    if killed < 0 || survived < 0 || timed_out < 0 || min_permille < 0 || min_permille > 1000 {
        return MutationVerdict { ok: false, rc: 1, .. };
    }
    let total = killed + survived + timed_out;
    if total == 0 {
        return MutationVerdict { ok: false, rc: 1, .. };
    }
    let score = test_mutation_core::kill_score(killed, total);
    if score < min_permille {
        return MutationVerdict { ok: false, rc: 2, total: total, score_permille: score };
    }
    return MutationVerdict { ok: true, rc: 0, total: total, score_permille: score };
}
