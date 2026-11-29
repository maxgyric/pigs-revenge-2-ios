function mp_duel_hits() {
    if (!G.mp_duel_on || G.mp_role != 1 || G.mp_duel_phase != 3 || mp_owner < 0)
    {
        return 0;
    }
    var _v = G.mp_pl[1 - mp_owner];
    if (!instance_exists(_v))
    {
        return 0;
    }
    var _x1 = _v.x - 22;
    var _y1 = _v.y - 70;
    var _x2 = _v.x + 22;
    var _y2 = _v.y + 8;
    var _k = 0;
    var _n = 0;
    if (type == 7)
    {
        if (is_array(shots))
        {
            _n = __c_array_height_2d(shots);
            for (_k = 0; _k < _n; _k += 1)
            {
                if (shots[_k, 4] == 0 && point_in_rectangle(shots[_k, 0], shots[_k, 1], _x1, _y1, _x2, _y2))
                {
                    shots[_k, 4] = 1;
                    mp_duel_damage(_v, mp_duel_dmg / max(1, _n));
                }
            }
        }
        return 1;
    }
    if (type == 5 || type == 9 || type == 8)
    {
        if (!mp_duel_hit && point_distance(x, y, _v.x, _v.y - 30) < 70)
        {
            mp_duel_hit = 1;
            mp_duel_damage(_v, mp_duel_dmg);
        }
        return 1;
    }
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2) || point_in_rectangle(x + (hspeed / 2), y + (vspeed / 2), _x1, _y1, _x2, _y2) || point_in_rectangle(x - (hspeed / 2), y - (vspeed / 2), _x1, _y1, _x2, _y2))
    {
        mp_duel_damage(_v, mp_duel_dmg);
        instance_destroy();
    }
    return 1;
}
