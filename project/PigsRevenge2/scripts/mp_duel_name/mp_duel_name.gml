function mp_duel_name() {
    var _i = clamp(argument0, 0, 1);
    var _h = G.mp_head[_i];
    var _n = "Сидор";
    if (_h == 1)
    {
        _n = "Чайник";
    }
    if (_h == 2)
    {
        _n = "Друг";
    }
    if (argument1 && _i == G.mp_local_slot)
    {
        _n += " (ти)";
    }
    return _n;
}
