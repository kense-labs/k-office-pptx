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
    assert(office_pptx::pptx_diagnostic(0) == "ok");
    assert(office_pptx::pptx_diagnostic(1) == "empty_slide_deck");
    assert(office_pptx::pptx_diagnostic(2) == "unsupported_pptx_extension");
    assert(office_pptx::pptx_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
