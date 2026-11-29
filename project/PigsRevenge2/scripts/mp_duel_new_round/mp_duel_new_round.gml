function mp_duel_new_round() {
    var _i = 0;
    var _j = 0;
    var _k = 0;
    var _ok = 0;
    G.mp_duel_round += 1;
    G.mp_duel_phase = 1;
    G.mp_duel_t = G.mp_dc_pick;
    G.mp_duel_round_t = 0;
    G.mp_duel_pick[0] = 255;
    G.mp_duel_pick[1] = 255;
    G.mp_duel_winner = 255;
    G.mp_duel_aw = G.mp_dc_aw0;
    G.mp_duel_ah = G.mp_dc_ah0;
    G.mp_duel_hp[0] = G.mp_dc_hp;
    G.mp_duel_hp[1] = G.mp_dc_hp;
    for (_i = 0; _i < 3; _i += 1)
    {
        G.mp_duel_offer[_i] = G.mp_duel_pool[irandom(G.mp_duel_pool_n - 1)];
        for (_k = 0; _k < 20; _k += 1)
        {
            _ok = 1;
            for (_j = 0; _j < _i; _j += 1)
            {
                if (G.mp_duel_offer[_j] == G.mp_duel_offer[_i])
                {
                    _ok = 0;
                }
            }
            if (_ok)
            {
                break;
            }
            G.mp_duel_offer[_i] = G.mp_duel_pool[irandom(G.mp_duel_pool_n - 1)];
        }
    }
    show_debug_message("GURT duel: round " + string(G.mp_duel_round) + " offers " + string(G.mp_duel_offer[0]) + "," + string(G.mp_duel_offer[1]) + "," + string(G.mp_duel_offer[2]));
    return 1;
}
