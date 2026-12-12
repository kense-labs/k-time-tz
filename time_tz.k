namespace time_tz;

import std;

fn be(b: const u8[:], i: i64) -> i64 {
    var v = 0; for j in i..i + 4 { v = v * 256 + b[j]; } return if v >= 2147483648 { v - 4294967296 } else { v };
}
fn offset_at(b: const u8[:], unix: i64) -> i64, bool {
    if b.len < 44 || b[..4] != "TZif" || unix < -2147483648 || unix > 2147483647 { return 0, false; }
    let n = be(b, 32); let types = be(b, 36); if n < 0 || types < 1 || types > 256 || 44 + 5 * n + 6 * types > b.len { return 0, false; }
    var active = 0; var prev = -2147483649;
    for i in n { let stamp = be(b, 44 + i * 4); let typ = b[44 + 4 * n + i] as i64;
        if stamp <= prev || typ >= types { return 0, false; } prev = stamp;
        if stamp <= unix { active = typ; } }
    return be(b, 44 + n * 5 + active * 6), true;
}
