import std;
import widgets_menu from "..";

fn main() {
    var m = widgets_menu::MenuState { open: true, item_count: 5, invoked_id: -1, invocations: 0 };
    let r = widgets_menu::invoke_item(m, 2, false, false, false);
    assert(r.ok && r.emitted && r.closed_menu && !m.open && m.invoked_id == 2 && m.invocations == 1);

    m.open = true;
    let dis = widgets_menu::invoke_item(m, 1, true, false, false);
    assert(!dis.ok && dis.rc == 3 && !dis.emitted && m.open && m.invocations == 1);
    assert(widgets_menu::menu_diagnostic(dis.rc) == "item_not_invocable");

    let sub = widgets_menu::invoke_item(m, 3, false, false, true);
    assert(sub.ok && !sub.emitted && !sub.closed_menu && m.open);
    assert(widgets_menu::menu_diagnostic(0) == "ok");
    assert(widgets_menu::menu_diagnostic(1) == "menu_closed");
    assert(widgets_menu::menu_diagnostic(2) == "item_out_of_range");
    assert(widgets_menu::menu_diagnostic(3) == "item_not_invocable");
    assert(widgets_menu::menu_diagnostic(99) == "unknown_error");
    var cov_s_1 = widgets_menu::MenuState { open: false, item_count: 5, invoked_id: -1, invocations: 0 };
    let cov_r_1 = widgets_menu::invoke_item(cov_s_1, 2, false, false, false);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_m2 = widgets_menu::MenuState { open: true, item_count: 5, invoked_id: -1, invocations: 0 };
    let cov_oob = widgets_menu::invoke_item(cov_m2, 9, false, false, false);
    assert(!cov_oob.ok && cov_oob.rc == 2);
    print("E2E OK");
}
