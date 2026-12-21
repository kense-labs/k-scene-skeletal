namespace scene_skeletal;

import std;
import .internal.scene_skeletal_core;

struct PoseSpec {
    t0:       i64 = 0,
    t1:       i64 = 100,
    angle0:   i64 = 0,
    angle1:   i64 = 90,
    sample_t: i64 = 50,
}

struct PoseSample {
    ok:             bool = false,
    rc:             i64  = 0,
    angle:          i64  = 0,
    progress_milli: i64  = 0,
}

inline fn skeletal_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_keyframe_span"; }
    if rc == 2 { return "sample_time_out_of_range"; }
    return "unknown_error";
}

inline fn sample_pose(req: PoseSpec&) -> PoseSample {
    if req.t1 <= req.t0 {
        return PoseSample { ok: false, rc: 1, .. };
    }
    if req.sample_t < req.t0 || req.sample_t > req.t1 {
        return PoseSample { ok: false, rc: 2, .. };
    }
    let dt = req.t1 - req.t0;
    let rel = req.sample_t - req.t0;
    return PoseSample {
        ok:             true,
        rc:             0,
        angle:          scene_skeletal_core::lerp_i64(req.angle0, req.angle1, rel, dt),
        progress_milli: (rel * 1000) / dt,
    };
}
