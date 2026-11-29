function mp_fighter_bot_input() {
    var _mp_b = argument0;
    var _mp_partner = G.mp_pl[1 - _mp_b.mp_idx];
    _mp_b.mp_pl_rw = 0;
    _mp_b.mp_pl_rs = 0;
    _mp_b.mp_pl_wm = 0.7;
    if (G.mp_bot_idle)
    {
        return 0;
    }
    var _mp_partner_down = 0;
    if (_mp_partner != -1)
    {
        if (instance_exists(_mp_partner))
        {
            _mp_partner_down = _mp_partner.mp_downed;
        }
    }
    if (_mp_partner_down)
    {
        if (point_distance(_mp_b.x, _mp_b.y, _mp_partner.x, _mp_partner.y) > 35)
        {
            _mp_b.mp_pl_rw = 1;
            _mp_b.mp_pl_wm = 1;
            _mp_b.mp_pl_dw = point_direction(_mp_b.x, _mp_b.y, _mp_partner.x, _mp_partner.y);
        }
        return 0;
    }
    if (instance_exists(enemy))
    {
        var _mp_e = instance_nearest(_mp_b.x, _mp_b.y, enemy);
        var _mp_d = point_distance(_mp_b.x, _mp_b.y, _mp_e.x, _mp_e.y);
        var _mp_dir = point_direction(_mp_b.x, _mp_b.y, _mp_e.x, _mp_e.y);
        if (_mp_d > 260)
        {
            _mp_b.mp_pl_rw = 1;
            _mp_b.mp_pl_dw = _mp_dir;
        }
        else if (_mp_d < 140)
        {
            _mp_b.mp_pl_rw = 1;
            _mp_b.mp_pl_dw = _mp_dir + 180;
        }
        if (_mp_d < 500)
        {
            _mp_b.mp_pl_rs = 1;
            _mp_b.mp_pl_ds = _mp_dir;
        }
    }
}
