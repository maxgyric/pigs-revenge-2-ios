function mp_client_players_setup() {
    var _mpc_a = instance_find(player, 0);
    var _mpc_b = instance_find(player, 1);
    if (!instance_exists(_mpc_a))
    {
        _mpc_a = __c_instance_create(G.mp_start_x[0], G.mp_start_y[0], player);
    }
    if (!instance_exists(_mpc_b))
    {
        _mpc_b = __c_instance_create(G.mp_start_x[1], G.mp_start_y[1], player);
    }
    with (player)
    {
        if (id != _mpc_a && id != _mpc_b)
        {
            instance_destroy();
        }
    }
    G.mp_pl[0] = _mpc_a;
    G.mp_pl[1] = _mpc_b;
    for (var _mpc_s = 0; _mpc_s < 2; _mpc_s += 1)
    {
        with (G.mp_pl[_mpc_s])
        {
            x = G.mp_start_x[_mpc_s];
            y = G.mp_start_y[_mpc_s];
            xprevious = x;
            yprevious = y;
            speed = 0;
            depth = -y;
            mp_idx = _mpc_s;
            mp_is_puppet = 1;
            mp_downed = 0;
            downed = 0;
            mp_revive_t = 0;
            revive = 0;
            hp = 3;
            immune = 30;
            mp_head_id = clamp(G.mp_head[_mpc_s], 0, 2);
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
            mp_dress_spr = G.dress_avaible[clamp(G.mp_lo_dress[_mpc_s], 0, 9), 1];
            mp_hat_id = clamp(G.mp_lo_hat[_mpc_s], 0, 7);
            mp_hat_spr = G.hat_avaible[mp_hat_id, 1];
            mpc_bn = 1;
            mpc_bx[2] = x;
            mpc_by[2] = y;
            mpc_bt[2] = 0;
            mpc_look = 0;
            mpc_cw = max(0, G.current_weapon);
            mpc_spd = 0;
            mpc_shot_n = 0;
            reloading_time = -1;
            wait_next_shot = 0;
            last_shot_time = 999;
        }
    }
    G.mp_me = G.mp_pl[1];
    G.mp_local_slot = 1;
    view_object[0] = -4;
}
