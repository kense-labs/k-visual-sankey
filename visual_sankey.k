namespace visual_sankey;

import std;
import .internal.visual_sankey_core;

struct FlowRibbon {
    ok:        bool = false,
    rc:        i64  = 0,
    thickness: i64  = 0,
    residual:  i64  = 0,
}

inline fn sankey_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_flow_or_canvas"; }
    if rc == 2 { return "outflow_exceeds_inflow"; }
    return "unknown_error";
}

inline fn route_flows(flow_in: i64, flow_out: i64, avail_h: i64) -> FlowRibbon {
    if flow_in <= 0 || flow_out <= 0 || avail_h <= 0 {
        return FlowRibbon { ok: false, rc: 1, .. };
    }
    if flow_out > flow_in {
        return FlowRibbon { ok: false, rc: 2, .. };
    }
    let th = visual_sankey_core::ribbon_px(flow_out, flow_in, avail_h);
    return FlowRibbon { ok: true, rc: 0, thickness: th, residual: flow_in - flow_out };
}
