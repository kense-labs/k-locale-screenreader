namespace locale_screenreader_core;

inline fn valid_priority(p: i64) -> bool {
    return p >= 0 && p <= 2; // 0=off, 1=polite, 2=assertive
}
