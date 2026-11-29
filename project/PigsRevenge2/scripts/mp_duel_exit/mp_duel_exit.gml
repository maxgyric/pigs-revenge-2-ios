function mp_duel_exit() {
    mp_duel_restore();
    G.mp_duel_on = 0;
    G.mp_duel_phase = 0;
    if (G.mp_role == 1 && G.mp_duel_keep_lvl >= 0)
    {
        G.mp_level = G.mp_duel_keep_lvl;
        G.play_level = G.mp_duel_keep_lvl;
    }
    show_debug_message("GURT duel: exit to lobby, score " + string(G.mp_duel_score[0]) + ":" + string(G.mp_duel_score[1]));
    GameDestroy();
    NextMenu(G.mp_ui_lobby);
    if (G.mp_role == 1)
    {
        mp_net_send_lobby();
    }
    return 1;
}
