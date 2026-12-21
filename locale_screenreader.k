namespace locale_screenreader;

import std;
import .internal.locale_screenreader_core;

struct ReaderBridge {
    speaking:    bool = false,
    queued:      i64  = 0,
    interrupted: i64  = 0,
}

struct AnnounceResult {
    ok:          bool = false,
    rc:          i64  = 0,
    delivered:   bool = false,
    interrupted: bool = false,
}

inline fn screenreader_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_priority_or_message"; }
    return "unknown_error";
}

inline fn send_event(sr: ReaderBridge&, priority: i64, msg_len: i64) -> AnnounceResult {
    if !locale_screenreader_core::valid_priority(priority) || msg_len < 0 {
        return AnnounceResult { ok: false, rc: 1, .. };
    }
    if priority == 0 || msg_len == 0 {
        return AnnounceResult { ok: true, rc: 0, delivered: false, interrupted: false };
    }
    let interrupt = priority == 2 && sr.speaking;
    if interrupt { sr.interrupted += 1; }
    sr.speaking = true;
    sr.queued += 1;
    return AnnounceResult { ok: true, rc: 0, delivered: true, interrupted: interrupt };
}
