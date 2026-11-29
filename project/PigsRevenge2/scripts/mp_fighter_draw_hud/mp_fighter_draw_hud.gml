function mp_fighter_draw_hud() {
    if (!G.mp_on || (G.mp_role != 1 && G.mp_role != 2) || M != 12)
    {
        return 0;
    }
    if (G.mp_me == -1)
    {
        return 0;
    }
    if (!instance_exists(G.mp_me))
    {
        return 0;
    }
    if (instance_exists(part_deadplayer))
    {
        return 0;
    }
    var _mp_a = A;
    var _mp_partner_slot = 1 - G.mp_local_slot;
    var _mp_partner = G.mp_pl[_mp_partner_slot];
    var _mp_has_partner = 0;
    if (_mp_partner != -1)
    {
        _mp_has_partner = instance_exists(_mp_partner);
    }
    draw_set_font(F0);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    if (_mp_has_partner)
    {
        var _mp_hp = _mp_partner.hp;
        var _mp_down = _mp_partner.mp_downed;
        var _mp_revive = _mp_partner.mp_revive_t;
        if (G.mp_role == 2)
        {
            _mp_hp = G.mp_sn_p_hp[_mp_partner_slot];
            _mp_down = G.mp_sn_p_downed[_mp_partner_slot];
            _mp_revive = G.mp_sn_p_revive[_mp_partner_slot];
        }
        var _mp_head = clamp(G.mp_head[_mp_partner_slot], 0, 2);
        var _mp_icol = 16777215;
        if (_mp_down)
        {
            _mp_icol = 255;
        }
        draw_sprite_ext(__S(222), _mp_head, 30 * _mp_a, 82 * _mp_a, 0.34 * _mp_a, 0.34 * _mp_a, 0, _mp_icol, 1);
        if (_mp_down)
        {
            draw_healthbar(56 * _mp_a, 76 * _mp_a, 176 * _mp_a, 88 * _mp_a, (_mp_revive / 90) * 100, c_black, c_red, c_lime, 0, 1, 1);
        }
        else
        {
            for (var _mp_i = 0; _mp_i < _mp_hp; _mp_i++)
            {
                draw_sprite_ext(__S(45), 0, (66 * _mp_a) + (_mp_i * 30 * _mp_a), 82 * _mp_a, _mp_a * 0.45, _mp_a * 0.45, 0, c_white, 0.95);
                draw_sprite_ext(__S(45), 0, (66 * _mp_a) + (_mp_i * 30 * _mp_a), 82 * _mp_a, -_mp_a * 0.45, _mp_a * 0.45, 0, c_white, 0.95);
            }
        }
        var _mp_me_down0 = G.mp_me.mp_downed;
        if (G.mp_role == 2)
        {
            _mp_me_down0 = G.mp_sn_p_downed[G.mp_local_slot];
        }
        if (_mp_down && !_mp_me_down0)
        {
            var _mp_gui_x = ((_mp_partner.x - camera_get_view_x(view_camera[0])) * W) / max(1, camera_get_view_width(view_camera[0]));
            var _mp_gui_y = ((_mp_partner.y - camera_get_view_y(view_camera[0])) * H) / max(1, camera_get_view_height(view_camera[0]));
            if (_mp_gui_x < 0 || _mp_gui_x > W || _mp_gui_y < 0 || _mp_gui_y > H)
            {
                var _mp_ang = point_direction(CW, CH, _mp_gui_x, _mp_gui_y);
                var _mp_ex = clamp(_mp_gui_x, 40 * _mp_a, W - (40 * _mp_a));
                var _mp_ey = clamp(_mp_gui_y, 120 * _mp_a, H - (60 * _mp_a));
                var _mp_pulse = 1 + (0.15 * sin(current_time / 120));
                draw_set_colour(c_lime);
                draw_triangle(_mp_ex + lengthdir_x(22 * _mp_a * _mp_pulse, _mp_ang), _mp_ey + lengthdir_y(22 * _mp_a * _mp_pulse, _mp_ang), _mp_ex + lengthdir_x(14 * _mp_a, _mp_ang + 140), _mp_ey + lengthdir_y(14 * _mp_a, _mp_ang + 140), _mp_ex + lengthdir_x(14 * _mp_a, _mp_ang - 140), _mp_ey + lengthdir_y(14 * _mp_a, _mp_ang - 140), 0);
                var _mp_dist = floor(point_distance(G.mp_me.x, G.mp_me.y, _mp_partner.x, _mp_partner.y) / 10);
                draw_set_colour(c_white);
                draw_text_transformed(_mp_ex - lengthdir_x(30 * _mp_a, _mp_ang), _mp_ey - lengthdir_y(30 * _mp_a, _mp_ang), string(_mp_dist) + " м", 0.6 * _mp_a, 0.6 * _mp_a, 0);
            }
            draw_set_colour(c_black);
            draw_text_transformed(CW + 2, (H - (110 * _mp_a)) + 2, "Підніми напарника! Стань поруч", 0.8 * _mp_a, 0.8 * _mp_a, 0);
            draw_set_colour(c_yellow);
            draw_text_transformed(CW, H - (110 * _mp_a), "Підніми напарника! Стань поруч", 0.8 * _mp_a, 0.8 * _mp_a, 0);
            draw_set_colour(c_white);
        }
    }
    var _mp_me_down = G.mp_me.mp_downed;
    var _mp_me_rev = G.mp_me.mp_revive_t;
    if (G.mp_role == 2)
    {
        _mp_me_down = G.mp_sn_p_downed[G.mp_local_slot];
        _mp_me_rev = G.mp_sn_p_revive[G.mp_local_slot];
    }
    if (_mp_me_down)
    {
        draw_set_alpha(0.35);
        draw_set_colour(c_maroon);
        draw_rectangle(0, 0, W, H, false);
        draw_set_alpha(1);
        draw_set_colour(c_white);
        var _mp_t1 = "Чекай напарника...";
        if (_mp_me_rev > 0)
        {
            _mp_t1 = "Тебе піднімає напарник...";
        }
        draw_text_transformed(CW, CH - (25 * _mp_a), _mp_t1, 1.1 * _mp_a, 1.1 * _mp_a, 0);
        draw_text_transformed(CW, CH + (22 * _mp_a), "Він має стати поруч", 0.8 * _mp_a, 0.8 * _mp_a, 0);
        draw_healthbar(CW - (120 * _mp_a), CH + (55 * _mp_a), CW + (120 * _mp_a), CH + (68 * _mp_a), (_mp_me_rev / 90) * 100, c_black, c_red, c_lime, 0, 1, 1);
    }
    draw_set_colour(c_white);
}
