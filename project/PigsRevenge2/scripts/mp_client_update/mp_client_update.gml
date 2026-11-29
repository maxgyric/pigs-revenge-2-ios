function mp_client_update() {
    var _mpc_rt = 0;
    var _mpc_ox = 0;
    var _mpc_oy = 0;
    var _mpc_s = 0;
    var _mpc_key = 0;
    var _mpc_next = 0;
    _mpc_rt = (current_time + G.mp_c_off) - G.mp_c_delay;
    with (enemy)
    {
        _mpc_ox = x;
        _mpc_oy = y;
        mp_client_buf_eval(_mpc_rt);
        if (point_distance(_mpc_ox, _mpc_oy, x, y) > 0.3)
        {
            graphics_walk += 1;
        }
        F += 1;
        depth = -y;
        if (G.pwrup[3] > 0)
        {
            image_speed = 0;
        }
        else if (mpc_spr >= 0)
        {
            image_speed = sprite_get_number(__S(mpc_spr)) / 10;
        }
    }
    for (_mpc_s = 0; _mpc_s < 2; _mpc_s += 1)
    {
        if (!instance_exists(G.mp_pl[_mpc_s]))
        {
            continue;
        }
        with (G.mp_pl[_mpc_s])
        {
            last_shot_time += 1;
            if (wait_next_shot > 0)
            {
                wait_next_shot -= 1;
            }
            if (id == G.mp_me && G.mp_c_predict && !downed)
            {
                mp_client_predict();
                mpc_spd = speed;
                mpc_vdir = direction;
            }
            else
            {
                _mpc_ox = x;
                _mpc_oy = y;
                speed = 0;
                mp_client_buf_eval(_mpc_rt);
                mpc_spd = point_distance(0, 0, mpc_hsp, mpc_vsp);
                if (mpc_spd > 0.1)
                {
                    mpc_vdir = point_direction(0, 0, mpc_hsp, mpc_vsp);
                }
                if (downed)
                {
                    mpc_spd = 0;
                }
            }
            depth = -y;
            if (!downed)
            {
                footstep += (mpc_spd / 8);
                if (footstep > 3)
                {
                    footstep = 0;
                    PS_alt(choose(50, 51, 52, 53));
                    __c_instance_create(x, y, o_part_footstep);
                }
            }
        }
    }
    if (instance_exists(G.mp_me))
    {
        G.mp_c_hk = (G.mp_c_hk + 1) % 32;
        G.mp_c_hx[G.mp_c_hk] = G.mp_me.x;
        G.mp_c_hy[G.mp_c_hk] = G.mp_me.y;
        G.mp_c_ht[G.mp_c_hk] = current_time;
    }
    _mpc_key = ds_map_find_first(G.mp_c_dead);
    while (!is_undefined(_mpc_key))
    {
        _mpc_next = ds_map_find_next(G.mp_c_dead, _mpc_key);
        if ((current_time - ds_map_find_value(G.mp_c_dead, _mpc_key)) > 2000)
        {
            ds_map_delete(G.mp_c_dead, _mpc_key);
        }
        _mpc_key = _mpc_next;
    }
}
