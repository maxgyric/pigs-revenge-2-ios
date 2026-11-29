function mp_fighter_check_round_end() {
    if (!G.mp_on || G.mp_role != 1)
    {
        return 0;
    }
    var _mp_p0 = G.mp_pl[0];
    var _mp_p1 = G.mp_pl[1];
    var _mp_both_down = 0;
    if (_mp_p0 != -1 && _mp_p1 != -1)
    {
        if (instance_exists(_mp_p0) && instance_exists(_mp_p1))
        {
            if (_mp_p0.mp_downed && _mp_p1.mp_downed)
            {
                _mp_both_down = 1;
            }
        }
    }
    if (_mp_both_down && !G.mp_defeat_spawned && !G.is_win)
    {
        G.mp_defeat_spawned = 1;
        __c_instance_create(_mp_p0.x, _mp_p0.y, part_deadplayer);
        show_debug_message("GURT mp: LOSE");
        G.mp_lose_t = 95;
        mp_fighter_emit("LOSE", -1, _mp_p0.x, _mp_p0.y, 0, 0, 0);
    }
    if (G.is_win && !G.mp_win_sent)
    {
        G.mp_win_sent = 1;
        show_debug_message("GURT mp: WIN");
        mp_fighter_emit("WIN", -1, 0, 0, G.got_medal, 0, 0);
    }
}
