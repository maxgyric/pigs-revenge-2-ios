function mp_duel_save() {
    var _s = 0;
    var _w = 0;
    var _u = 0;
    for (_s = 0; _s < 4; _s += 1)
    {
        G.mp_duel_sv_slot[_s] = G.weapon_slot[_s];
    }
    G.mp_duel_sv_sel = G.selected_slot;
    G.mp_duel_sv_cw = G.current_weapon;
    for (_w = 0; _w < __c_array_height_2d(G.WPN); _w += 1)
    {
        for (_u = 0; _u < 4; _u += 1)
        {
            G.mp_duel_sv_uw[_w, _u] = G.UW_map[_w, _u];
        }
    }
    G.mp_duel_saved = 1;
    return 1;
}
