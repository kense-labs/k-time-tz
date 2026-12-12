import std;
import time_tz from "..";
import os;

fn main() {
    var b: u8[>..] = []; assert(read_file("/usr/share/zoneinfo/UTC", b)); let n, ok = time_tz::offset_at(b, 0); assert(ok && n == 0); let v, x = time_tz::offset_at(b[..41], 1); assert(!x);
    print("E2E OK");
}
