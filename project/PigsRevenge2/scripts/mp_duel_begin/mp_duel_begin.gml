function mp_duel_begin() {
    var _i = 0;
    var _w = 0;
    var _id = 0;
    var _sx0 = 0;
    var _sx1 = 0;
    mp_duel_cfg();
    mp_duel_save();
    room_speed = 30;
    G.mp_duel_on = 1;
    G.mp_duel_phase = 0;
    G.mp_duel_t = 0;
    G.mp_duel_round = 0;
    G.mp_duel_round_t = 0;
    G.mp_duel_winner = 255;
    G.mp_duel_aw = G.mp_dc_aw0;
    G.mp_duel_ah = G.mp_dc_ah0;
    G.mp_duel_cl_exit = -1;
    G.mp_duel_cl_round = -1;
    G.mp_duel_mypick = 255;
    for (_i = 0; _i < 2; _i += 1)
    {
        G.mp_duel_score[_i] = 0;
        G.mp_duel_hp[_i] = G.mp_dc_hp;
        G.mp_duel_hp_prev[_i] = G.mp_dc_hp;
        G.mp_duel_pick[_i] = 255;
        G.mp_duel_wpn[_i] = 0;
        G.mp_duel_flash[_i] = 0;
    }
    for (_i = 0; _i < 3; _i += 1)
    {
        G.mp_duel_offer[_i] = 0;
    }
    if (G.mp_role != 1)
    {
        return 1;
    }
    with (enemy)
    {
        instance_destroy();
    }
    G.quest_id = 0;
    G.quest_f = 0;
    G.is_win = 0;
    _sx0 = (room_width / 2) - (G.mp_dc_aw0 * 0.36);
    _sx1 = (room_width / 2) + (G.mp_dc_aw0 * 0.36);
    with (prop)
    {
        if (point_distance(x, y, _sx0, room_height / 2) < 90 || point_distance(x, y, _sx1, room_height / 2) < 90)
        {
            instance_destroy();
        }
    }
    G.mp_duel_pool_n = 0;
    for (_w = 0; _w < __c_array_height_2d(G.WPN); _w += 1)
    {
        _id = G.WPN[_w, 0];
        if (_id != 11 && _id != 18 && _id != 20 && _id != 27 && _id != 28 && _id != 29 && _id != 31)
        {
            G.mp_duel_pool[G.mp_duel_pool_n] = _w;
            G.mp_duel_pool_n += 1;
        }
    }
    mp_duel_place();
    mp_duel_new_round();
    show_debug_message("GURT duel: begin, pool " + string(G.mp_duel_pool_n));
    return 1;
}
