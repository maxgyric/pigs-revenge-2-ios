function mp_fighter_step_finish() {
    var _mp_player = argument0;
    if (!G.mp_on || G.mp_role != 1 || !instance_exists(_mp_player))
    {
        return 0;
    }
    if (_mp_player != G.mp_me)
    {
        if (!G.ready_walk)
        {
            _mp_player.speed *= 0.8;
        }
    }
    if (G.mp_duel_on)
    {
        _mp_player.x = clamp(_mp_player.x, ((room_width - G.mp_duel_aw) / 2) + 16, ((room_width + G.mp_duel_aw) / 2) - 16);
        _mp_player.y = clamp(_mp_player.y, max(96, ((room_height - G.mp_duel_ah) / 2) + 16), ((room_height + G.mp_duel_ah) / 2) - 16);
        if (G.mp_duel_phase != 3)
        {
            _mp_player.speed = 0;
        }
    }
    if (_mp_player.mp_downed)
    {
        _mp_player.speed = 0;
        _mp_player.hp = 0;
        var _mp_partner = G.mp_pl[1 - _mp_player.mp_idx];
        var _mp_near = 0;
        if (mp_fighter_alive(_mp_partner))
        {
            _mp_near = point_distance(_mp_player.x, _mp_player.y, _mp_partner.x, _mp_partner.y) < 70;
        }
        _mp_player.mp_revive_near = _mp_near;
        if (_mp_near)
        {
            _mp_player.mp_revive_t = min(90, _mp_player.mp_revive_t + 1);
        }
        else
        {
            _mp_player.mp_revive_t = max(0, _mp_player.mp_revive_t - 2);
        }
        _mp_player.revive = _mp_player.mp_revive_t;
        if (_mp_player.mp_revive_t >= 90 && !G.mp_defeat_spawned)
        {
            _mp_player.mp_downed = 0;
            _mp_player.downed = 0;
            _mp_player.mp_revive_t = 0;
            _mp_player.mp_revive_near = 0;
            _mp_player.revive = 0;
            _mp_player.hp = 1;
            _mp_player.immune = 90;
            _mp_player.speed = 0;
            mp_fighter_emit("REVIVED", _mp_player.mp_idx, _mp_player.x, _mp_player.y, 0, 0, 0);
            PS(98);
            show_debug_message("GURT mp: REVIVED pl=" + string(_mp_player.mp_idx));
        }
    }
}
