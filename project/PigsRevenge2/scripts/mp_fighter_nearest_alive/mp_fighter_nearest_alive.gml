function mp_fighter_nearest_alive() {
    var _mp_x = argument0;
    var _mp_y = argument1;
    var _mp_best = -1;
    var _mp_dist = 1000000000;
    if (!G.mp_on || G.mp_role != 1)
    {
        if (instance_exists(player))
        {
            return instance_nearest(_mp_x, _mp_y, player);
        }
        return -1;
    }
    for (var _mp_i = 0; _mp_i < 2; _mp_i++)
    {
        var _mp_p = G.mp_pl[_mp_i];
        if (_mp_p != -1)
        {
            if (instance_exists(_mp_p))
            {
                if (!_mp_p.mp_downed)
                {
                    var _mp_d = point_distance(_mp_x, _mp_y, _mp_p.x, _mp_p.y);
                    if (_mp_d < _mp_dist)
                    {
                        _mp_best = _mp_p;
                        _mp_dist = _mp_d;
                    }
                }
            }
        }
    }
    return _mp_best;
}
