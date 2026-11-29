function mp_fighter_keep_in_player_views() {
    var _mp_enemy = argument0;
    if (!G.mp_on || G.mp_role != 1 || !instance_exists(_mp_enemy))
    {
        return 0;
    }
    var _mp_margin_x = camera_get_view_width(view_camera[0]) / 2;
    var _mp_margin_y = camera_get_view_height(view_camera[0]) / 2;
    var _mp_min_x = 1000000000;
    var _mp_max_x = -1000000000;
    var _mp_min_y = 1000000000;
    var _mp_max_y = -1000000000;
    for (var _mp_i = 0; _mp_i < 2; _mp_i++)
    {
        var _mp_p = G.mp_pl[_mp_i];
        if (instance_exists(_mp_p) && !_mp_p.mp_downed)
        {
            _mp_min_x = min(_mp_min_x, _mp_p.x - _mp_margin_x);
            _mp_max_x = max(_mp_max_x, _mp_p.x + _mp_margin_x);
            _mp_min_y = min(_mp_min_y, _mp_p.y - _mp_margin_y);
            _mp_max_y = max(_mp_max_y, _mp_p.y + _mp_margin_y);
        }
    }
    if (_mp_min_x < 1000000000)
    {
        if (_mp_enemy.x < _mp_min_x)
        {
            _mp_enemy.x += 5;
        }
        if (_mp_enemy.x > _mp_max_x)
        {
            _mp_enemy.x -= 5;
        }
        if (_mp_enemy.y < _mp_min_y)
        {
            _mp_enemy.y += 5;
        }
        if (_mp_enemy.y > _mp_max_y)
        {
            _mp_enemy.y -= 5;
        }
    }
}
