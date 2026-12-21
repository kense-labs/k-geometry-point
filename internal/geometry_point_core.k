namespace geometry_point_core;

import std;

inline fn apply_scale_shift(v: i64, scale: i64, shift: i64) -> i64 {
    return v * scale + shift;
}
