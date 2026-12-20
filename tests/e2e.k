import std;
import scene_skeletal from "..";

fn main() {
    var s = scene_skeletal::PoseSpec { t0: 0, t1: 100, angle0: 0, angle1: 90, sample_t: 50 };
    let r = scene_skeletal::sample_pose(s);
    assert(r.ok && r.angle == 45 && r.progress_milli == 500);

    var bad = scene_skeletal::PoseSpec { t0: 0, t1: 100, angle0: 0, angle1: 90, sample_t: 150 };
    let e = scene_skeletal::sample_pose(bad);
    assert(!e.ok && e.rc == 2);
    assert(scene_skeletal::skeletal_diagnostic(e.rc) == "sample_time_out_of_range");
    print("E2E OK");
}
