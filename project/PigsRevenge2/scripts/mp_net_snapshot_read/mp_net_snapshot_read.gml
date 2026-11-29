function mp_net_snapshot_read() {
    var _bf = argument0;
    var _size = argument1;
    var _i = 0;
    var _j = 0;
    var _n = 0;
    var _f = 0;
    var _v = 0;
    var _e = 0;
    var _ht = 0;
    var _tmp = -1;
    if (_size < 121)
    {
        return 0;
    }
    G.mp_sn_seq = buffer_read(_bf, buffer_u16);
    _ht = buffer_read(_bf, buffer_f64);
    if (G.mp_sn_n > 0)
    {
        G.mp_sn_dt = clamp(_ht - G.mp_sn_host_t, 10, 250);
    }
    else
    {
        G.mp_sn_dt = 50;
    }
    G.mp_sn_host_t = _ht;
    G.mp_host_time = _ht;
    G.mp_sn_t = current_time;
    G.mp_sn_rx_t = current_time;
    G.mp_snap_t = current_time;
    G.mp_sn_battle_time = buffer_read(_bf, buffer_f32);
    G.mp_sn_kills = buffer_read(_bf, buffer_u16);
    G.mp_sn_money = buffer_read(_bf, buffer_u32);
    G.mp_sn_quest_id = buffer_read(_bf, buffer_u8);
    G.mp_sn_quest_f = buffer_read(_bf, buffer_s16);
    for (_i = 0; _i < 7; _i += 1)
    {
        G.mp_sn_quest_v[_i] = buffer_read(_bf, buffer_s32);
    }
    for (_i = 0; _i < 5; _i += 1)
    {
        G.mp_sn_pwrup[_i] = buffer_read(_bf, buffer_u16);
    }
    _f = buffer_read(_bf, buffer_u8);
    G.mp_sn_is_win = (_f & 1) != 0;
    G.mp_sn_defeat = (_f & 2) != 0;
    G.mp_sn_go = (_f & 4) != 0;
    G.mp_level_go = G.mp_sn_go;
    G.mp_sn_got_medal = buffer_read(_bf, buffer_u8);
    G.mp_sn_v3 = buffer_read(_bf, buffer_u16);
    for (_i = 0; _i < 2; _i += 1)
    {
        _f = buffer_read(_bf, buffer_u8);
        if (G.mp_sn_p_exists[_i] && G.mp_sn_n > 0)
        {
            G.mp_sn_p_px[_i] = G.mp_sn_p_x[_i];
            G.mp_sn_p_py[_i] = G.mp_sn_p_y[_i];
        }
        G.mp_snap_px[_i] = G.mp_target_x[_i];
        G.mp_snap_py[_i] = G.mp_target_y[_i];
        G.mp_snap_pd[_i] = G.mp_target_dir[_i];
        G.mp_sn_p_flags[_i] = _f;
        G.mp_sn_p_exists[_i] = (_f & 64) != 0;
        G.mp_sn_p_xscale[_i] = 1 - (2 * (_f & 1));
        G.mp_sn_p_immune[_i] = 0;
        G.mp_sn_p_downed[_i] = (_f & 8) != 0;
        G.mp_sn_p_shot2[_i] = (_f & 32) != 0;
        G.mp_sn_p_x[_i] = buffer_read(_bf, buffer_s16);
        G.mp_sn_p_y[_i] = buffer_read(_bf, buffer_s16);
        if (G.mp_sn_n == 0 || !(G.mp_sn_p_flags[_i] & 64))
        {
            G.mp_sn_p_px[_i] = G.mp_sn_p_x[_i];
            G.mp_sn_p_py[_i] = G.mp_sn_p_y[_i];
        }
        G.mp_sn_p_hsp[_i] = buffer_read(_bf, buffer_s16) / 100;
        G.mp_sn_p_vsp[_i] = buffer_read(_bf, buffer_s16) / 100;
        G.mp_sn_p_look[_i] = (buffer_read(_bf, buffer_u16) * 360) / 65536;
        G.mp_sn_p_dw[_i] = (buffer_read(_bf, buffer_u16) * 360) / 65536;
        G.mp_sn_p_wm[_i] = buffer_read(_bf, buffer_u8) / 255;
        _v = buffer_read(_bf, buffer_u8);
        G.mp_sn_p_rw[_i] = (_v & 1) != 0;
        G.mp_sn_p_rs[_i] = (_v & 2) != 0;
        G.mp_sn_p_ds[_i] = (buffer_read(_bf, buffer_u16) * 360) / 65536;
        G.mp_sn_p_hp[_i] = buffer_read(_bf, buffer_u8);
        G.mp_sn_p_immune[_i] = buffer_read(_bf, buffer_u8);
        G.mp_sn_p_revive[_i] = buffer_read(_bf, buffer_u8);
        _v = buffer_read(_bf, buffer_u8);
        if (_v == 255)
        {
            _v = -1;
        }
        G.mp_sn_p_cw[_i] = _v;
        G.mp_sn_p_sel[_i] = buffer_read(_bf, buffer_u8);
        G.mp_sn_p_ammo[_i] = buffer_read(_bf, buffer_u16);
        G.mp_sn_p_rt[_i] = buffer_read(_bf, buffer_s16);
        _v = 1;
        if (G.mp_sn_p_cw[_i] >= 0)
        {
            _v = max(1, G.WPN[G.mp_sn_p_cw[_i], 7]);
        }
        if (G.mp_sn_p_rt[_i] < 0)
        {
            G.mp_sn_p_rel[_i] = 0;
        }
        else
        {
            G.mp_sn_p_rel[_i] = clamp(1 - (G.mp_sn_p_rt[_i] / _v), 0, 1);
        }
        G.mp_target_x[_i] = G.mp_sn_p_x[_i];
        G.mp_target_y[_i] = G.mp_sn_p_y[_i];
        G.mp_target_dir[_i] = G.mp_sn_p_look[_i];
        G.mp_target_hp[_i] = G.mp_sn_p_hp[_i];
        G.mp_target_flags[_i] = _f;
        G.mp_target_revive[_i] = G.mp_sn_p_revive[_i] / 3;
        G.mp_target_weapon[_i] = max(0, G.mp_sn_p_cw[_i]);
        G.mp_target_sel[_i] = G.mp_sn_p_sel[_i];
        G.mp_target_ammo[_i] = G.mp_sn_p_ammo[_i];
        G.mp_target_reload[_i] = (G.mp_sn_p_rt[_i] * 255) / _v;
    }
    _tmp = G.mp_sn_e_lmap;
    G.mp_sn_e_lmap = G.mp_sn_e_map;
    G.mp_sn_e_map = _tmp;
    ds_map_clear(G.mp_sn_e_map);
    for (_i = 0; _i < G.mp_sn_en; _i += 1)
    {
        G.mp_sn_e_lx[_i] = G.mp_sn_e_x[_i];
        G.mp_sn_e_ly[_i] = G.mp_sn_e_y[_i];
    }
    _n = 0;
    if ((buffer_tell(_bf) + 2) <= _size)
    {
        _n = buffer_read(_bf, buffer_u16);
    }
    for (_i = 0; _i < _n && (buffer_tell(_bf) + 16) <= _size; _i += 1)
    {
        _e = buffer_read(_bf, buffer_u16);
        G.mp_sn_e_eid[_i] = _e;
        G.mp_sn_e_spr0[_i] = buffer_read(_bf, buffer_u16);
        G.mp_sn_e_spr1[_i] = buffer_read(_bf, buffer_u16);
        G.mp_sn_e_x[_i] = buffer_read(_bf, buffer_s16);
        G.mp_sn_e_y[_i] = buffer_read(_bf, buffer_s16);
        _f = buffer_read(_bf, buffer_u8);
        G.mp_sn_e_flags[_i] = _f;
        G.mp_sn_e_goback[_i] = _f & 1;
        G.mp_sn_e_xscale[_i] = 1 - (_f & 2);
        G.mp_sn_e_boss[_i] = (_f & 4) != 0;
        G.mp_sn_e_frame[_i] = buffer_read(_bf, buffer_u8);
        G.mp_sn_e_scale[_i] = buffer_read(_bf, buffer_u8) / 50;
        G.mp_sn_e_hp[_i] = buffer_read(_bf, buffer_u8) / 255;
        G.mp_sn_e_flame[_i] = buffer_read(_bf, buffer_u8);
        G.mp_sn_e_flame_start[_i] = buffer_read(_bf, buffer_u8) / 100;
        if (ds_map_exists(G.mp_sn_e_lmap, _e))
        {
            _j = ds_map_find_value(G.mp_sn_e_lmap, _e);
            G.mp_sn_e_px[_i] = G.mp_sn_e_lx[_j];
            G.mp_sn_e_py[_i] = G.mp_sn_e_ly[_j];
            G.mp_sn_e_new[_i] = 0;
        }
        else
        {
            G.mp_sn_e_px[_i] = G.mp_sn_e_x[_i];
            G.mp_sn_e_py[_i] = G.mp_sn_e_y[_i];
            G.mp_sn_e_new[_i] = 1;
        }
        ds_map_replace(G.mp_sn_e_map, _e, _i);
    }
    G.mp_sn_en = _i;
    ds_map_clear(G.mp_sn_w_map);
    _n = 0;
    if ((buffer_tell(_bf) + 1) <= _size)
    {
        _n = buffer_read(_bf, buffer_u8);
    }
    for (_i = 0; _i < _n && (buffer_tell(_bf) + 10) <= _size; _i += 1)
    {
        G.mp_sn_w_pid[_i] = buffer_read(_bf, buffer_u32);
        G.mp_sn_w_x[_i] = buffer_read(_bf, buffer_s16);
        G.mp_sn_w_y[_i] = buffer_read(_bf, buffer_s16);
        G.mp_sn_w_type[_i] = buffer_read(_bf, buffer_u8);
        G.mp_sn_w_picked[_i] = buffer_read(_bf, buffer_u8);
        ds_map_replace(G.mp_sn_w_map, G.mp_sn_w_pid[_i], _i);
    }
    G.mp_sn_wn = _i;
    if (G.mp_duel_on && G.mp_sn_wn == _n && (buffer_tell(_bf) + 19) <= _size)
    {
        if (buffer_read(_bf, buffer_u8) == 209)
        {
            G.mp_duel_phase = buffer_read(_bf, buffer_u8);
            G.mp_duel_round = buffer_read(_bf, buffer_u8);
            G.mp_duel_score[0] = buffer_read(_bf, buffer_u8);
            G.mp_duel_score[1] = buffer_read(_bf, buffer_u8);
            G.mp_duel_hp[0] = buffer_read(_bf, buffer_u8);
            G.mp_duel_hp[1] = buffer_read(_bf, buffer_u8);
            G.mp_duel_t = buffer_read(_bf, buffer_u16);
            G.mp_duel_aw = buffer_read(_bf, buffer_u16);
            G.mp_duel_ah = buffer_read(_bf, buffer_u16);
            for (_i = 0; _i < 3; _i += 1)
            {
                G.mp_duel_offer[_i] = buffer_read(_bf, buffer_u8);
            }
            G.mp_duel_pick[0] = buffer_read(_bf, buffer_u8);
            G.mp_duel_pick[1] = buffer_read(_bf, buffer_u8);
            G.mp_duel_winner = buffer_read(_bf, buffer_u8);
        }
    }
    if (G.mp_state == 3 && G.M == 12)
    {
        G.battle_time = G.mp_sn_battle_time;
        G.battle_kills = G.mp_sn_kills;
        G.battle_money = G.mp_sn_money;
        if (is_array(G.pwrup))
        {
            for (_i = 0; _i < min(5, __c_array_length_1d(G.pwrup)); _i += 1)
            {
                G.pwrup[_i] = G.mp_sn_pwrup[_i];
            }
        }
        if (is_array(G.V))
        {
            if (__c_array_length_1d(G.V) > 3)
            {
                G.V[3] = G.mp_sn_v3;
            }
        }
        if (G.quest_id != 1)
        {
            if (is_array(G.quest_v))
            {
                if (__c_array_length_1d(G.quest_v) > 0)
                {
                    G.quest_v[0] = G.mp_sn_quest_v[0];
                }
            }
            else
            {
                G.quest_v = G.mp_sn_quest_v[0];
            }
        }
    }
    G.mp_snap_seq = G.mp_sn_seq;
    G.mp_sn_n += 1;
    G.mp_sn_new = 1;
    G.mp_stat_rx_sn += 1;
    return 1;
}
