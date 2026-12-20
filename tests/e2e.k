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
    print("E2E OK");
}
