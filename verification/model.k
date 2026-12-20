import std;
import business_organization from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let p0s:     const i64[2] = [-1, 1];
    let targets: const i64[4] = [-1, 0, 1, 2];
    let p2s:     const i64[2] = [1, 0];
    for a in 0..2 {
        for ti in 0..4 {
            for b in 0..2 {
                let ps: const i64[3] = [p0s[a], 0, p2s[b]];
                let t_ok = targets[ti] >= 0 && targets[ti] < 3;
                let cyc = p0s[a] == 1;
                let exp = t_ok && !cyc;
                let r = business_organization::list_children(ps[..], 3, targets[ti]);
                var wdesc: i64 = 0;
                if exp {
                    if targets[ti] == 0 { wdesc = 2; }
                    else if targets[ti] == 1 && p2s[b] == 1 { wdesc = 1; }
                }
                let post = if exp { r.rc == 0 && r.total_descendants == wdesc } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
