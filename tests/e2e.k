import std;
import office_pptx from "..";

fn main() {
    let r = office_pptx::read_slides("<p:sld><p:sp/><p:sp/></p:sld><p:sld><p:sp/></p:sld>");
    assert(r.ok && r.slides == 2 && r.shapes == 3);

    let ext = office_pptx::read_slides("<p:sld><p:ext></p:sld>");
    assert(!ext.ok && ext.rc == 2);
    assert(office_pptx::pptx_diagnostic(ext.rc) == "unsupported_pptx_extension");

    let empty = office_pptx::read_slides("<p:deck/>");
    assert(!empty.ok && empty.rc == 1);
    print("E2E OK");
}
