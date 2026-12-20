import std;
import device_gpio from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for att in 0..2 {
        for dir in 0..2 {
            for pin in -1..2 {
                for lvl in 0..3 {
                    var g = device_gpio::GpioBank { attached: att == 1, pins: 2, .. };
                    if pin >= 0 && pin < 2 { g.dirs[pin] = dir; }
                    let exp = att == 1 && pin >= 0 && pin < 2 && dir == 1 && (lvl == 0 || lvl == 1);
                    let r = device_gpio::set_level(g, pin, lvl);
                    let post = if exp { r.rc == 0 && g.levels[pin] == lvl } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
