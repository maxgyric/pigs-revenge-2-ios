function mp_fighter_players_init() {
    if (!instance_exists(player))
    {
        return 0;
    }
    if (G.mp_role == 2 && !G.mp_on)
    {
        G.mp_pl[0] = instance_find(player, 0);
        G.mp_pl[1] = instance_find(player, 1);
        if (!instance_exists(G.mp_pl[1]))
        {
            G.mp_pl[1] = __c_instance_create(G.mp_start_x[1], G.mp_start_y[1], player);
        }
        for (var _mp_ci = 0; _mp_ci < 2; _mp_ci++)
        {
            var _mp_cp = G.mp_pl[_mp_ci];
            if (instance_exists(_mp_cp))
            {
                with (_mp_cp)
                {
                    x = G.mp_start_x[_mp_ci];
                    y = G.mp_start_y[_mp_ci];
                    mp_idx = _mp_ci;
                    mp_downed = 0;
                    downed = 0;
                    mp_revive_t = 0;
                    revive = 0;
                    mp_is_puppet = 1;
                    mp_head_id = clamp(G.mp_head[_mp_ci], 0, 2);
                    mp_head_spr = 70;
                    mp_eyes_spr = 65;
                    mp_mouth_spr = 71;
                    if (mp_head_id == 1)
                    {
                        mp_head_spr = 225;
                        mp_eyes_spr = 223;
                    }
                    if (mp_head_id == 2)
                    {
                        mp_head_spr = 226;
                        mp_eyes_spr = 224;
                    }
                    mp_dress_spr = G.dress_avaible[clamp(G.mp_lo_dress[_mp_ci], 0, 9), 1];
                    mp_hat_id = clamp(G.mp_lo_hat[_mp_ci], 0, 7);
                    mp_hat_spr = G.hat_avaible[mp_hat_id, 1];
                }
            }
        }
        G.mp_me = G.mp_pl[1];
        G.mp_local_slot = 1;
        view_object[0] = -4;
        G.mp_last_client_kill_eid = -1;
        return 0;
    }
    if (G.mp_role != 1 || (!G.mp_on && G.mp_cmd != 10))
    {
        return 0;
    }
    G.mp_pl[0] = instance_find(player, 0);
    G.mp_pl[1] = -1;
    G.mp_me = G.mp_pl[0];
    G.mp_local_slot = 0;
    G.mp_lo_head[0] = G.mp_head[0];
    G.mp_lo_dress[0] = G.selected_dress;
    G.mp_lo_hat[0] = G.selected_hat;
    G.mp_lo_sel[0] = G.selected_slot;
    for (var _mp_load_s = 0; _mp_load_s < 4; _mp_load_s++)
    {
        G.mp_lo_w[0, _mp_load_s] = G.weapon_slot[_mp_load_s];
    }
    for (var _mp_load_s = 0; _mp_load_s < 4; _mp_load_s++)
    {
        var _mp_load_weapon = G.mp_lo_w[0, _mp_load_s];
        for (var _mp_load_u = 0; _mp_load_u < 4; _mp_load_u++)
        {
            G.mp_lo_uw[0, (_mp_load_s * 4) + _mp_load_u] = 0;
            if (_mp_load_weapon >= 0)
            {
                G.mp_lo_uw[0, (_mp_load_s * 4) + _mp_load_u] = G.UW_map[_mp_load_weapon, _mp_load_u];
            }
        }
    }
    var _mp_p0 = G.mp_pl[0];
    var _mp_p1 = __c_instance_create(_mp_p0.x + 60, _mp_p0.y, player);
    G.mp_pl[1] = _mp_p1;
    with (_mp_p0)
    {
        mp_idx = 0;
        mp_downed = 0;
        mp_revive_t = 0;
        mp_is_puppet = 0;
        mp_head_id = G.mp_head[0];
        mp_head_spr = 70;
        mp_eyes_spr = 65;
        mp_mouth_spr = 71;
        if (mp_head_id == 1)
        {
            mp_head_spr = 225;
            mp_eyes_spr = 223;
        }
        if (mp_head_id == 2)
        {
            mp_head_spr = 226;
            mp_eyes_spr = 224;
        }
        mp_dress_spr = G.dress_avaible[G.selected_dress, 1];
        mp_hat_id = G.selected_hat;
        mp_hat_spr = G.hat_avaible[mp_hat_id, 1];
        mp_pl_rw = 0;
        mp_pl_dw = 0;
        mp_pl_wm = 0;
        mp_pl_rs = 0;
        mp_pl_ds = 0;
        mp_pl_cw = G.current_weapon;
        mp_pl_sel = G.selected_slot;
        for (var _mp_s = 0; _mp_s < 4; _mp_s++)
        {
            mp_pl_slot[_mp_s] = G.weapon_slot[_mp_s];
        }
        for (var _mp_w = 0; _mp_w < __c_array_height_2d(G.WPN); _mp_w++)
        {
            for (var _mp_u = 0; _mp_u < 4; _mp_u++)
            {
                mp_pl_uw[_mp_w, _mp_u] = G.UW_map[_mp_w, _mp_u];
            }
        }
    }
    with (_mp_p1)
    {
        mp_idx = 1;
        mp_downed = 0;
        mp_revive_t = 0;
        mp_is_puppet = 0;
        mp_head_id = clamp(G.mp_lo_head[1], 0, 2);
        if (G.mp_lo_head[1] > 2)
        {
            mp_head_id = clamp(G.mp_head[1], 0, 2);
        }
        mp_head_spr = 70;
        mp_eyes_spr = 65;
        mp_mouth_spr = 71;
        if (mp_head_id == 1)
        {
            mp_head_spr = 225;
            mp_eyes_spr = 223;
        }
        if (mp_head_id == 2)
        {
            mp_head_spr = 226;
            mp_eyes_spr = 224;
        }
        mp_dress_spr = G.dress_avaible[clamp(G.mp_lo_dress[1], 0, 9), 1];
        mp_hat_id = clamp(G.mp_lo_hat[1], 0, 7);
        mp_hat_spr = G.hat_avaible[mp_hat_id, 1];
        mp_pl_rw = 0;
        mp_pl_dw = 0;
        mp_pl_wm = 0;
        mp_pl_rs = 0;
        mp_pl_ds = 0;
        mp_pl_sel = clamp(G.mp_lo_sel[1], 0, 3);
        for (var _mp_s = 0; _mp_s < 4; _mp_s++)
        {
            mp_pl_slot[_mp_s] = G.mp_lo_w[1, _mp_s];
            if (mp_pl_slot[_mp_s] < 0 || mp_pl_slot[_mp_s] >= __c_array_height_2d(G.WPN))
            {
                mp_pl_slot[_mp_s] = -1;
            }
        }
        if (mp_pl_slot[0] < 0 && mp_pl_slot[1] < 0 && mp_pl_slot[2] < 0 && mp_pl_slot[3] < 0)
        {
            mp_pl_slot[0] = 0;
        }
        if (mp_pl_slot[mp_pl_sel] < 0)
        {
            mp_pl_sel = 0;
            for (var _mp_s = 0; _mp_s < 4; _mp_s++)
            {
                if (mp_pl_slot[_mp_s] >= 0)
                {
                    mp_pl_sel = _mp_s;
                    break;
                }
            }
        }
        mp_pl_cw = max(0, mp_pl_slot[mp_pl_sel]);
        for (var _mp_w = 0; _mp_w < __c_array_height_2d(G.WPN); _mp_w++)
        {
            for (var _mp_u = 0; _mp_u < 4; _mp_u++)
            {
                mp_pl_uw[_mp_w, _mp_u] = 0;
            }
        }
        for (var _mp_s = 0; _mp_s < 4; _mp_s++)
        {
            var _mp_weapon = mp_pl_slot[_mp_s];
            if (_mp_weapon >= 0)
            {
                for (var _mp_u = 0; _mp_u < 4; _mp_u++)
                {
                    mp_pl_uw[_mp_weapon, _mp_u] = G.mp_lo_uw[1, (_mp_s * 4) + _mp_u];
                }
            }
        }
        for (var _mp_s = 0; _mp_s < 4; _mp_s++)
        {
            if (mp_pl_slot[_mp_s] >= 0)
            {
                ammo_in_slot[_mp_s] = G.WPN[mp_pl_slot[_mp_s], 5] + ((ceil(G.WPN[mp_pl_slot[_mp_s], 5]) / 3) * mp_pl_uw[mp_pl_slot[_mp_s], 1]);
                ammo_in_slot[_mp_s] = ceil(ammo_in_slot[_mp_s]);
            }
            else
            {
                ammo_in_slot[_mp_s] = 0;
            }
        }
        selected_slot = mp_pl_sel;
        mp_pl_cw = mp_pl_slot[mp_pl_sel];
    }
    view_object[0] = -4;
    G.mp_defeat_spawned = 0;
    G.mp_win_sent = 0;
    G.mp_ctx_active = 0;
    G.mp_fighter_evt_count = 0;
    G.mp_fighter_evt_head = 0;
    G.mp_level = G.play_level;
    room_speed = 30;
    if (G.mp_mode == 1)
    {
        mp_duel_begin();
    }
}
