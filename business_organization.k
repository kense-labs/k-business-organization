namespace business_organization;

import std;
import .internal.business_organization_core;

struct OrgChildren {
    ok:                bool = false,
    rc:                i64  = 0,
    direct_children:   i64  = 0,
    total_descendants: i64  = 0,
}

inline fn organization_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_org_unit_index"; }
    return "cyclic_organization_hierarchy";
}

inline fn is_descendant(parents: const i64[:], node: i64, target: i64) -> bool {
    var cur = parents[node];
    var steps: i64 = 0;
    while cur >= 0 && cur < parents.len {
        steps += 1;
        if cur == target { return true; }
        cur = parents[cur];
    }
    return false;
}

inline fn list_children(parents: const i64[:], n: i64, target: i64) -> OrgChildren {
    if n <= 0 || n > 16 || n > parents.len || target < 0 || target >= n {
        return OrgChildren { ok: false, rc: 1, .. };
    }
    if business_organization_core::has_cycle(parents, n) {
        return OrgChildren { ok: false, rc: 2, .. };
    }
    var direct: i64 = 0;
    var desc:   i64 = 0;
    for i in 0..n {
        if parents[i] == target { direct += 1; }
        if is_descendant(parents, i, target) { desc += 1; }
    }
    return OrgChildren { ok: true, rc: 0, direct_children: direct, total_descendants: desc };
}
