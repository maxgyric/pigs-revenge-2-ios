function mp_duel_wdmg() {
    var _w = clamp(argument0, 0, __c_array_height_2d(G.WPN) - 1);
    return clamp((G.mp_dc_hp * max(1, G.WPN[_w, 6])) / (30 * G.mp_dc_ttk), 2, 60);
}
