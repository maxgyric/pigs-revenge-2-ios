function mp_fighter_draw_downed() {
    var S = 0.4;
    timer++;
    var _mp_a = 90 + (90 * xscale);
    var _mp_cx = x;
    var _mp_cy = y - (12 * S);
    var _mp_rot = 90 * xscale;
    var _mp_tint = merge_colour(c_white, c_red, 0.35 + (0.25 * sin(timer / 6)));
    var _mp_pc = draw_get_color();
    var _mp_pa = draw_get_alpha();
    draw_set_color(_mp_tint);
    draw_set_alpha(0.85);
    draw_sprite_ext(__S(79), 0, x, y + (4 * S), 3.4 * S, 0.9 * S, 0, c_black, 1);
    var _mp_fx = _mp_cx + lengthdir_x(-20 * S, _mp_a);
    var _mp_fy = _mp_cy + lengthdir_y(-20 * S, _mp_a);
    DS(_mp_fx + lengthdir_x(14 * S, _mp_a - 90), _mp_fy + lengthdir_y(14 * S, _mp_a - 90), 66, 0, S, xscale, _mp_rot);
    DS(_mp_fx - lengthdir_x(14 * S, _mp_a - 90), _mp_fy - lengthdir_y(14 * S, _mp_a - 90), 66, 0, S, xscale, _mp_rot);
    DS(_mp_fx + lengthdir_x(14 * S, _mp_a - 90), _mp_fy + lengthdir_y(14 * S, _mp_a - 90), 67, 0, S, xscale, _mp_rot);
    DS(_mp_fx - lengthdir_x(14 * S, _mp_a - 90), _mp_fy - lengthdir_y(14 * S, _mp_a - 90), 67, 0, S, xscale, _mp_rot);
    DS(_mp_cx + lengthdir_x(60 * S, _mp_a), _mp_cy + lengthdir_y(60 * S, _mp_a), mp_dress_spr, 0, S, xscale, _mp_rot);
    var _mp_hx = _mp_cx + lengthdir_x(85 * S, _mp_a);
    var _mp_hy = _mp_cy + lengthdir_y(85 * S, _mp_a);
    DS(_mp_hx, _mp_hy, mp_head_spr, 0, S * xscale, xscale, 90);
    DS(_mp_hx, _mp_hy, mp_eyes_spr, 2, S * xscale, xscale, 90);
    DS(_mp_hx, _mp_hy, mp_mouth_spr, 0, S * xscale, xscale, 90);
    if (mp_hat_id != 0)
    {
        DS(_mp_hx, _mp_hy, mp_hat_spr, 0, S * xscale, xscale, 90);
    }
    draw_set_color(_mp_pc);
    draw_set_alpha(1);
    var _mp_rev = mp_revive_t;
    if (G.mp_role == 2)
    {
        _mp_rev = revive;
    }
    draw_healthbar(x - 40, y - 78, x + 40, y - 70, (_mp_rev / 90) * 100, c_black, c_red, c_lime, 0, 1, 1);
    if (mp_revive_near || (G.mp_role == 2 && _mp_rev > 0))
    {
        draw_set_font(F0);
        draw_set_color(c_lime);
        draw_text_transformed(x - 8, y - 110, "+", 1, 1, 0);
        draw_set_color(_mp_pc);
    }
    draw_set_alpha(_mp_pa);
}
