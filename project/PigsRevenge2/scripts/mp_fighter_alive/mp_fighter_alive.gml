function mp_fighter_alive() {
    var _mp_p = argument0;
    if (_mp_p == -1)
    {
        return 0;
    }
    if (!instance_exists(_mp_p))
    {
        return 0;
    }
    if (_mp_p.mp_downed)
    {
        return 0;
    }
    return 1;
}
