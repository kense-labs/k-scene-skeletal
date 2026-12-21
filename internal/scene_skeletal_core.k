namespace scene_skeletal_core;

import std;

inline fn lerp_i64(a: i64, b: i64, num: i64, den: i64) -> i64 {
    return a + ((b - a) * num) / den;
}
