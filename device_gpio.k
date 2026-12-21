namespace device_gpio;

import std;
import .internal.device_gpio_core;

struct GpioBank {
    attached: bool   = true,
    pins:     i64    = 4,
    dirs:     i64[8] = [0; 8], // 0=input, 1=output
    levels:   i64[8] = [0; 8],
}

struct LevelResult {
    ok:    bool = false,
    rc:    i64  = 0,
    level: i64  = 0,
}

fn gpio_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "GPIO bank detached or invalid pin/level"; }
    return "cannot set level on input-configured GPIO pin";
}

fn set_level(g: GpioBank&, pin: i64, level: i64) -> LevelResult {
    if !g.attached || !device_gpio_core::pin_valid(pin, g.pins) || (level != 0 && level != 1) {
        return LevelResult { ok: false, rc: 1, level: 0 };
    }
    if g.dirs[pin] != 1 {
        return LevelResult { ok: false, rc: 2, level: g.levels[(pin) & 7] };
    }
    g.levels[(pin) & 7] = level;
    return LevelResult { ok: true, rc: 0, level: level };
}
