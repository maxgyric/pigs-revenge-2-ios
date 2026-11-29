function mp_client_level_start() {
    var _mpc_qid = G.quest_id;
    var _mpc_qv = G.quest_v[0];
    var _mpc_wt = G.weath_t;
    var _mpc_wtime = G.weath_time;
    var _mpc_i = 0;
    var _mpc_p = -1;
    with (G)
    {
        if (game_active)
        {
            GameDestroy();
        }
        mp_on = 0;
        GameInit();
        quest_id = _mpc_qid;
        quest_v = 0;
        for (_mpc_i = 0; _mpc_i < 7; _mpc_i += 1)
        {
            quest_v[_mpc_i] = 0;
        }
        quest_v[0] = _mpc_qv;
        quest_f = -1;
        weath_t = _mpc_wt;
        weath_time = _mpc_wtime;
        is_win = 0;
        got_medal = 0;
        battle_kills = 0;
        battle_money = 0;
        battle_time = 0;
        battle_damage_get = 0;
        for (_mpc_i = 0; _mpc_i < 5; _mpc_i += 1)
        {
            pwrup[_mpc_i] = 0;
        }
    }
    with (enemy)
    {
        instance_destroy();
    }
    with (o_powerup)
    {
        instance_destroy();
    }
    with (projectile)
    {
        instance_destroy();
    }
    with (prop)
    {
        instance_destroy();
    }
    for (_mpc_i = 0; _mpc_i < G.mp_prop_n; _mpc_i += 1)
    {
        _mpc_p = __c_instance_create(G.mp_prop_x[_mpc_i], G.mp_prop_y[_mpc_i], prop);
        with (_mpc_p)
        {
            sprite_index = __S(G.mp_prop_spr[_mpc_i]);
            image_index = G.mp_prop_frame[_mpc_i];
            image_speed = 0;
            depth = -y;
            solid = mp_client_prop_solid(__SR(sprite_index));
        }
    }
    mp_client_players_setup();
    ds_map_clear(G.mp_c_emap);
    ds_map_clear(G.mp_c_dead);
    G.mp_c_off_ok = 0;
    G.mp_c_tick = 0;
    for (_mpc_i = 0; _mpc_i < 32; _mpc_i += 1)
    {
        G.mp_c_ht[_mpc_i] = -100000;
    }
    G.mp_sn_new = 0;
    G.mp_on = 1;
    G.mp_state = 3;
    G.mp_status = "Рівень почався";
    show_debug_message("GURT client: level start " + string(G.play_level) + " map " + string(G.map_type) + " props " + string(G.mp_prop_n) + " heads " + string(G.mp_head[0]) + "/" + string(G.mp_head[1]));
    room_speed = 30;
    if (G.mp_mode == 1)
    {
        mp_duel_begin();
    }
}
