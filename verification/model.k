import std;
import scene_skeletal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ts:  i64[4] = [-10, 0, 50, 150];
    let t1s: i64[2] = [0, 100];
    for t1i in 0..2 {
        for si in 0..4 {
            let t1 = t1s[t1i];
            let st = ts[si];
            var p = scene_skeletal::PoseSpec { t0: 0, t1: t1, angle0: 0, angle1: 100, sample_t: st };
            let res = scene_skeletal::sample_pose(p);
            let exp = (t1 > 0) && (st >= 0 && st <= t1);
            let post = if exp {
                res.rc == 0 && res.angle == st && res.progress_milli == st * 10
            } else {
                res.rc > 0 && res.angle == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
