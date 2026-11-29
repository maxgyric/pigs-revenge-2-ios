function mp_fighter_admin_test_button() {
    if (!G.game_active)
    {
        return 0;
    }
    var _mp_tap = mouse_check_button_released(mb_any);
    var _mp_mx = __c_mouse_x();
    var _mp_my = __c_mouse_y();
    draw_set_font(F0);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    if (!G.mp_test_local && G.mp_on && G.mp_role == 1 && G.adm_open && M == 12)
    {
        var _mp_kx1 = ((W * 2) / 3) + (10 * A);
        var _mp_ky1 = H - (90 * A);
        var _mp_kx2 = W - (10 * A);
        var _mp_ky2 = H - (20 * A);
        draw_set_colour(make_color_rgb(120, 40, 40));
        draw_rectangle(_mp_kx1, _mp_ky1, _mp_kx2, _mp_ky2, false);
        draw_set_colour(c_white);
        draw_rectangle(_mp_kx1, _mp_ky1, _mp_kx2, _mp_ky2, true);
        draw_text_transformed((_mp_kx1 + _mp_kx2) / 2, (_mp_ky1 + _mp_ky2) / 2, "MP тест: покласти напарника", 0.7 * A, 0.7 * A, 0);
        if (_mp_tap && point_in_rectangle(_mp_mx, _mp_my, _mp_kx1, _mp_ky1, _mp_kx2, _mp_ky2))
        {
            var _mp_mate = G.mp_pl[1];
            mp_fighter_set_down(_mp_mate);
            mouse_clear(mb_any);
        }
        return 0;
    }
    if (!G.mp_test_local)
    {
        if (!G.adm_open || G.mp_role != 0 || M != 13)
        {
            return 0;
        }
        var _mp_x1 = ((W * 2) / 3) + (10 * A);
        var _mp_y1 = H - (90 * A);
        var _mp_x2 = W - (10 * A);
        var _mp_y2 = H - (20 * A);
        draw_set_colour(make_color_rgb(30, 95, 55));
        draw_rectangle(_mp_x1, _mp_y1, _mp_x2, _mp_y2, false);
        draw_set_colour(c_white);
        draw_rectangle(_mp_x1, _mp_y1, _mp_x2, _mp_y2, true);
        draw_text_transformed((_mp_x1 + _mp_x2) / 2, (_mp_y1 + _mp_y2) / 2, "MP тест: локальний P2 (бот)", 0.7 * A, 0.7 * A, 0);
        if ((_mp_tap && point_in_rectangle(_mp_mx, _mp_my, _mp_x1, _mp_y1, _mp_x2, _mp_y2)) || keyboard_check_pressed(vk_f2))
        {
            G.mp_test_pending = 1;
            G.adm_open = 0;
            V[0] = 12;
            _Sout = 0.99;
            mouse_clear(mb_any);
        }
        return 0;
    }
    if (M != 12)
    {
        return 0;
    }
    var _mp_bw = 118 * A;
    var _mp_bh = 34 * A;
    var _mp_x0 = CW - (2.5 * _mp_bw) - (8 * A);
    var _mp_by = 112 * A;
    var _mp_hit = -1;
    for (var _mp_i = 0; _mp_i < 5; _mp_i++)
    {
        var _mp_bx = _mp_x0 + (_mp_i * (_mp_bw + (4 * A)));
        draw_set_alpha(0.7);
        draw_set_colour(make_color_rgb(30, 95, 55));
        draw_rectangle(_mp_bx, _mp_by, _mp_bx + _mp_bw, _mp_by + _mp_bh, false);
        draw_set_alpha(1);
        draw_set_colour(c_white);
        draw_rectangle(_mp_bx, _mp_by, _mp_bx + _mp_bw, _mp_by + _mp_bh, true);
        var _mp_label = "Кінець тесту";
        if (_mp_i == 0)
        {
            _mp_label = "P2: впасти";
        }
        if (_mp_i == 1)
        {
            _mp_label = "Я: впасти";
        }
        if (_mp_i == 2)
        {
            _mp_label = "До P2";
        }
        if (_mp_i == 3)
        {
            _mp_label = "P2: стоп/рух";
        }
        draw_text_transformed(_mp_bx + (_mp_bw / 2), _mp_by + (_mp_bh / 2), _mp_label, 0.55 * A, 0.55 * A, 0);
        if (_mp_tap && point_in_rectangle(_mp_mx, _mp_my, _mp_bx, _mp_by, _mp_bx + _mp_bw, _mp_by + _mp_bh))
        {
            _mp_hit = _mp_i;
        }
    }
    if (keyboard_check_pressed(vk_f2))
    {
        _mp_hit = 4;
    }
    var _mp_p0 = G.mp_pl[0];
    var _mp_p1 = G.mp_pl[1];
    switch (_mp_hit)
    {
        case 0:
            if (mp_fighter_alive(_mp_p1))
            {
                _mp_p1.hp = -1;
                _mp_p1.immune = 0;
            }
            break;
        case 1:
            if (mp_fighter_alive(_mp_p0))
            {
                _mp_p0.hp = -1;
                _mp_p0.immune = 0;
            }
            break;
        case 2:
            if (_mp_p0 != -1 && _mp_p1 != -1)
            {
                if (instance_exists(_mp_p0) && instance_exists(_mp_p1))
                {
                    _mp_p0.x = _mp_p1.x + 30;
                    _mp_p0.y = _mp_p1.y;
                    _mp_p0.speed = 0;
                }
            }
            break;
        case 3:
            G.mp_bot_idle = !G.mp_bot_idle;
            break;
        case 4:
            G.mp_test_pending = -1;
            break;
    }
    if (_mp_hit >= 0)
    {
        show_debug_message("GURT mp test: toolbar " + string(_mp_hit));
        mouse_clear(mb_any);
    }
}
