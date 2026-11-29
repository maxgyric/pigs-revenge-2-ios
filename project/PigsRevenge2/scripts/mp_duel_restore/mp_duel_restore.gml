function mp_duel_restore() {
    var _s = 0;
    var _w = 0;
    var _u = 0;
    if (!G.mp_duel_saved)
    {
        return 0;
    }
    for (_s = 0; _s < 4; _s += 1)
    {
        G.weapon_slot[_s] = G.mp_duel_sv_slot[_s];
    }
    G.selected_slot = G.mp_duel_sv_sel;
    G.current_weapon = G.mp_duel_sv_cw;
    for (_w = 0; _w < __c_array_height_2d(G.WPN); _w += 1)
    {
        for (_u = 0; _u < 4; _u += 1)
        {
            G.UW_map[_w, _u] = G.mp_duel_sv_uw[_w, _u];
        }
    }
    G.mp_duel_saved = 0;
    return 1;
}
