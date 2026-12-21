namespace widgets_menu;

import std;
import .internal.widgets_menu_core;

struct MenuState {
    open:        bool = true,
    item_count:  i64  = 6,
    invoked_id:  i64  = -1,
    invocations: i64  = 0,
}

struct InvokeResult {
    ok:          bool = false,
    rc:          i64  = 0,
    closed_menu: bool = false,
    emitted:     bool = false,
}

inline fn menu_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "menu_closed"; }
    if rc == 2 { return "item_out_of_range"; }
    if rc == 3 { return "item_not_invocable"; }
    return "unknown_error";
}

inline fn invoke_item(m: MenuState&, item_id: i64, item_disabled: bool, is_separator: bool, has_submenu: bool) -> InvokeResult {
    if !m.open {
        return InvokeResult { ok: false, rc: 1, .. };
    }
    if !widgets_menu_core::is_valid_item_id(item_id, m.item_count) {
        return InvokeResult { ok: false, rc: 2, .. };
    }
    if item_disabled || is_separator {
        return InvokeResult { ok: false, rc: 3, .. };
    }
    if has_submenu {
        return InvokeResult { ok: true, rc: 0, closed_menu: false, emitted: false };
    }
    m.invoked_id = item_id;
    m.invocations += 1;
    m.open = false;
    return InvokeResult { ok: true, rc: 0, closed_menu: true, emitted: true };
}
