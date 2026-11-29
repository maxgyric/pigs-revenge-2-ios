function mp_ui_btn() {
    var _x1 = argument0;
    var _y1 = argument1;
    var _x2 = argument2;
    var _y2 = argument3;
    var _col = argument4;
    var _lab = argument5;
    var _sc = argument6;
    var _en = argument7;
    var _mx = __c_mouse_x();
    var _my = __c_mouse_y();
    var _over = _mx >= _x1 && _mx <= _x2 && _my >= _y1 && _my <= _y2;
    var _fit = 1;
    if (!_en)
    {
        _col = make_color_rgb(58, 58, 62);
    }
    else if (_over && mouse_check_button(mb_any) && mp_ui_input_ok)
    {
        _col = merge_colour(_col, c_white, 0.3);
    }
    draw_set_colour(_col);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    if (_en)
    {
        draw_set_colour(c_white);
    }
    else
    {
        draw_set_colour(make_color_rgb(110, 110, 110));
    }
    draw_rectangle(_x1, _y1, _x2, _y2, true);
    if (_lab != "")
    {
        _fit = min(_sc, (_x2 - _x1 - 16) / max(1, string_width(_lab)));
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text_transformed((_x1 + _x2) / 2, (_y1 + _y2) / 2, _lab, _fit, _fit, 0);
    }
    draw_set_colour(c_white);
    if (_en && _over && mp_ui_tap)
    {
        mp_ui_tap = 0;
        mouse_clear(mb_any);
        PS(1);
        return 1;
    }
    return 0;
}
