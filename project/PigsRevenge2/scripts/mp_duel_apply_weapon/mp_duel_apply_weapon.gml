function mp_duel_apply_weapon() {
    var _p = argument0;
    var _w = argument1;
    if (!instance_exists(_p))
    {
        return 0;
    }
    with (_p)
    {
        mp_pl_slot[0] = _w;
        mp_pl_slot[1] = -1;
        mp_pl_slot[2] = -1;
        mp_pl_slot[3] = -1;
        mp_pl_sel = 0;
        mp_pl_cw = _w;
        selected_slot = 0;
        for (var _mw = 0; _mw < __c_array_height_2d(G.WPN); _mw++)
        {
            for (var _mu = 0; _mu < 4; _mu++)
            {
                mp_pl_uw[_mw, _mu] = 0;
            }
        }
        ammo_in_slot[0] = G.WPN[_w, 5];
        ammo_in_slot[1] = 0;
        ammo_in_slot[2] = 0;
        ammo_in_slot[3] = 0;
        reloading_time = -1;
        show_ammo = -1;
        wait_next_shot = 0;
    }
    return 1;
}
