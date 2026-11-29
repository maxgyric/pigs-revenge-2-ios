function mp_client_powerup_make() {
    var _mpc_pid = argument0;
    var _mpc_o = -1;
    with (o_powerup)
    {
        if (mpc_pid == _mpc_pid)
        {
            _mpc_o = id;
        }
    }
    if (_mpc_o == -1)
    {
        _mpc_o = __c_instance_create(argument1, argument2, o_powerup);
    }
    _mpc_o.x = argument1;
    _mpc_o.y = argument2;
    _mpc_o.type = clamp(argument3, 0, 4);
    _mpc_o.depth = -_mpc_o.y + 16;
    _mpc_o.mpc_pid = _mpc_pid;
    _mpc_o.alarm[0] = -1;
    return _mpc_o;
}
