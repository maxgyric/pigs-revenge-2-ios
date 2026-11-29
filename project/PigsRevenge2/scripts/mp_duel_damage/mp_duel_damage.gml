function mp_duel_damage() {
    var _v = argument0;
    var _i = 0;
    if (!instance_exists(_v) || G.mp_duel_phase != 3)
    {
        return 0;
    }
    _i = clamp(_v.mp_idx, 0, 1);
    G.mp_duel_hp[_i] = max(0, G.mp_duel_hp[_i] - argument1);
    G.mp_duel_flash[_i] = 6;
    __c_instance_create(_v.x + random_range(-10, 10), (_v.y - 30) + random_range(-10, 10), part_bullethit);
    return 1;
}
