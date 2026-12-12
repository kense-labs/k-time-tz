import std;
import time_tz from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 32 { var b: u8[61] = [0; 61]; b[0] = 84; b[1] = 90; b[2] = 105; b[3] = 102; b[35] = 1; b[39] = 2; b[48] = (i % 2) as! u8; b[57] = 14; b[58] = 16;
        let x, ok = time_tz::offset_at(b[..], i / 2 - 8); let summer = i >= 16 && i % 2 == 1; law(i, summer, x == 3600, ok && (x == 0 || x == 3600)); }
}
