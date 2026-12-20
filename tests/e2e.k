import std;
import locale_screenreader from "..";

fn main() {
    var sr = locale_screenreader::ReaderBridge { speaking: true, queued: 1, interrupted: 0 };
    let r = locale_screenreader::send_event(sr, 2, 12);
    assert(r.ok && r.delivered && r.interrupted && sr.interrupted == 1);

    let bad = locale_screenreader::send_event(sr, 5, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_screenreader::screenreader_diagnostic(bad.rc) == "invalid_priority_or_message");

    let off = locale_screenreader::send_event(sr, 0, 10);
    assert(off.ok && !off.delivered && !off.interrupted);
    assert(locale_screenreader::screenreader_diagnostic(0) == "ok");
    assert(locale_screenreader::screenreader_diagnostic(1) == "invalid_priority_or_message");
    assert(locale_screenreader::screenreader_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
