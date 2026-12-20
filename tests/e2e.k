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
    print("E2E OK");
}
