namespace widgets_menu_core;

inline fn is_valid_item_id(id: i64, count: i64) -> bool {
    return id >= 0 && id < count;
}
