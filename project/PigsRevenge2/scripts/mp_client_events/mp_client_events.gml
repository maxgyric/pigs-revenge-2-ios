function mp_client_events() {
    var _mpc_i = 0;
    var _mpc_t = 0;
    var _mpc_p = -1;
    var _mpc_w = 0;
    var _mpc_e = -1;
    var _mpc_x = 0;
    var _mpc_y = 0;
    var _mpc_sh = 15;
    var _mpc_sc = 0.7;
    var _mpc_r = 0;
    var _mpc_o = -1;
    var _mpc_s_cw = 0;
    var _mpc_s_ds = 0;
    var _mpc_k = 0;
    for (_mpc_i = 0; _mpc_i < G.mp_rx_n; _mpc_i += 1)
    {
        _mpc_t = G.mp_rx_type[_mpc_i];
        G.mp_c_events += 1;
        _mpc_p = -1;
        if (_mpc_t == 48 || _mpc_t == 51 || _mpc_t == 54 || _mpc_t == 55)
        {
            _mpc_p = G.mp_pl[clamp(G.mp_rx_pl[_mpc_i], 0, 1)];
            if (!instance_exists(_mpc_p))
            {
                continue;
            }
        }
        switch (_mpc_t)
        {
            case 48:
                _mpc_w = clamp(G.mp_rx_a[_mpc_i], 0, __c_array_height_2d(G.WPN) - 1);
                PS(G.WPN[_mpc_w, 13]);
                _mpc_p.shot_second = G.mp_rx_c[_mpc_i];
                _mpc_p.last_shot_time = 0;
                _mpc_p.wait_next_shot = G.WPN[_mpc_w, 6];
                _mpc_p.mpc_cw = _mpc_w;
                if (_mpc_p.mpc_shot_n == 0)
                {
                    _mpc_p.mpc_shot_n = 1;
                    _mpc_p.mpc_shot_w = _mpc_w;
                    _mpc_p.mpc_shot_dir = G.mp_rx_b[_mpc_i];
                }
                else
                {
                    _mpc_s_cw = G.current_weapon;
                    _mpc_s_ds = G.dir_shot;
                    G.current_weapon = _mpc_w;
                    G.dir_shot = G.mp_rx_b[_mpc_i];
                    __c_instance_create(_mpc_p.x + lengthdir_x(20, G.dir_shot), _mpc_p.y - 40, projectile);
                    G.current_weapon = _mpc_s_cw;
                    G.dir_shot = _mpc_s_ds;
                }
                break;
            case 49:
                _mpc_x = G.mp_rx_x[_mpc_i];
                _mpc_y = G.mp_rx_y[_mpc_i];
                _mpc_sh = 15;
                _mpc_sc = 0.7;
                if (G.mp_rx_d[_mpc_i] > 0)
                {
                    _mpc_sc = G.mp_rx_d[_mpc_i];
                    _mpc_sh = 50 * _mpc_sc;
                }
                if (ds_map_exists(G.mp_c_emap, G.mp_rx_b[_mpc_i]))
                {
                    _mpc_e = ds_map_find_value(G.mp_c_emap, G.mp_rx_b[_mpc_i]);
                    ds_map_delete(G.mp_c_emap, G.mp_rx_b[_mpc_i]);
                    if (instance_exists(_mpc_e))
                    {
                        _mpc_x = _mpc_e.x;
                        _mpc_y = _mpc_e.y;
                        _mpc_sh = _mpc_e.sh;
                        _mpc_sc = _mpc_e.scale;
                        with (_mpc_e)
                        {
                            instance_destroy();
                        }
                    }
                }
                ds_map_replace(G.mp_c_dead, G.mp_rx_b[_mpc_i], current_time);
                _mpc_o = __c_instance_create(_mpc_x, _mpc_y - _mpc_sh, part_blood0);
                _mpc_o.image_xscale = _mpc_sc * 2;
                _mpc_o.image_yscale = _mpc_o.image_xscale;
                __c_instance_create(_mpc_x, _mpc_y, part_coins);
                _mpc_r = G.mp_rx_a[_mpc_i];
                G.combo = 20;
                G.combo_x += 1;
                G.battle_kills += 1;
                G.battle_money += _mpc_r;
                G.money += _mpc_r;
                G.frags += 1;
                G.expa += _mpc_r;
                G.check_ach = 1;
                if (!audio_is_playing(__A(86)) && !audio_is_playing(__A(87)) && !audio_is_playing(__A(79)) && !audio_is_playing(__A(80)) && !audio_is_playing(__A(81)) && !audio_is_playing(__A(82)) && !audio_is_playing(__A(83)) && !audio_is_playing(__A(84)) && !audio_is_playing(__A(85)))
                {
                    PS(choose(86, 87, 79, 80, 81, 82, 83, 84, 85));
                }
                break;
            case 51:
                _mpc_p.hp = G.mp_rx_a[_mpc_i];
                _mpc_p.immune = 90;
                _mpc_p.mpc_hurt_t = current_time;
                PS(78);
                break;
            case 52:
                mp_client_powerup_make(G.mp_rx_a[_mpc_i], G.mp_rx_x[_mpc_i], G.mp_rx_y[_mpc_i], G.mp_rx_b[_mpc_i]);
                break;
            case 53:
                _mpc_k = G.mp_rx_a[_mpc_i];
                with (o_powerup)
                {
                    if (mpc_pid == _mpc_k)
                    {
                        PS(98);
                        var _mpc_hint = __c_instance_create(x, y - 70, part_texthit);
                        _mpc_hint.powerup_hint = type;
                        _mpc_hint.visible = false;
                        _mpc_hint.alarm[0] = 1;
                        instance_destroy();
                    }
                }
                break;
            case 54:
                _mpc_p.downed = 1;
                _mpc_p.mp_downed = 1;
                _mpc_p.hp = 0;
                _mpc_p.speed = 0;
                _mpc_p.mp_revive_t = 0;
                _mpc_p.revive = 0;
                break;
            case 55:
                _mpc_p.downed = 0;
                _mpc_p.mp_downed = 0;
                _mpc_p.hp = 1;
                _mpc_p.immune = 90;
                _mpc_p.mpc_hurt_t = current_time;
                _mpc_p.mp_revive_t = 0;
                _mpc_p.revive = 0;
                _mpc_p.speed = 0;
                PS(98);
                break;
            case 56:
                G.is_win = 1;
                G.got_medal = G.mp_rx_a[_mpc_i];
                break;
            case 57:
                if (!instance_exists(part_deadplayer) && instance_exists(G.mp_me))
                {
                    __c_instance_create(G.mp_me.x, G.mp_me.y, part_deadplayer);
                }
                break;
        }
    }
}
