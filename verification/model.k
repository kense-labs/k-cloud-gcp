import std;
import cloud_gcp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sa_ok = "a@p.iam.gserviceaccount.com";
    let ttls: i64[3] = [0, 600, 4000];
    let exps: i64[3] = [100, 150, 300];
    for ei in 0..2 {
        for ti in 0..3 {
            for xi in 0..3 {
                let sa = if ei == 1 { sa_ok } else { "bad@x.com" };
                let ttl = ttls[ti];
                let cexp = exps[xi];
                let exp = ei == 1 && ttl > 0 && ttl <= 3600;
                let want_ref = 100 + 60 >= cexp;
                let r = cloud_gcp::get_access_token(sa, "read", 100, cexp, ttl);
                let post = if exp {
                    r.rc == 0 && r.refreshed == want_ref && r.expires_at == (if want_ref { 100 + ttl } else { cexp })
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
