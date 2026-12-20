import std;
import widgets_date from "..";

fn main() {
    var p = widgets_date::DatePicker { min_ymd: 20240101, max_ymd: 20251231, disabled: false, selected_ymd: 0 };
    let r = widgets_date::pick_date(p, 2024, 2, 29);
    assert(r.ok && r.ymd == 20240229 && p.selected_ymd == 20240229);

    let bad = widgets_date::pick_date(p, 2025, 2, 29);
    assert(!bad.ok && bad.rc == 2 && p.selected_ymd == 20240229);
    assert(widgets_date::date_diagnostic(bad.rc) == "invalid_calendar_date");

    p.disabled = true;
    let dis = widgets_date::pick_date(p, 2024, 3, 1);
    assert(!dis.ok && dis.rc == 1);
    print("E2E OK");
}
