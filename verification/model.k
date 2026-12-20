import std;
import visual_sankey from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for fi_i in 0..3 {
        for fo_i in 0..4 {
            for h_i in 0..2 {
                let fi = if fi_i == 0 { 0 } else if fi_i == 1 { 50 } else { 100 };
                let fo = if fo_i == 0 { 0 } else if fo_i == 1 { 25 } else if fo_i == 2 { 60 } else { 120 };
                let h = h_i * 100;
                let exp = fi > 0 && fo > 0 && h > 0 && fo <= fi;
                let r = visual_sankey::route_flows(fi, fo, h);
                let post = if exp {
                    r.rc == 0 && r.thickness >= 1 && r.thickness <= h && r.residual == fi - fo
                } else {
                    r.rc > 0 && r.thickness == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
