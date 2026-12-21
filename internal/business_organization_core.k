namespace business_organization_core;

import std;

inline fn has_cycle(parents: const i64[:], n: i64) -> bool {
    for i in 0..n {
        var cur = parents[i];
        var steps: i64 = 0;
        while cur != -1 {
            if cur < 0 || cur >= n { return true; }
            steps += 1;
            if steps > n { return true; }
            cur = parents[cur];
        }
    }
    return false;
}
