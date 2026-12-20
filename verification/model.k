import std;
import locale_screenreader from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sp in 0..2 {
        for pri in 0..4 {
            for ml_i in 0..3 {
                let ml = if ml_i == 0 { -1 } else if ml_i == 1 { 0 } else { 8 };
                var sr = locale_screenreader::ReaderBridge { speaking: sp == 1, queued: 0, interrupted: 0 };
                let exp = pri <= 2 && ml >= 0;
                let r = locale_screenreader::send_event(sr, pri, ml);
                let del = exp && pri >= 1 && ml > 0;
                let intr = del && pri == 2 && sp == 1;
                let post = if exp {
                    r.rc == 0 && r.delivered == del && r.interrupted == intr
                } else {
                    r.rc == 1 && !r.delivered
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
