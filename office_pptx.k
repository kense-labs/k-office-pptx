namespace office_pptx;

import std;
import .internal.office_pptx_core;

struct DeckSummary {
    ok:     bool = false,
    rc:     i64  = 0,
    slides: i64  = 0,
    shapes: i64  = 0,
}

inline fn pptx_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_slide_deck"; }
    if rc == 2 { return "unsupported_pptx_extension"; }
    return "unknown_error";
}

inline fn read_slides(xml: const u8[:]) -> DeckSummary {
    var slides: i64 = 0;
    var shapes: i64 = 0;
    for i in 0..xml.len {
        if office_pptx_core::match_at(xml, i, "<p:ext") {
            return DeckSummary { ok: false, rc: 2, .. };
        }
        if office_pptx_core::match_at(xml, i, "<p:sld") { slides += 1; }
        if office_pptx_core::match_at(xml, i, "<p:sp") { shapes += 1; }
    }
    if slides == 0 {
        return DeckSummary { ok: false, rc: 1, .. };
    }
    return DeckSummary { ok: true, rc: 0, slides: slides, shapes: shapes };
}
