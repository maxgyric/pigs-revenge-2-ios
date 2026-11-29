var _mt = ds_map_find_value(async_load, "type");
var _mid = ds_map_find_value(async_load, "id");
var _ms = -1;
var _mb = -1;
var _mk = 0;
var _n = 0;
var _i = 0;
var _j = 0;
var _size = 0;
var _v = 0;
var _name = "";
var _ip = "";
var _p = 0;
var _entry = -1;
var _now = get_timer() / 1000;
if (_mt == 1)
{
    _ms = ds_map_find_value(async_load, "socket");
    if (mp_role == 1 && mp_state == 1 && mp_sock < 0)
    {
        mp_sock = _ms;
        mp_peer_ip = ds_map_find_value(async_load, "ip");
        mp_last_rx = current_time;
        mp_ready = 0;
        mp_head[1] = 255;
        mp_tx_n = 0;
        buffer_seek(mp_tx_buf, buffer_seek_start, 0);
        buffer_write(mp_tx_buf, buffer_u8, 63);
        buffer_write(mp_tx_buf, buffer_u8, 0);
        mp_status = "Гравець підключився";
    }
    else if (mp_role == 1)
    {
        buffer_seek(mp_buf, buffer_seek_start, 0);
        buffer_write(mp_buf, buffer_u8, 5);
        buffer_write(mp_buf, buffer_u8, 2);
        network_send_packet(_ms, mp_buf, buffer_tell(mp_buf));
        network_destroy(_ms);
    }
}
else if (_mt == 2)
{
    _ms = ds_map_find_value(async_load, "socket");
    if (_ms == mp_sock && mp_sock >= 0)
    {
        mp_net_peer_lost(5);
    }
}
else if (_mt == 3)
{
    _mb = ds_map_find_value(async_load, "buffer");
    _size = buffer_get_size(_mb);
    if (_mid == mp_udp && _size >= 6)
    {
        buffer_seek(_mb, buffer_seek_start, 0);
        _name = buffer_read(_mb, buffer_string);
        _ip = ds_map_find_value(async_load, "ip");
        if (string_copy(_name, 1, 5) == "GURT|")
        {
            _name = string_delete(_name, 1, 5);
            _p = string_pos("|", _name);
            if (_p > 0)
            {
                _entry = -1;
                for (_i = 0; _i < mp_found_n; _i += 1)
                {
                    if (mp_found_ip[_i] == _ip)
                    {
                        _entry = _i;
                    }
                }
                if (_entry < 0 && mp_found_n < 8)
                {
                    _entry = mp_found_n;
                    mp_found_n += 1;
                }
                if (_entry >= 0)
                {
                    mp_found_name[_entry] = string_copy(_name, 1, _p - 1);
                    _name = string_delete(_name, 1, _p);
                    _p = string_pos("|", _name);
                    if (_p > 0)
                    {
                        mp_found_port[_entry] = real(string_copy(_name, 1, _p - 1));
                    }
                    mp_found_ip[_entry] = _ip;
                    mp_found_t[_entry] = current_time;
                }
            }
        }
    }
    else if (mp_sock >= 0 && (_mid == mp_sock || ds_map_find_value(async_load, "socket") == mp_sock))
    {
        mp_last_rx = current_time;
        buffer_seek(_mb, buffer_seek_start, 0);
        if (_size > 0)
        {
            _mk = buffer_read(_mb, buffer_u8);
            switch (_mk)
            {
                case 1:
                    if (mp_role == 1 && _size >= 3)
                    {
                        _v = buffer_read(_mb, buffer_u8);
                        mp_peer_name = buffer_read(_mb, buffer_string);
                        buffer_seek(mp_buf, buffer_seek_start, 0);
                        buffer_write(mp_buf, buffer_u8, 4);
                        buffer_write(mp_buf, buffer_u8, mp_ver);
                        network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
                        if (_v != mp_ver)
                        {
                            mp_net_peer_lost(1);
                        }
                        else
                        {
                            mp_net_send_lobby();
                        }
                    }
                    break;
                case 2:
                    if (_size >= 9)
                    {
                        _v = buffer_read(_mb, buffer_f64);
                        buffer_seek(mp_buf, buffer_seek_start, 0);
                        buffer_write(mp_buf, buffer_u8, 3);
                        buffer_write(mp_buf, buffer_f64, _v);
                        network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
                    }
                    break;
                case 3:
                    if (_size >= 9)
                    {
                        _v = buffer_read(_mb, buffer_f64);
                        if (_v > 0 && _now >= _v)
                        {
                            mp_ping = _now - _v;
                            mp_rtt = mp_ping;
                        }
                    }
                    break;
                case 4:
                    if (mp_role == 2 && _size >= 2)
                    {
                        _v = buffer_read(_mb, buffer_u8);
                        if (_v != mp_ver)
                        {
                            mp_net_peer_lost(1);
                        }
                        else
                        {
                            mp_state = 2;
                            mp_status = "Підключено до хоста";
                            mp_net_send_loadout();
                        }
                    }
                    break;
                case 5:
                    _v = 0;
                    if (_size >= 2)
                    {
                        _v = buffer_read(_mb, buffer_u8);
                    }
                    mp_net_peer_lost(_v);
                    break;
                case 16:
                    if (mp_role == 2 && _size >= 7)
                    {
                        _v = buffer_read(_mb, buffer_u8);
                        mp_head[0] = buffer_read(_mb, buffer_u8);
                        mp_head[1] = buffer_read(_mb, buffer_u8);
                        mp_ready = buffer_read(_mb, buffer_u8);
                        mp_level = buffer_read(_mb, buffer_u16);
                        if (_size > 7)
                        {
                            mp_peer_name = buffer_read(_mb, buffer_string);
                        }
                        if (buffer_tell(_mb) < _size)
                        {
                            mp_mode = buffer_read(_mb, buffer_u8);
                        }
                    }
                    break;
                case 17:
                    if (mp_role == 1 && _size >= 2)
                    {
                        _v = buffer_read(_mb, buffer_u8);
                        if (_v == 255)
                        {
                            mp_head[1] = 255;
                        }
                        else
                        {
                            mp_head[1] = clamp(_v, 0, 2);
                        }
                        mp_lo_head[1] = mp_head[1];
                        mp_net_send_lobby();
                    }
                    break;
                case 18:
                    if (mp_role == 1 && _size >= 2)
                    {
                        mp_ready = buffer_read(_mb, buffer_u8) != 0;
                        mp_net_send_lobby();
                    }
                    break;
                case 19:
                    if (mp_role == 1 && _size >= 25)
                    {
                        mp_lo_head[1] = buffer_read(_mb, buffer_u8);
                        mp_lo_dress[1] = buffer_read(_mb, buffer_u8);
                        mp_lo_hat[1] = buffer_read(_mb, buffer_u8);
                        mp_lo_sel[1] = buffer_read(_mb, buffer_u8);
                        for (_i = 0; _i < 4; _i += 1)
                        {
                            _v = buffer_read(_mb, buffer_u8);
                            if (_v == 255)
                            {
                                mp_lo_w[1, _i] = -1;
                            }
                            else
                            {
                                mp_lo_w[1, _i] = _v;
                            }
                            for (_j = 0; _j < 4; _j += 1)
                            {
                                mp_lo_uw[1, (_i * 4) + _j] = buffer_read(_mb, buffer_u8);
                            }
                        }
                        if (mp_lo_head[1] <= 2 && mp_head[1] == 255)
                        {
                            mp_head[1] = mp_lo_head[1];
                            mp_net_send_lobby();
                        }
                    }
                    break;
                case 20:
                    if (mp_role == 2 && _size >= 28)
                    {
                        mp_level = buffer_read(_mb, buffer_u16);
                        play_level = mp_level;
                        map_type = buffer_read(_mb, buffer_u8);
                        quest_id = buffer_read(_mb, buffer_u8);
                        quest_v[0] = buffer_read(_mb, buffer_s16);
                        weath_t = buffer_read(_mb, buffer_u8);
                        weath_time = buffer_read(_mb, buffer_u8);
                        for (_i = 0; _i < 8; _i += 1)
                        {
                            mp_enemy_spr[_i] = buffer_read(_mb, buffer_u8);
                        }
                        for (_i = 0; _i < 2; _i += 1)
                        {
                            mp_start_x[_i] = buffer_read(_mb, buffer_s16);
                            mp_start_y[_i] = buffer_read(_mb, buffer_s16);
                            mp_head[_i] = buffer_read(_mb, buffer_u8);
                            mp_lo_dress[_i] = buffer_read(_mb, buffer_u8);
                            mp_lo_hat[_i] = buffer_read(_mb, buffer_u8);
                            mp_lo_head[_i] = mp_head[_i];
                        }
                        _n = 0;
                        if ((buffer_tell(_mb) + 2) <= _size)
                        {
                            _n = buffer_read(_mb, buffer_u16);
                        }
                        for (_i = 0; _i < _n && (buffer_tell(_mb) + 7) <= _size; _i += 1)
                        {
                            mp_prop_x[_i] = buffer_read(_mb, buffer_s16);
                            mp_prop_y[_i] = buffer_read(_mb, buffer_s16);
                            mp_prop_spr[_i] = buffer_read(_mb, buffer_u16);
                            mp_prop_frame[_i] = buffer_read(_mb, buffer_u8);
                            mp_prop_depth[_i] = buffer_read(_mb, buffer_u8);
                        }
                        mp_prop_n = _i;
                        mp_sn_n = 0;
                        mp_sn_en = 0;
                        mp_sn_wn = 0;
                        mp_sn_new = 0;
                        ds_map_clear(mp_sn_e_map);
                        ds_map_clear(mp_sn_e_lmap);
                        ds_map_clear(mp_sn_w_map);
                        for (_i = 0; _i < 2; _i += 1)
                        {
                            mp_sn_p_exists[_i] = 0;
                            mp_target_x[_i] = mp_start_x[_i];
                            mp_target_y[_i] = mp_start_y[_i];
                        }
                        mp_level_go = 0;
                        mp_ls_pending = 1;
                        mp_ls_wait_ready = 1;
                        mp_tx_last_sel = -1;
                        mp_net_rx_push(20, -1, 0, 0, mp_level, 0, 0, 0);
                        if (!mp_client_module)
                        {
                            GameInit();
                            with (prop)
                            {
                                instance_destroy();
                            }
                            for (_i = 0; _i < mp_prop_n; _i += 1)
                            {
                                _entry = __c_instance_create(mp_prop_x[_i], mp_prop_y[_i], prop);
                                _entry.sprite_index = __S(mp_prop_spr[_i]);
                                _entry.image_index = mp_prop_frame[_i];
                                if (mp_prop_depth[_i])
                                {
                                    _entry.depth = -100;
                                }
                            }
                            for (_i = 0; _i < 2; _i += 1)
                            {
                                _entry = mp_pl[_i];
                                if (_entry < 0 || !instance_exists(_entry))
                                {
                                    _entry = instance_find(player, _i);
                                }
                                if (instance_exists(_entry))
                                {
                                    _entry.x = mp_start_x[_i];
                                    _entry.y = mp_start_y[_i];
                                }
                            }
                            mp_on = 1;
                            mp_state = 3;
                            mp_status = "Рівень почався";
                        }
                    }
                    break;
                case 21:
                    if (mp_role == 1 && mp_peer_level_ready == 0)
                    {
                        mp_peer_level_ready = 1;
                        mp_level_go = 1;
                        mp_net_rx_push(21, 1, 0, 0, 0, 0, 0, 0);
                    }
                    break;
                case 32:
                    if (mp_role == 1 && _size >= 10)
                    {
                        _v = buffer_read(_mb, buffer_u16);
                        _v = buffer_read(_mb, buffer_u8);
                        mp_in_rw[1] = (_v & 1) != 0;
                        mp_in_rs[1] = (_v & 2) != 0;
                        if (_v & 4)
                        {
                            mp_in_reload[1] = 1;
                        }
                        if (_v & 8)
                        {
                            mp_in_slotchg[1] = 1;
                        }
                        mp_in_dw[1] = (buffer_read(_mb, buffer_u16) * 360) / 65536;
                        mp_in_wm[1] = buffer_read(_mb, buffer_u8) / 255;
                        mp_in_ds[1] = (buffer_read(_mb, buffer_u16) * 360) / 65536;
                        mp_in_sel[1] = clamp(buffer_read(_mb, buffer_u8), 0, 3);
                        mp_in_t[1] = current_time;
                        mp_last_input = current_time;
                    }
                    break;
                case 34:
                    if (mp_role == 1 && _size >= 2 && mp_duel_on && mp_duel_phase == 1)
                    {
                        _v = buffer_read(_mb, buffer_u8);
                        if (_v <= 2)
                        {
                            mp_duel_pick[1] = _v;
                        }
                    }
                    break;
                case 33:
                    if (mp_role == 2)
                    {
                        mp_net_snapshot_read(_mb, _size);
                    }
                    break;
                case 63:
                    if (mp_role == 2 && _size >= 2)
                    {
                        _n = buffer_read(_mb, buffer_u8);
                        for (_i = 0; _i < _n && buffer_tell(_mb) < _size; _i += 1)
                        {
                            _v = buffer_read(_mb, buffer_u8);
                            if (!mp_net_decode_event(_mb, _v, _size))
                            {
                                break;
                            }
                        }
                    }
                    break;
                default:
                    if (mp_role == 2 && _mk >= 48 && _mk <= 58)
                    {
                        mp_net_decode_event(_mb, _mk, _size);
                    }
                    break;
            }
        }
    }
}
var _mpui_async68 = 0;
if (mp_role == 2 && mp_on && mp_state == 3 && (M == mp_ui_lobby || M == mp_ui_menu))
{
    mp_ui_enter_battle();
}
