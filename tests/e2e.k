import std;
import business_organization from "..";

fn main() {
    // 0 -> 1 -> 2, 0 -> 3
    let ps: const i64[4] = [-1, 0, 1, 0];
    let r = business_organization::list_children(ps[..], 4, 0);
    assert(r.ok && r.direct_children == 2 && r.total_descendants == 3);

    let cyc: const i64[2] = [1, 0];
    let bad = business_organization::list_children(cyc[..], 2, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(business_organization::organization_diagnostic(bad.rc) == "cyclic_organization_hierarchy");

    let b1 = business_organization::list_children(ps[..], 0, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(business_organization::organization_diagnostic(0) == "ok");
    assert(business_organization::organization_diagnostic(1) == "invalid_org_unit_index");
    print("E2E OK");
}
