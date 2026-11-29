function mp_client_step() {
    if (G.mp_role != 2)
    {
        return 0;
    }
    if (G.mp_ls_pending)
    {
        G.mp_ls_pending = 0;
        mp_client_level_start();
    }
    if (!G.mp_on || !G.game_active)
    {
        return 0;
    }
    mp_client_events();
    if (G.mp_sn_new)
    {
        G.mp_sn_new = 0;
        mp_client_apply_snapshot();
    }
    mp_client_update();
    if (G.mp_c_debug && (current_time - G.mp_c_dbg_t) >= 1000)
    {
        G.mp_c_dbg_t = current_time;
        show_debug_message("GURT client: snaps/s=" + string(G.mp_c_snaps) + " events/s=" + string(G.mp_c_events) + " enemies=" + string(instance_number(enemy)) + " sn_en=" + string(G.mp_sn_en) + " players=" + string(instance_number(player)) + " off=" + string(round(G.mp_c_off)) + " rtt=" + string(G.mp_rtt) + " me=" + string(round(G.mp_me.x)) + "," + string(round(G.mp_me.y)));
        G.mp_c_snaps = 0;
        G.mp_c_events = 0;
    }
}
