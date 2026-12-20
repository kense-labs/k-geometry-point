import std;
import geometry_point from "..";

fn main() {
    var c = geometry_point::PointCloud { n: 2, .. };
    c.xs[0] = 0; c.ys[0] = 0; c.zs[0] = 0;
    c.xs[1] = 2; c.ys[1] = 4; c.zs[1] = 6;
    let r = geometry_point::transform_cloud(c, 2, 1, 0, -1);
    assert(r.ok && r.count == 2 && r.centroid_x == 3 && r.centroid_y == 4 && r.span_x == 4);

    let bad = geometry_point::transform_cloud(c, 0, 0, 0, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_point::point_diagnostic(bad.rc) == "degenerate_or_out_of_range_scale");

    var c2 = geometry_point::PointCloud { n: 1, .. };
    c2.xs[0] = 5;
    let r2 = geometry_point::transform_cloud(c2, -1, 10, 0, 0);
    assert(r2.ok && r2.centroid_x == 5 && r2.span_x == 0);

    var empty_c = geometry_point::PointCloud { n: 0, .. };
    let b1 = geometry_point::transform_cloud(empty_c, 1, 0, 0, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(geometry_point::point_diagnostic(0) == "ok");
    assert(geometry_point::point_diagnostic(1) == "empty_or_oversized_point_cloud");
    print("E2E OK");
}
