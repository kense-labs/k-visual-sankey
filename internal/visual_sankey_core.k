namespace visual_sankey_core;

inline fn ribbon_px(flow: i64, total_flow: i64, avail_h: i64) -> i64 {
    let px = (flow * avail_h) / total_flow;
    return if px < 1 { 1 } else { px };
}
