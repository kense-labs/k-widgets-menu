import std;
import widgets_menu from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for open_i in 0..2 {
        for id_i in 0..3 {
            for dis_i in 0..2 {
                for sep_i in 0..2 {
                    for sub_i in 0..2 {
                        let op = open_i == 1;
                        let iid = if id_i == 0 { -1 } else if id_i == 1 { 2 } else { 6 };
                        let dis = dis_i == 1;
                        let sep = sep_i == 1;
                        let sub = sub_i == 1;
                        var m = widgets_menu::MenuState { open: op, item_count: 5, invoked_id: -1, invocations: 0 };
                        let exp = op && iid >= 0 && iid < 5 && !dis && !sep;
                        let r = widgets_menu::invoke_item(m, iid, dis, sep, sub);
                        let post = if exp {
                            if sub {
                                !r.emitted && !r.closed_menu && m.open && m.invocations == 0
                            } else {
                                r.emitted && r.closed_menu && !m.open && m.invoked_id == iid && m.invocations == 1
                            }
                        } else {
                            r.rc > 0 && !r.emitted && m.invocations == 0
                        };
                        law(idx, exp, r.ok, post);
                        idx += 1;
                    }
                }
            }
        }
    }
}
