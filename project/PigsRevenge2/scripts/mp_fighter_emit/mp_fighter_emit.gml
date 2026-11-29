function mp_fighter_emit() {
    var _mp_ok = 0;
    if (G.mp_on && G.mp_role == 1 && G.mp_sock >= 0)
    {
        _mp_ok = mp_net_emit(argument0, argument1, argument2, argument3, argument4, argument5, argument6);
    }
    return _mp_ok;
}
