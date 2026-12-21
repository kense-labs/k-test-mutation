namespace test_mutation_core;

import std;

inline fn kill_score(killed: i64, total: i64) -> i64 {
    return (killed * 1000) / total;
}
