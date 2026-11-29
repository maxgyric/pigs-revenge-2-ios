function mp_fighter_session_watch() {
    var _mp_in_level = 0;
    if (M == 12 || M == 13 || G.adm_open)
    {
        _mp_in_level = 1;
    }
    if (!_mp_in_level)
    {
        G.mp_overlay = 0;
    }
    if (G.mp_test_pending == 1 && M == 12 && game_active && G.mp_role == 0 && !G.mp_on)
    {
        G.mp_test_pending = 0;
        G.mp_test_local = 1;
        G.mp_bot_idle = 0;
        G.mp_role = 1;
        G.mp_on = 1;
        G.mp_sock = -1;
        G.mp_local_slot = 0;
        G.mp_head[0] = 0;
        G.mp_head[1] = 1;
        G.mp_lo_head[1] = 1;
        G.mp_lo_dress[1] = G.selected_dress;
        G.mp_lo_hat[1] = G.selected_hat;
        G.mp_lo_sel[1] = G.selected_slot;
        for (var _mp_s = 0; _mp_s < 4; _mp_s++)
        {
            G.mp_lo_w[1, _mp_s] = G.weapon_slot[_mp_s];
            for (var _mp_u = 0; _mp_u < 4; _mp_u++)
            {
                G.mp_lo_uw[1, (_mp_s * 4) + _mp_u] = 0;
                if (G.weapon_slot[_mp_s] >= 0)
                {
                    G.mp_lo_uw[1, (_mp_s * 4) + _mp_u] = G.UW_map[G.weapon_slot[_mp_s], _mp_u];
                }
            }
        }
        mp_fighter_players_init();
        G.mp_pl[1].mp_test_bot = 1;
        show_debug_message("GURT mp test: local P2 bot started");
    }
    if (G.mp_test_local && (G.mp_test_pending == -1 || !_mp_in_level || !game_active))
    {
        G.mp_test_pending = 0;
        G.mp_test_local = 0;
        G.mp_on = 0;
        G.mp_role = 0;
        G.mp_state = 0;
        if (G.mp_pl[0] != -1)
        {
            if (instance_exists(G.mp_pl[0]))
            {
                if (G.mp_pl[0].mp_downed)
                {
                    G.mp_pl[0].mp_downed = 0;
                    G.mp_pl[0].downed = 0;
                    G.mp_pl[0].hp = 1;
                }
            }
        }
        if (G.mp_pl[1] != -1)
        {
            if (instance_exists(G.mp_pl[1]))
            {
                with (G.mp_pl[1])
                {
                    instance_destroy();
                }
            }
        }
        G.mp_pl[1] = -1;
        G.mp_me = instance_find(player, 0);
        G.mp_pl[0] = G.mp_me;
        if (instance_exists(player))
        {
            view_object[0] = player;
        }
        show_debug_message("GURT mp test: local P2 bot stopped");
    }
    if (G.mp_test_local)
    {
        exit;
    }
    if (G.mp_leave_req)
    {
        G.mp_leave_req = 0;
        G.mp_sess_live = 0;
        G.mp_post_battle = 0;
        G.mp_on = 0;
        if (_mp_in_level)
        {
            GameDestroy();
            NextMenu(3);
        }
    }
    if (G.mp_on && M == 12 && (G.mp_role == 1 || G.mp_role == 2))
    {
        G.mp_sess_live = 1;
        G.mp_sess_role = G.mp_role;
        G.mp_post_battle = 0;
    }
    if (G.mp_lose_t > 0)
    {
        G.mp_lose_t -= 1;
        if (G.mp_lose_t == 0 && G.mp_on && G.mp_role == 1 && (M == 12 || M == 13))
        {
            G.adm_open = 0;
            show_debug_message("GURT mp: host lose screen");
            NextMenu(11);
            _mp_in_level = 0;
        }
    }
    if (G.mp_sess_live && G.mp_on && !_mp_in_level)
    {
        G.mp_sess_live = 0;
        G.mp_on = 0;
        if (G.mp_role == 1)
        {
            G.mp_state = 1;
        }
        if (G.mp_role == 2)
        {
            G.mp_state = 2;
        }
        G.mp_ready = 0;
        G.mp_post_battle = 1;
        G.mp_pl[0] = -1;
        G.mp_pl[1] = -1;
        G.mp_me = -1;
        G.mp_fighter_evt_count = 0;
        show_debug_message("GURT mp: level over, back to lobby state");
    }
    if (G.mp_sess_live && !G.mp_on)
    {
        G.mp_sess_live = 0;
        if (G.mp_sess_role == 2)
        {
            if (_mp_in_level)
            {
                GameDestroy();
                NextMenu(3);
            }
            G.mp_disconnect_text = "З'єднання з хостом розірвано";
        }
        else
        {
            if (G.mp_pl[1] != -1)
            {
                if (instance_exists(G.mp_pl[1]))
                {
                    with (G.mp_pl[1])
                    {
                        instance_destroy();
                    }
                }
            }
            G.mp_pl[1] = -1;
            G.mp_me = instance_find(player, 0);
            G.mp_pl[0] = G.mp_me;
            if (instance_exists(player))
            {
                view_object[0] = player;
                with (player)
                {
                    if (mp_downed)
                    {
                        mp_downed = 0;
                        downed = 0;
                        mp_revive_t = 0;
                        hp = 1;
                        immune = 90;
                    }
                }
            }
            G.mp_disconnect_text = "Напарник від'єднався";
        }
        G.mp_disconnect_notice = 150;
        show_debug_message("GURT mp: connection lost during the level");
    }
    if (G.mp_post_battle && M == 9)
    {
        NextMenuAfterLoading = G.mp_ui_lobby;
    }
    if (G.mp_post_battle && M != 9 && M != 10 && M != 11)
    {
        G.mp_post_battle = 0;
    }
    if (G.mp_post_battle && G.mp_role == 0)
    {
        G.mp_post_battle = 0;
    }
    if (G.mp_disconnect_notice > 0)
    {
        G.mp_disconnect_notice -= 1;
    }
}
