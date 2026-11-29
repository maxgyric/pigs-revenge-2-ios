function mp_fighter_admin_mp_button() {
    var _mp_bw = max(100, 100 * A);
    if (!G.mp_on || M != 12 || !G.game_active || G.adm_open || G.mp_overlay)
    {
        return 0;
    }
    var _mp_bh = max(56, 50 * A);
    var _mp_x1 = W - (85 * A) - _mp_bw;
    var _mp_y1 = 4 * A;
    draw_set_font(F0);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(0.5);
    draw_set_colour(make_color_rgb(150, 30, 30));
    draw_rectangle(_mp_x1, _mp_y1, _mp_x1 + _mp_bw, _mp_y1 + _mp_bh, false);
    draw_set_alpha(1);
    draw_set_colour(c_white);
    draw_rectangle(_mp_x1, _mp_y1, _mp_x1 + _mp_bw, _mp_y1 + _mp_bh, true);
    draw_text_transformed(_mp_x1 + (_mp_bw / 2), _mp_y1 + (_mp_bh / 2), "ADMIN", 0.8 * A, 0.8 * A, 0);
    if (mouse_check_button_released(mb_any) && point_in_rectangle(__c_mouse_x(), __c_mouse_y(), _mp_x1, _mp_y1, _mp_x1 + _mp_bw, _mp_y1 + _mp_bh))
    {
        G.adm_open = 1;
        G.adm_lev = G.play_level;
        G.adm_reset = 0;
        mouse_clear(mb_any);
    }
}
