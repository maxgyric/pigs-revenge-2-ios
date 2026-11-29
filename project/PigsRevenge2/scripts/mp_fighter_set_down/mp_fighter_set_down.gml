function mp_fighter_set_down() {
    var _mp_p = argument0;
    if (!mp_fighter_alive(_mp_p))
    {
        return 0;
    }
    _mp_p.mp_downed = 1;
    _mp_p.downed = 1;
    _mp_p.mp_revive_t = 0;
    _mp_p.revive = 0;
    _mp_p.mp_down_x = _mp_p.x;
    _mp_p.mp_down_y = _mp_p.y;
    _mp_p.hp = 0;
    _mp_p.speed = 0;
    _mp_p.immune = 0;
    with (enemy)
    {
        if (my_target == _mp_p)
        {
            my_target = -1;
        }
    }
    mp_fighter_emit("DOWN", _mp_p.mp_idx, _mp_p.x, _mp_p.y, 0, 0, 0);
    show_debug_message("GURT mp: DOWN pl=" + string(_mp_p.mp_idx));
    return 1;
}
