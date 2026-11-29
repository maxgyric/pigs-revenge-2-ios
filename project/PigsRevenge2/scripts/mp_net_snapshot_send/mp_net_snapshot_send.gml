function mp_net_snapshot_send() {
    var _bf = G.mp_buf;
    var _p = -1;
    var _f = 0;
    var _v = 0;
    var _look = 0;
    var _cw = -1;
    var _i = 0;
    mp_net_flush();
    G.mp_snapshot_seq = (G.mp_snapshot_seq + 1) % 65536;
    buffer_seek(_bf, buffer_seek_start, 0);
    buffer_write(_bf, buffer_u8, 33);
    buffer_write(_bf, buffer_u16, G.mp_snapshot_seq);
    buffer_write(_bf, buffer_f64, current_time);
    buffer_write(_bf, buffer_f32, G.battle_time);
    buffer_write(_bf, buffer_u16, clamp(G.battle_kills, 0, 65535));
    buffer_write(_bf, buffer_u32, max(0, G.battle_money));
    buffer_write(_bf, buffer_u8, clamp(G.quest_id, 0, 255));
    buffer_write(_bf, buffer_s16, clamp(G.quest_f, -32768, 32767));
    for (_i = 0; _i < 7; _i += 1)
    {
        _v = 0;
        if (is_array(G.quest_v))
        {
            if (_i < __c_array_length_1d(G.quest_v))
            {
                _v = G.quest_v[_i];
            }
        }
        else if (_i == 0)
        {
            _v = G.quest_v;
        }
        buffer_write(_bf, buffer_s32, round(_v));
    }
    for (_i = 0; _i < 5; _i += 1)
    {
        _v = 0;
        if (is_array(G.pwrup))
        {
            if (_i < __c_array_length_1d(G.pwrup))
            {
                _v = G.pwrup[_i];
            }
        }
        buffer_write(_bf, buffer_u16, clamp(ceil(_v), 0, 65535));
    }
    _f = 0;
    if (G.is_win)
    {
        _f += 1;
    }
    if (instance_exists(part_deadplayer))
    {
        _f += 2;
    }
    if (G.mp_level_go)
    {
        _f += 4;
    }
    buffer_write(_bf, buffer_u8, _f);
    buffer_write(_bf, buffer_u8, clamp(G.got_medal, 0, 255));
    _v = 0;
    if (is_array(G.V))
    {
        if (__c_array_length_1d(G.V) > 3)
        {
            _v = G.V[3];
        }
    }
    buffer_write(_bf, buffer_u16, clamp(round(_v), 0, 65535));
    for (_i = 0; _i < 2; _i += 1)
    {
        _p = G.mp_pl[_i];
        if (_p < 0 || !instance_exists(_p))
        {
            repeat (26)
            {
                buffer_write(_bf, buffer_u8, 0);
            }
        }
        else
        {
            if (_i == 0)
            {
                _cw = G.current_weapon;
            }
            else
            {
                _cw = _p.mp_pl_cw;
            }
            _look = _p.mp_pl_ds;
            if (_p.mp_pl_rw && !_p.mp_pl_rs)
            {
                _look = _p.direction;
            }
            _f = 64;
            if (_p.xscale < 0)
            {
                _f += 1;
            }
            if (_look > 10 && _look < 170)
            {
                _f += 2;
            }
            if (_p.immune > 0)
            {
                _f += 4;
            }
            if (_p.mp_downed)
            {
                _f += 8;
            }
            if (_p.mp_pl_rw)
            {
                _f += 16;
            }
            if (_p.shot_second)
            {
                _f += 32;
            }
            if (_p.reloading_time >= 0)
            {
                _f += 128;
            }
            buffer_write(_bf, buffer_u8, _f);
            buffer_write(_bf, buffer_s16, clamp(round(_p.x), -32768, 32767));
            buffer_write(_bf, buffer_s16, clamp(round(_p.y), -32768, 32767));
            buffer_write(_bf, buffer_s16, clamp(round(_p.hspeed * 100), -32768, 32767));
            buffer_write(_bf, buffer_s16, clamp(round(_p.vspeed * 100), -32768, 32767));
            buffer_write(_bf, buffer_u16, ((round((_look * 65536) / 360) % 65536) + 65536) % 65536);
            buffer_write(_bf, buffer_u16, ((round((_p.mp_pl_dw * 65536) / 360) % 65536) + 65536) % 65536);
            buffer_write(_bf, buffer_u8, clamp(round(_p.mp_pl_wm * 255), 0, 255));
            buffer_write(_bf, buffer_u8, (_p.mp_pl_rw != 0) + (2 * (_p.mp_pl_rs != 0)));
            buffer_write(_bf, buffer_u16, ((round((_p.mp_pl_ds * 65536) / 360) % 65536) + 65536) % 65536);
            buffer_write(_bf, buffer_u8, clamp(round(_p.hp), 0, 255));
            buffer_write(_bf, buffer_u8, clamp(round(_p.immune), 0, 255));
            buffer_write(_bf, buffer_u8, clamp(round(_p.mp_revive_t), 0, 255));
            if (_cw < 0)
            {
                buffer_write(_bf, buffer_u8, 255);
            }
            else
            {
                buffer_write(_bf, buffer_u8, clamp(_cw, 0, 254));
            }
            buffer_write(_bf, buffer_u8, clamp(_p.selected_slot, 0, 3));
            _v = 0;
            if (is_array(_p.ammo_in_slot))
            {
                if (clamp(_p.selected_slot, 0, 3) < __c_array_length_1d(_p.ammo_in_slot))
                {
                    _v = _p.ammo_in_slot[clamp(_p.selected_slot, 0, 3)];
                }
            }
            buffer_write(_bf, buffer_u16, clamp(round(_v), 0, 65535));
            buffer_write(_bf, buffer_s16, clamp(round(_p.reloading_time), -1, 32767));
        }
    }
    buffer_write(_bf, buffer_u16, instance_number(enemy));
    with (enemy)
    {
        _f = 0;
        if (goback)
        {
            _f += 1;
        }
        if (xscale < 0)
        {
            _f += 2;
        }
        if (imboss)
        {
            _f += 4;
        }
        if (flame > 0)
        {
            _f += 8;
        }
        buffer_write(_bf, buffer_u16, clamp(mp_net_eid, 0, 65535));
        _v = 0;
        _look = 0;
        if (is_array(sprite))
        {
            if (__c_array_length_1d(sprite) > 1)
            {
                _v = sprite[0];
                _look = sprite[1];
            }
        }
        buffer_write(_bf, buffer_u16, clamp(_v, 0, 65535));
        buffer_write(_bf, buffer_u16, clamp(_look, 0, 65535));
        buffer_write(_bf, buffer_s16, clamp(round(x), -32768, 32767));
        buffer_write(_bf, buffer_s16, clamp(round(y), -32768, 32767));
        buffer_write(_bf, buffer_u8, _f);
        buffer_write(_bf, buffer_u8, floor(image_index) % 256);
        buffer_write(_bf, buffer_u8, clamp(round(scale * 50), 0, 255));
        buffer_write(_bf, buffer_u8, clamp(round((hp * 255) / max(1, hp_start)), 0, 255));
        buffer_write(_bf, buffer_u8, clamp(round(flame), 0, 255));
        buffer_write(_bf, buffer_u8, clamp(round(flame_start * 100), 0, 255));
    }
    buffer_write(_bf, buffer_u8, min(255, instance_number(o_powerup)));
    _i = 0;
    with (o_powerup)
    {
        if (_i < 255)
        {
            buffer_write(_bf, buffer_u32, id);
            buffer_write(_bf, buffer_s16, clamp(round(x), -32768, 32767));
            buffer_write(_bf, buffer_s16, clamp(round(y), -32768, 32767));
            buffer_write(_bf, buffer_u8, clamp(type, 0, 255));
            buffer_write(_bf, buffer_u8, picked != 0);
        }
        _i += 1;
    }
    if (G.mp_duel_on)
    {
        buffer_write(_bf, buffer_u8, 209);
        buffer_write(_bf, buffer_u8, G.mp_duel_phase);
        buffer_write(_bf, buffer_u8, clamp(G.mp_duel_round, 0, 255));
        buffer_write(_bf, buffer_u8, clamp(G.mp_duel_score[0], 0, 255));
        buffer_write(_bf, buffer_u8, clamp(G.mp_duel_score[1], 0, 255));
        buffer_write(_bf, buffer_u8, clamp(ceil(G.mp_duel_hp[0]), 0, 255));
        buffer_write(_bf, buffer_u8, clamp(ceil(G.mp_duel_hp[1]), 0, 255));
        buffer_write(_bf, buffer_u16, clamp(G.mp_duel_t, 0, 65535));
        buffer_write(_bf, buffer_u16, clamp(round(G.mp_duel_aw), 0, 65535));
        buffer_write(_bf, buffer_u16, clamp(round(G.mp_duel_ah), 0, 65535));
        for (_i = 0; _i < 3; _i += 1)
        {
            buffer_write(_bf, buffer_u8, clamp(G.mp_duel_offer[_i], 0, 255));
        }
        buffer_write(_bf, buffer_u8, clamp(G.mp_duel_pick[0], 0, 255));
        buffer_write(_bf, buffer_u8, clamp(G.mp_duel_pick[1], 0, 255));
        buffer_write(_bf, buffer_u8, clamp(G.mp_duel_winner, 0, 255));
    }
    network_send_packet(G.mp_sock, _bf, buffer_tell(_bf));
    G.mp_stat_tx_sn += 1;
    return 1;
}
