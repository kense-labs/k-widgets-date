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
    assert(widgets_date::date_diagnostic(0) == "ok");
    assert(widgets_date::date_diagnostic(1) == "picker_disabled");
    assert(widgets_date::date_diagnostic(2) == "invalid_calendar_date");
    assert(widgets_date::date_diagnostic(3) == "date_out_of_allowed_range");
    assert(widgets_date::date_diagnostic(99) == "unknown_error");
    var cov_sp_1 = widgets_date::DatePicker { min_ymd: 20240101, max_ymd: 20251231, disabled: false, selected_ymd: 0 };
    let cov_r_1 = widgets_date::pick_date(cov_sp_1, 1899, 2, 29);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_dp = widgets_date::DatePicker { min_ymd: 20240101, max_ymd: 20251231, disabled: false, selected_ymd: 0 };
    let cov_m30 = widgets_date::pick_date(cov_dp, 2024, 4, 30);
    assert(cov_m30.ok && cov_m30.ymd == 20240430);
    let cov_m31 = widgets_date::pick_date(cov_dp, 2024, 1, 31);
    assert(cov_m31.ok && cov_m31.ymd == 20240131);
    let cov_badm = widgets_date::pick_date(cov_dp, 2024, 13, 1);
    assert(!cov_badm.ok && cov_badm.rc == 2);
    let cov_oor = widgets_date::pick_date(cov_dp, 2023, 6, 15);
    assert(!cov_oor.ok && cov_oor.rc == 3);
    print("E2E OK");
}
