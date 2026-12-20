import std;
import geometry_point from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns:     const i64[2] = [0, 2];
    let scales: const i64[4] = [-2, 0, 1, 3];
    let dxs:    const i64[2] = [0, 5];
    for ni in 0..2 {
        for si in 0..4 {
            for di in 0..2 {
                var c = geometry_point::PointCloud { n: ns[ni], .. };
                c.xs[0] = 0; c.xs[1] = 4;
                let exp = ns[ni] > 0 && scales[si] != 0;
                let r = geometry_point::transform_cloud(c, scales[si], dxs[di], 0, 0);
                let abs_s = if scales[si] < 0 { -scales[si] } else { scales[si] };
                let post = if exp {
                    r.rc == 0 && r.span_x == 4 * abs_s && r.centroid_x == 2 * scales[si] + dxs[di]
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
