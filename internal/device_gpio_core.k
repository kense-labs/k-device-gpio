namespace device_gpio_core;

import std;

inline fn pin_valid(pin: i64, cap: i64) -> bool {
    return pin >= 0 && pin < cap;
}
