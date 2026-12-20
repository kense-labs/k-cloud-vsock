import std;
import cloud_vsock from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cid in 0..5 {
        for pt_i in 0..2 {
            for act in 0..3 {
                let pt = if pt_i == 1 { 8080 } else { 0 };
                let exp = cid >= 3 && pt > 0 && act < 2;
                let r = cloud_vsock::dial_guest(cid, pt, act, 2);
                let post = if exp { r.rc == 0 && r.cid == cid && r.port == pt } else { r.rc > 0 && r.cid == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
