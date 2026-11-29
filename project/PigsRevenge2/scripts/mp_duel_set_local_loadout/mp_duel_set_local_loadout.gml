function mp_duel_set_local_loadout() {
    var _w = argument0;
    var _i = 0;
    var _u = 0;
    G.weapon_slot[0] = _w;
    for (_i = 1; _i < 4; _i += 1)
    {
        G.weapon_slot[_i] = -1;
    }
    G.selected_slot = 0;
    G.current_weapon = _w;
    for (_i = 0; _i < __c_array_height_2d(G.WPN); _i += 1)
    {
        for (_u = 0; _u < 4; _u += 1)
        {
            G.UW_map[_i, _u] = 0;
        }
    }
    return 1;
}
