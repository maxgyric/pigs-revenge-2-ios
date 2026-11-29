function mp_fighter_ctx_push() {
    var _mp_player = argument0;
    if (!G.mp_on || G.mp_role != 1 || !instance_exists(_mp_player))
    {
        return 0;
    }
    if (G.mp_ctx_active)
    {
        return 0;
    }
    G.mp_ctx_active = 1;
    G.mp_ctx_owner = _mp_player;
    G.mp_ctx_rw = G.ready_walk;
    G.mp_ctx_dw = G.dir_walk;
    G.mp_ctx_wm = G.walk_mag;
    G.mp_ctx_rs = G.ready_shot;
    G.mp_ctx_ds = G.dir_shot;
    G.mp_ctx_cw = G.current_weapon;
    G.mp_ctx_sel = G.selected_slot;
    G.mp_ctx_slots = G.weapon_slot;
    G.mp_ctx_uw = G.UW_map;
    G.mp_ctx_dress = G.selected_dress;
    G.mp_ctx_hat = G.selected_hat;
    if (_mp_player.mp_idx == 0)
    {
        _mp_player.mp_pl_rw = G.ready_walk;
        _mp_player.mp_pl_dw = G.dir_walk;
        _mp_player.mp_pl_wm = G.walk_mag;
        _mp_player.mp_pl_rs = G.ready_shot;
        _mp_player.mp_pl_ds = G.dir_shot;
        _mp_player.mp_pl_cw = G.current_weapon;
        _mp_player.mp_pl_sel = G.selected_slot;
        _mp_player.mp_dress_spr = G.dress_avaible[G.selected_dress, 1];
        _mp_player.mp_hat_id = G.selected_hat;
        _mp_player.mp_hat_spr = G.hat_avaible[G.selected_hat, 1];
        for (var _mp_s = 0; _mp_s < 4; _mp_s++)
        {
            _mp_player.mp_pl_slot[_mp_s] = G.weapon_slot[_mp_s];
        }
        for (var _mp_w = 0; _mp_w < __c_array_height_2d(G.WPN); _mp_w++)
        {
            for (var _mp_u = 0; _mp_u < 4; _mp_u++)
            {
                _mp_player.mp_pl_uw[_mp_w, _mp_u] = G.UW_map[_mp_w, _mp_u];
            }
        }
    }
    else
    {
        var _mp_prev_sel = _mp_player.mp_pl_sel;
        if ((current_time - G.mp_in_t[1]) > 500)
        {
            _mp_player.mp_pl_rw = 0;
            _mp_player.mp_pl_rs = 0;
        }
        else
        {
            _mp_player.mp_pl_rw = G.mp_in_rw[1];
            _mp_player.mp_pl_dw = G.mp_in_dw[1];
            _mp_player.mp_pl_wm = G.mp_in_wm[1];
            _mp_player.mp_pl_rs = G.mp_in_rs[1];
            _mp_player.mp_pl_ds = G.mp_in_ds[1];
            var _mp_want_sel = clamp(G.mp_in_sel[1], 0, 3);
            if (_mp_player.mp_pl_slot[_mp_want_sel] >= 0)
            {
                _mp_player.mp_pl_sel = _mp_want_sel;
            }
        }
        if (_mp_player.mp_pl_rw && _mp_player.mp_pl_wm <= 0)
        {
            _mp_player.mp_pl_wm = 1;
        }
        if (_mp_player.mp_test_bot)
        {
            mp_fighter_bot_input(_mp_player);
        }
        if (_mp_player.mp_pl_sel != _mp_prev_sel)
        {
            _mp_player.reloading_time = -1;
            _mp_player.show_ammo = -1;
        }
        if (G.mp_in_reload[1])
        {
            G.mp_in_reload[1] = 0;
            var _mp_rw = _mp_player.mp_pl_slot[_mp_player.mp_pl_sel];
            if (_mp_rw >= 0 && _mp_player.reloading_time < 0)
            {
                _mp_player.reloading_time = G.WPN[_mp_rw, 7];
                _mp_player.reloading_time -= ceil(G.WPN[_mp_rw, 7] * _mp_player.mp_pl_uw[_mp_rw, 3]) / 6;
                _mp_player.reloading_time = max(1, floor(_mp_player.reloading_time));
            }
        }
    }
    if (_mp_player.mp_downed || (G.mp_duel_on && G.mp_duel_phase != 3))
    {
        _mp_player.mp_pl_rw = 0;
        _mp_player.mp_pl_rs = 0;
    }
    G.ready_walk = _mp_player.mp_pl_rw;
    G.dir_walk = _mp_player.mp_pl_dw;
    G.walk_mag = _mp_player.mp_pl_wm;
    G.ready_shot = _mp_player.mp_pl_rs;
    G.dir_shot = _mp_player.mp_pl_ds;
    G.selected_slot = clamp(_mp_player.mp_pl_sel, 0, 3);
    G.weapon_slot = _mp_player.mp_pl_slot;
    G.current_weapon = max(0, _mp_player.mp_pl_slot[G.selected_slot]);
    _mp_player.mp_pl_cw = G.current_weapon;
    G.UW_map = _mp_player.mp_pl_uw;
    G.selected_dress = 0;
    G.selected_hat = 0;
}
