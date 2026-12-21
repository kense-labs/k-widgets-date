namespace widgets_date;

import std;
import .internal.widgets_date_core;

struct DatePicker {
    min_ymd:      i64  = 20200101,
    max_ymd:      i64  = 20301231,
    disabled:     bool = false,
    selected_ymd: i64  = 0,
}

struct DateResult {
    ok:  bool = false,
    rc:  i64  = 0,
    ymd: i64  = 0,
}

inline fn date_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "picker_disabled"; }
    if rc == 2 { return "invalid_calendar_date"; }
    if rc == 3 { return "date_out_of_allowed_range"; }
    return "unknown_error";
}

inline fn pick_date(p: DatePicker&, year: i64, month: i64, day: i64) -> DateResult {
    if p.disabled {
        return DateResult { ok: false, rc: 1, ymd: p.selected_ymd };
    }
    let max_d = widgets_date_core::days_in_month(year, month);
    if year < 1900 || year > 2200 || max_d == 0 {
        return DateResult { ok: false, rc: 2, ymd: p.selected_ymd };
    }
    if day < 1 || day > max_d {
        return DateResult { ok: false, rc: 2, ymd: p.selected_ymd };
    }
    let ymd = widgets_date_core::pack_ymd(year, month, day);
    if ymd < p.min_ymd || ymd > p.max_ymd {
        return DateResult { ok: false, rc: 3, ymd: p.selected_ymd };
    }
    p.selected_ymd = ymd;
    return DateResult { ok: true, rc: 0, ymd: ymd };
}
