function mp_ui_text() {
    var _mpui_txt = argument2;
    var _fit = min(argument3, argument5 / max(1, string_width(argument2)));
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_colour(argument4);
    draw_text_transformed(argument0, argument1, argument2, _fit, _fit, 0);
    draw_set_colour(c_white);
}
