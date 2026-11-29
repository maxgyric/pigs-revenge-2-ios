function mp_client_apply_snapshot() {
    var _mpc_off = G.mp_sn_host_t - G.mp_sn_rx_t;
    var _mpc_ht = G.mp_sn_host_t;
    var _mpc_i = 0;
    var _mpc_s = 0;
    var _mpc_e = -1;
    var _mpc_eid = 0;
    var _mpc_f = 0;
    var _mpc_w = -1;
    var _mpc_spr = 0;
    var _mpc_sc = 0;
    var _mpc_boss = 0;
    var _mpc_hp0 = 0;
    var _mpc_lag = 0;
    var _mpc_tt = 0;
    var _mpc_k = 0;
    var _mpc_best = 0;
    var _mpc_bd = 0;
    var _mpc_ex = 0;
    var _mpc_ey = 0;
    if (!G.mp_c_off_ok)
    {
        G.mp_c_off = _mpc_off;
        G.mp_c_off_ok = 1;
    }
    else if (_mpc_off > G.mp_c_off)
    {
        G.mp_c_off = lerp(G.mp_c_off, _mpc_off, 0.5);
    }
    else
    {
        G.mp_c_off = lerp(G.mp_c_off, _mpc_off, 0.03);
    }
    G.mp_c_tick += 1;
    G.mp_c_snaps += 1;
    for (_mpc_s = 0; _mpc_s < 2; _mpc_s += 1)
    {
        _mpc_e = G.mp_pl[_mpc_s];
        if (!instance_exists(_mpc_e) || !G.mp_sn_p_exists[_mpc_s])
        {
            continue;
        }
        with (_mpc_e)
        {
            mp_client_buf_push(_mpc_ht, G.mp_sn_p_x[_mpc_s], G.mp_sn_p_y[_mpc_s]);
            hp = G.mp_sn_p_hp[_mpc_s];
            mpc_look = G.mp_sn_p_look[_mpc_s];
            mpc_hsp = G.mp_sn_p_hsp[_mpc_s];
            mpc_vsp = G.mp_sn_p_vsp[_mpc_s];
            if (G.mp_sn_p_cw[_mpc_s] >= 0)
            {
                mpc_cw = G.mp_sn_p_cw[_mpc_s];
            }
            if ((current_time - mpc_hurt_t) > 300)
            {
                immune = G.mp_sn_p_immune[_mpc_s];
            }
            else
            {
                immune = max(immune, G.mp_sn_p_immune[_mpc_s]);
            }
            if (G.mp_sn_p_downed[_mpc_s] && !downed)
            {
                speed = 0;
            }
            downed = G.mp_sn_p_downed[_mpc_s] != 0;
            mp_downed = downed;
            revive = G.mp_sn_p_revive[_mpc_s];
            mp_revive_t = revive;
            if (id == G.mp_me)
            {
                selected_slot = G.selected_slot;
                ammo_in_slot[clamp(G.mp_sn_p_sel[_mpc_s], 0, 3)] = G.mp_sn_p_ammo[_mpc_s];
                if (G.mp_sn_p_sel[_mpc_s] == G.selected_slot)
                {
                    reloading_time = G.mp_sn_p_rt[_mpc_s];
                }
                else
                {
                    reloading_time = -1;
                }
            }
            else
            {
                selected_slot = clamp(G.mp_sn_p_sel[_mpc_s], 0, 3);
                ammo_in_slot[selected_slot] = G.mp_sn_p_ammo[_mpc_s];
                reloading_time = G.mp_sn_p_rt[_mpc_s];
            }
        }
    }
    _mpc_e = G.mp_me;
    if (G.mp_c_predict && instance_exists(_mpc_e) && !_mpc_e.downed && G.mp_sn_p_exists[1])
    {
        _mpc_lag = 60;
        if (G.mp_rtt > 0)
        {
            _mpc_lag = min(G.mp_rtt, 400) + 33;
        }
        _mpc_tt = current_time - _mpc_lag;
        _mpc_best = -1;
        _mpc_bd = 1000000;
        for (_mpc_k = 0; _mpc_k < 32; _mpc_k += 1)
        {
            if (abs(G.mp_c_ht[_mpc_k] - _mpc_tt) < _mpc_bd)
            {
                _mpc_bd = abs(G.mp_c_ht[_mpc_k] - _mpc_tt);
                _mpc_best = _mpc_k;
            }
        }
        if (_mpc_best >= 0 && _mpc_bd < 300)
        {
            _mpc_ex = G.mp_sn_p_x[1] - G.mp_c_hx[_mpc_best];
            _mpc_ey = G.mp_sn_p_y[1] - G.mp_c_hy[_mpc_best];
            if (point_distance(0, 0, _mpc_ex, _mpc_ey) > 96)
            {
                _mpc_ex = G.mp_sn_p_x[1] - _mpc_e.x;
                _mpc_ey = G.mp_sn_p_y[1] - _mpc_e.y;
            }
            else if (point_distance(0, 0, _mpc_ex, _mpc_ey) > 2)
            {
                _mpc_ex *= 0.3;
                _mpc_ey *= 0.3;
            }
            else
            {
                _mpc_ex = 0;
                _mpc_ey = 0;
            }
            _mpc_e.x += _mpc_ex;
            _mpc_e.y += _mpc_ey;
            for (_mpc_k = 0; _mpc_k < 32; _mpc_k += 1)
            {
                G.mp_c_hx[_mpc_k] += _mpc_ex;
                G.mp_c_hy[_mpc_k] += _mpc_ey;
            }
        }
    }
    for (_mpc_i = 0; _mpc_i < G.mp_sn_en; _mpc_i += 1)
    {
        _mpc_eid = G.mp_sn_e_eid[_mpc_i];
        if (ds_map_exists(G.mp_c_dead, _mpc_eid))
        {
            continue;
        }
        _mpc_e = -1;
        if (ds_map_exists(G.mp_c_emap, _mpc_eid))
        {
            _mpc_e = ds_map_find_value(G.mp_c_emap, _mpc_eid);
            if (!instance_exists(_mpc_e))
            {
                ds_map_delete(G.mp_c_emap, _mpc_eid);
                _mpc_e = -1;
            }
        }
        if (_mpc_e == -1)
        {
            _mpc_e = __c_instance_create(G.mp_sn_e_x[_mpc_i], G.mp_sn_e_y[_mpc_i], enemy);
            ds_map_add(G.mp_c_emap, _mpc_eid, _mpc_e);
            _mpc_e.mp_net_eid = _mpc_eid;
            _mpc_e.image_index = G.mp_sn_e_frame[_mpc_i];
            _mpc_e.alarm[0] = -1;
        }
        _mpc_f = G.mp_sn_e_flags[_mpc_i];
        _mpc_spr = G.mp_sn_e_spr0[_mpc_i];
        _mpc_sc = G.mp_sn_e_scale[_mpc_i];
        _mpc_boss = G.mp_sn_e_boss[_mpc_i] != 0;
        with (_mpc_e)
        {
            mpc_seen = G.mp_c_tick;
            mp_client_buf_push(_mpc_ht, G.mp_sn_e_x[_mpc_i], G.mp_sn_e_y[_mpc_i]);
            if (mpc_spr != _mpc_spr || mpc_scale != _mpc_sc || mpc_boss != _mpc_boss)
            {
                mpc_spr = _mpc_spr;
                mpc_scale = _mpc_sc;
                mpc_boss = _mpc_boss;
                sprite[0] = _mpc_spr;
                sprite[1] = G.mp_sn_e_spr1[_mpc_i];
                scale = _mpc_sc;
                imboss = _mpc_boss;
                image_speed = sprite_get_number(__S(_mpc_spr)) / 10;
                if (imboss)
                {
                    sw = (sprite_get_width(__S(_mpc_spr)) / 2) * (scale / 1.8) * 1.5;
                    sh = (sprite_get_height(__S(_mpc_spr)) / 2) * (scale / 1.8) * 1.5;
                    color = make_color_rgb(255, 50, 50);
                }
                else
                {
                    sw = (sprite_get_width(__S(_mpc_spr)) / 2) * scale;
                    sh = (sprite_get_height(__S(_mpc_spr)) / 2) * scale;
                    color = 16777215;
                }
            }
            goback = G.mp_sn_e_goback[_mpc_i];
            xscale = G.mp_sn_e_xscale[_mpc_i];
            flame = G.mp_sn_e_flame[_mpc_i];
            flame_start = G.mp_sn_e_flame_start[_mpc_i];
            hp_start = 255;
            hp = clamp(round(G.mp_sn_e_hp[_mpc_i] * 255), 0, 255);
            if (hp < mpc_hp && flame <= 0 && instance_number(part_texthit) < 10)
            {
                _mpc_hp0 = ceil(4 + (4 * (G.play_level / 100)));
                if (imboss)
                {
                    _mpc_hp0 *= 60;
                }
                var _mpc_txt = __c_instance_create((x - sw) + random(sw * 2), y - (sh * 3), part_texthit);
                _mpc_txt.sc = max(1, round(((mpc_hp - hp) / 255) * _mpc_hp0));
            }
            mpc_hp = hp;
            prev_hp = hp;
        }
    }
    with (enemy)
    {
        if (mpc_seen != G.mp_c_tick)
        {
            ds_map_delete(G.mp_c_emap, mp_net_eid);
            instance_destroy();
        }
    }
    for (_mpc_i = 0; _mpc_i < G.mp_sn_wn; _mpc_i += 1)
    {
        if (!G.mp_sn_w_picked[_mpc_i])
        {
            mp_client_powerup_make(G.mp_sn_w_pid[_mpc_i], G.mp_sn_w_x[_mpc_i], G.mp_sn_w_y[_mpc_i], G.mp_sn_w_type[_mpc_i]);
        }
    }
    with (o_powerup)
    {
        if (!ds_map_exists(G.mp_sn_w_map, mpc_pid))
        {
            instance_destroy();
        }
        else if (G.mp_sn_w_picked[ds_map_find_value(G.mp_sn_w_map, mpc_pid)])
        {
            instance_destroy();
        }
    }
}
