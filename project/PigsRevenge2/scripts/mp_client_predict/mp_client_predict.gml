function mp_client_predict() {
    var _mpc_pw = 0;
    if (G.pwrup[0] > 0)
    {
        _mpc_pw = 3;
    }
    var _mpc_frz = G.mp_duel_on && G.mp_duel_phase != 3;
    if (_mpc_frz)
    {
        speed = 0;
    }
    if (G.ready_walk && !_mpc_frz)
    {
        motion_add(G.dir_walk, 3);
        direction = G.dir_walk;
    }
    speed = clamp(speed, -5.5 - _mpc_pw, 5.5 + _mpc_pw);
    if (G.ctl_new && G.ready_walk && G.control_type_walk == 0 && os_type != os_windows)
    {
        speed = min(speed, (5.5 + _mpc_pw) * G.walk_mag);
    }
    if (!place_free(x + hspeed, y))
    {
        hspeed = 0;
    }
    if (!place_free(x, y + vspeed))
    {
        vspeed = 0;
    }
    x = clamp(x, 16, room_width - 16);
    y = clamp(y, 96, room_height - 16);
    if (G.mp_duel_on)
    {
        x = clamp(x, ((room_width - G.mp_duel_aw) / 2) + 16, ((room_width + G.mp_duel_aw) / 2) - 16);
        y = clamp(y, max(96, ((room_height - G.mp_duel_ah) / 2) + 16), ((room_height + G.mp_duel_ah) / 2) - 16);
    }
}
