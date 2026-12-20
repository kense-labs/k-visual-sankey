import std;
import visual_sankey from "..";

fn main() {
    let r = visual_sankey::route_flows(100, 25, 200);
    assert(r.ok && r.thickness == 50 && r.residual == 75);

    let bad = visual_sankey::route_flows(50, 80, 200);
    assert(!bad.ok && bad.rc == 2);
    assert(visual_sankey::sankey_diagnostic(bad.rc) == "outflow_exceeds_inflow");

    let tiny = visual_sankey::route_flows(1000, 1, 100);
    assert(tiny.ok && tiny.thickness == 1);
    assert(visual_sankey::sankey_diagnostic(0) == "ok");
    assert(visual_sankey::sankey_diagnostic(1) == "invalid_flow_or_canvas");
    assert(visual_sankey::sankey_diagnostic(2) == "outflow_exceeds_inflow");
    assert(visual_sankey::sankey_diagnostic(99) == "unknown_error");
    let cov_r_1 = visual_sankey::route_flows(0, 25, 200);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
