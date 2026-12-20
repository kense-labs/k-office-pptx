import std;
import office_pptx from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..24 {
        let m = k % 6;
        let xml: const u8[:] = if m == 0 { "" }
            else if m == 1 { "<p:sp>" }
            else if m == 2 { "<p:sld>" }
            else if m == 3 { "<p:sld><p:sp><p:sp>" }
            else if m == 4 { "<p:sld><p:sld>" }
            else { "<p:sld><p:ext>" };
        let exp = m >= 2 && m <= 4;
        let esl = if m == 2 || m == 3 { 1 } else if m == 4 { 2 } else { 0 };
        let esh = if m == 3 { 2 } else { 0 };
        let r = office_pptx::read_slides(xml);
        let post = if exp {
            r.rc == 0 && r.slides == esl && r.shapes == esh
        } else {
            r.rc > 0 && r.slides == 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
