function mp_duel_draw() {
    if (!G.mp_duel_on || M != 12)
    {
        return 0;
    }
    var _s = A;
    var _me = clamp(G.mp_local_slot, 0, 1);
    var _i = 0;
    var _x1 = 0;
    var _y1 = 0;
    var _x2 = 0;
    var _y2 = 0;
    var _w = 0;
    var _c = 0;
    var _lab = "";
    var _bw = 0;
    var _bh = 0;
    var _spr = 0;
    var _sc = 0;
    var _mx = __c_mouse_x();
    var _my = __c_mouse_y();
    var _rel = mouse_check_button_released(mb_any);
    var _kx = W / max(1, camera_get_view_width(view_camera[0]));
    var _ky = H / max(1, camera_get_view_height(view_camera[0]));
    var _sec = ceil(G.mp_duel_t / 30);
    draw_set_font(F0);
    _x1 = (((room_width - G.mp_duel_aw) / 2) - camera_get_view_x(view_camera[0])) * _kx;
    _x2 = (((room_width + G.mp_duel_aw) / 2) - camera_get_view_x(view_camera[0])) * _kx;
    _y1 = (((room_height - G.mp_duel_ah) / 2) - camera_get_view_y(view_camera[0])) * _ky;
    _y2 = (((room_height + G.mp_duel_ah) / 2) - camera_get_view_y(view_camera[0])) * _ky;
    draw_set_colour((G.mp_duel_aw < G.mp_dc_aw0) ? c_red : make_color_rgb(200, 60, 50));
    for (_i = 0; _i < 4; _i += 1)
    {
        draw_rectangle(_x1 - _i, _y1 - _i, _x2 + _i, _y2 + _i, true);
    }
    mp_ui_text(W / 2, 30 * _s, mp_duel_name(0, 0) + "   " + string(G.mp_duel_score[0]) + " : " + string(G.mp_duel_score[1]) + "   " + mp_duel_name(1, 0), 0.8 * _s, 65535, W * 0.6);
    if (G.mp_duel_phase == 3)
    {
        mp_ui_text(W / 2, 92 * _s, string(_sec), 0.7 * _s, (_sec <= 10) ? 255 : 16777215, 200);
    }
    _bw = min(W * 0.28, 360 * _s);
    _bh = 18 * _s;
    for (_i = 0; _i < 2; _i += 1)
    {
        _x1 = (_i == 0) ? ((W / 2) - (16 * _s) - _bw) : ((W / 2) + (16 * _s));
        _y1 = 54 * _s;
        draw_set_colour(c_black);
        draw_rectangle(_x1 - 2, _y1 - 2, _x1 + _bw + 2, _y1 + _bh + 2, false);
        _w = _bw * clamp(G.mp_duel_hp[_i] / max(1, G.mp_dc_hp), 0, 1);
        _c = (G.mp_duel_flash[_i] > 0) ? 16777215 : ((_i == _me) ? make_color_rgb(70, 200, 80) : make_color_rgb(220, 70, 60));
        draw_set_colour(_c);
        if (_i == 0)
        {
            draw_rectangle((_x1 + _bw) - _w, _y1, _x1 + _bw, _y1 + _bh, false);
        }
        else
        {
            draw_rectangle(_x1, _y1, _x1 + _w, _y1 + _bh, false);
        }
    }
    if (G.mp_duel_flash[_me] > 0)
    {
        draw_set_alpha(0.25);
        draw_set_colour(c_red);
        draw_rectangle(0, 0, W, H, false);
        draw_set_alpha(1);
    }
    switch (G.mp_duel_phase)
    {
        case 1:
            draw_set_alpha(0.6);
            draw_set_colour(c_black);
            draw_rectangle(0, 110 * _s, W, H, false);
            draw_set_alpha(1);
            mp_ui_text(W / 2, H * 0.24, "Раунд " + string(G.mp_duel_round) + ": обери зброю  (" + string(_sec) + ")", 0.85 * _s, 65535, W - 40);
            _bw = min(W * 0.26, 300 * _s);
            _bh = H * 0.42;
            for (_i = 0; _i < 3; _i += 1)
            {
                _x1 = ((W / 2) - (1.5 * _bw) - (20 * _s)) + (_i * (_bw + (20 * _s)));
                _x2 = _x1 + _bw;
                _y1 = H * 0.32;
                _y2 = _y1 + _bh;
                _c = G.mp_duel_pick[_me] == _i || G.mp_duel_mypick == _i;
                draw_set_colour(_c ? make_color_rgb(34, 70, 30) : make_color_rgb(32, 28, 34));
                draw_rectangle(_x1, _y1, _x2, _y2, false);
                draw_set_colour(_c ? c_lime : make_color_rgb(200, 170, 110));
                draw_rectangle(_x1, _y1, _x2, _y2, true);
                draw_rectangle(_x1 + 2, _y1 + 2, _x2 - 2, _y2 - 2, true);
                _w = clamp(G.mp_duel_offer[_i], 0, __c_array_height_2d(G.WPN) - 1);
                _spr = G.WPN[_w, 8];
                _sc = min((_bw * 0.8) / max(1, sprite_get_width(__S(_spr))), (_bh * 0.5) / max(1, sprite_get_height(__S(_spr))));
                draw_sprite_pos(__S(_spr), 0, ((_x1 + _x2) / 2) - ((sprite_get_width(__S(_spr)) * _sc) / 2), (_y1 + (_bh * 0.38)) - ((sprite_get_height(__S(_spr)) * _sc) / 2), ((_x1 + _x2) / 2) + ((sprite_get_width(__S(_spr)) * _sc) / 2), (_y1 + (_bh * 0.38)) - ((sprite_get_height(__S(_spr)) * _sc) / 2), ((_x1 + _x2) / 2) + ((sprite_get_width(__S(_spr)) * _sc) / 2), _y1 + (_bh * 0.38) + ((sprite_get_height(__S(_spr)) * _sc) / 2), ((_x1 + _x2) / 2) - ((sprite_get_width(__S(_spr)) * _sc) / 2), _y1 + (_bh * 0.38) + ((sprite_get_height(__S(_spr)) * _sc) / 2), 1);
                mp_ui_text((_x1 + _x2) / 2, _y1 + (_bh * 0.78), G.WPN[_w, 1], 0.7 * _s, 16777215, _bw - 12);
                mp_ui_text((_x1 + _x2) / 2, _y1 + (_bh * 0.9), "урон " + string(round(mp_duel_wdmg(_w))) + "  набої " + string(G.WPN[_w, 5]), 0.45 * _s, make_color_rgb(180, 180, 190), _bw - 12);
                if (_rel && G.mp_duel_pick[_me] == 255 && point_in_rectangle(_mx, _my, _x1, _y1, _x2, _y2))
                {
                    _rel = 0;
                    mouse_clear(mb_any);
                    PS(1);
                    if (G.mp_role == 1)
                    {
                        G.mp_duel_pick[0] = _i;
                    }
                    else if (G.mp_sock >= 0)
                    {
                        G.mp_duel_mypick = _i;
                        buffer_seek(G.mp_buf, buffer_seek_start, 0);
                        buffer_write(G.mp_buf, buffer_u8, 34);
                        buffer_write(G.mp_buf, buffer_u8, _i);
                        network_send_packet(G.mp_sock, G.mp_buf, buffer_tell(G.mp_buf));
                    }
                }
            }
            _lab = (G.mp_duel_pick[1 - _me] != 255) ? "Суперник уже обрав" : "Суперник обирає...";
            mp_ui_text(W / 2, (H * 0.32) + _bh + (30 * _s), _lab, 0.55 * _s, 16776960, W - 40);
            break;
        case 2:
            _lab = mp_duel_name(0, 1) + ": " + G.WPN[clamp(G.mp_duel_offer[clamp(G.mp_duel_pick[0], 0, 2)], 0, __c_array_height_2d(G.WPN) - 1), 1] + "   проти   " + mp_duel_name(1, 1) + ": " + G.WPN[clamp(G.mp_duel_offer[clamp(G.mp_duel_pick[1], 0, 2)], 0, __c_array_height_2d(G.WPN) - 1), 1];
            mp_ui_text(W / 2, H * 0.3, _lab, 0.6 * _s, 16777215, W - 40);
            mp_ui_text(W / 2, H * 0.45, string(max(1, _sec)), 2.5 * _s, 65535, W);
            break;
        case 4:
            if (G.mp_duel_winner == 255)
            {
                _lab = "Нічия";
            }
            else
            {
                _lab = "Раунд: " + mp_duel_name(G.mp_duel_winner, 1);
            }
            mp_ui_text(W / 2, H * 0.42, _lab, 1.3 * _s, (G.mp_duel_winner == _me) ? 65280 : ((G.mp_duel_winner == 255) ? 16777215 : 255), W - 40);
            break;
        case 5:
            draw_set_alpha(0.65);
            draw_set_colour(c_black);
            draw_rectangle(0, 0, W, H, false);
            draw_set_alpha(1);
            mp_ui_text(W / 2, H * 0.36, "Переміг " + mp_duel_name(G.mp_duel_winner, 1) + "!", 1.6 * _s, (G.mp_duel_winner == _me) ? 65280 : 255, W - 40);
            mp_ui_text(W / 2, H * 0.52, string(G.mp_duel_score[0]) + " : " + string(G.mp_duel_score[1]), 1.2 * _s, 65535, W - 40);
            mp_ui_text(W / 2, H * 0.66, "Повернення в лобі...", 0.6 * _s, 16777215, W - 40);
            break;
    }
    draw_set_colour(c_white);
    draw_set_alpha(1);
    return 1;
}
