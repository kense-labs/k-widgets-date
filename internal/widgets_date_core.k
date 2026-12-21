namespace widgets_date_core;

inline fn is_leap(year: i64) -> bool {
    return (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0);
}

inline fn days_in_month(year: i64, month: i64) -> i64 {
    if month == 2 { return if is_leap(year) { 29 } else { 28 }; }
    if month == 4 || month == 6 || month == 9 || month == 11 { return 30; }
    if month >= 1 && month <= 12 { return 31; }
    return 0;
}

inline fn pack_ymd(y: i64, m: i64, d: i64) -> i64 {
    return y * 10000 + m * 100 + d;
}
