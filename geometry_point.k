namespace geometry_point;

import std;
import .internal.geometry_point_core;

struct PointCloud {
    n:  i64     = 0,
    xs: i64[16] = [0; 16],
    ys: i64[16] = [0; 16],
    zs: i64[16] = [0; 16],
}

struct CloudSummary {
    ok:         bool = false,
    rc:         i64  = 0,
    count:      i64  = 0,
    centroid_x: i64  = 0,
    centroid_y: i64  = 0,
    centroid_z: i64  = 0,
    span_x:     i64  = 0,
}

inline fn point_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_or_oversized_point_cloud"; }
    return "degenerate_or_out_of_range_scale";
}

inline fn transform_cloud(c: PointCloud&, scale: i64, dx: i64, dy: i64, dz: i64) -> CloudSummary {
    if c.n <= 0 || c.n > 16 {
        return CloudSummary { ok: false, rc: 1, .. };
    }
    if scale == 0 || scale < -1000 || scale > 1000 {
        return CloudSummary { ok: false, rc: 2, .. };
    }
    var sx:    i64 = 0; var sy: i64 = 0; var sz: i64 = 0;
    var min_x: i64 = 0; var max_x: i64 = 0;
    let n = c.n;
    for i in 0..n {
        let ii = i & 15;
        let nx = geometry_point_core::apply_scale_shift(c.xs[ii], scale, dx);
        let ny = geometry_point_core::apply_scale_shift(c.ys[ii], scale, dy);
        let nz = geometry_point_core::apply_scale_shift(c.zs[ii], scale, dz);
        c.xs[ii] = nx; c.ys[ii] = ny; c.zs[ii] = nz;
        sx += nx; sy += ny; sz += nz;
        if i == 0 { min_x = nx; max_x = nx; }
        else {
            if nx < min_x { min_x = nx; }
            if nx > max_x { max_x = nx; }
        }
    }
    return CloudSummary {
        ok:         true,
        rc:         0,
        count:      c.n,
        centroid_x: sx / c.n,
        centroid_y: sy / c.n,
        centroid_z: sz / c.n,
        span_x:     max_x - min_x,
    };
}
