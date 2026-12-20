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
    assert(scene_skeletal::skeletal_diagnostic(0) == "ok");
    assert(scene_skeletal::skeletal_diagnostic(1) == "invalid_keyframe_span");
    assert(scene_skeletal::skeletal_diagnostic(2) == "sample_time_out_of_range");
    assert(scene_skeletal::skeletal_diagnostic(99) == "unknown_error");
    var cov_bad = scene_skeletal::PoseSpec { t0: 100, t1: 50, angle0: 0, angle1: 90, sample_t: 60 };
    let cov_e1 = scene_skeletal::sample_pose(cov_bad);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
