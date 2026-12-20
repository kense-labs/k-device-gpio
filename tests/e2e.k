import std;
import device_gpio from "..";

fn main() {
    var g = device_gpio::GpioBank { attached: true, pins: 4, .. };
    g.dirs[1] = 1; // output
    let r = device_gpio::set_level(g, 1, 1);
    assert(r.ok && r.level == 1 && g.levels[1] == 1);

    let inp = device_gpio::set_level(g, 0, 1);
    assert(!inp.ok && inp.rc == 2);
    assert(device_gpio::gpio_diagnostic(inp.rc) == "cannot set level on input-configured GPIO pin");
    let e1 = device_gpio::set_level(g, 99, 1);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
