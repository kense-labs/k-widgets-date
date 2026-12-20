import std;
import widgets_date from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for y_i in 0..2 {
        for m_i in 0..3 {
            for d_i in 0..4 {
                for dis in 0..2 {
                    let y = if y_i == 0 { 2024 } else { 2025 };
                    let m = if m_i == 0 { 2 } else if m_i == 1 { 4 } else { 13 };
                    let d = if d_i == 0 { 1 } else if d_i == 1 { 28 } else if d_i == 2 { 29 } else { 31 };
                    var p = widgets_date::DatePicker { min_ymd: 20240101, max_ymd: 20251231, disabled: dis == 1, selected_ymd: 0 };
                    let md = if m == 2 { if y == 2024 { 29 } else { 28 } } else if m == 4 { 30 } else { 0 };
                    let exp = dis == 0 && md > 0 && d >= 1 && d <= md;
                    let r = widgets_date::pick_date(p, y, m, d);
                    let ymd = y * 10000 + m * 100 + d;
                    let post = if exp {
                        r.rc == 0 && r.ymd == ymd && p.selected_ymd == ymd
                    } else {
                        r.rc > 0 && p.selected_ymd == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
