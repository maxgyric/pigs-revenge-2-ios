function mp_duel_step() {
    var _i = 0;
    var _f = 0;
    var _p = -1;
    if (!G.mp_duel_on)
    {
        return 0;
    }
    if (!G.mp_on || G.mp_sock < 0)
    {
        mp_duel_restore();
        G.mp_duel_on = 0;
        G.mp_duel_phase = 0;
        if (G.mp_role == 1 && G.mp_duel_keep_lvl >= 0)
        {
            G.mp_level = G.mp_duel_keep_lvl;
            G.play_level = G.mp_duel_keep_lvl;
        }
        if (G.mp_role == 1 && (M == 12 || M == 13) && !G.mp_leave_req)
        {
            GameDestroy();
            NextMenu(G.mp_ui_lobby);
        }
        return 0;
    }
    for (_i = 0; _i < 2; _i += 1)
    {
        if (G.mp_duel_flash[_i] > 0)
        {
            G.mp_duel_flash[_i] -= 1;
        }
    }
    if (G.mp_role == 2)
    {
        if (G.mp_duel_phase >= 2 && G.mp_duel_cl_round != G.mp_duel_round && G.mp_duel_pick[1] < 3)
        {
            G.mp_duel_cl_round = G.mp_duel_round;
            mp_duel_set_local_loadout(G.mp_duel_offer[G.mp_duel_pick[1]]);
            G.mp_duel_mypick = 255;
        }
        if (G.mp_duel_phase == 1 && G.mp_duel_cl_round == G.mp_duel_round)
        {
            G.mp_duel_cl_round = -1;
        }
        for (_i = 0; _i < 2; _i += 1)
        {
            if (G.mp_duel_hp[_i] < G.mp_duel_hp_prev[_i] && G.mp_duel_phase == 3)
            {
                G.mp_duel_flash[_i] = 6;
                _p = G.mp_pl[_i];
                if (instance_exists(_p))
                {
                    __c_instance_create(_p.x + random_range(-10, 10), (_p.y - 30) + random_range(-10, 10), part_bullethit);
                }
            }
            G.mp_duel_hp_prev[_i] = G.mp_duel_hp[_i];
        }
        if (G.mp_duel_phase == 5 && G.mp_duel_cl_exit < 0)
        {
            G.mp_duel_cl_exit = G.mp_dc_match;
        }
        if (G.mp_duel_cl_exit > 0)
        {
            G.mp_duel_cl_exit -= 1;
            if (G.mp_duel_cl_exit == 0 && (M == 12 || M == 13))
            {
                mp_duel_exit();
            }
        }
        return 1;
    }
    with (enemy)
    {
        instance_destroy();
    }
    G.is_win = 0;
    if (M != 12 && M != 13)
    {
        return 0;
    }
    G.mp_duel_t -= 1;
    switch (G.mp_duel_phase)
    {
        case 1:
            if (G.mp_duel_pick[0] != 255 && G.mp_duel_pick[1] != 255 && G.mp_duel_t > 20)
            {
                G.mp_duel_t = 20;
            }
            if (G.mp_duel_t <= 0)
            {
                for (_i = 0; _i < 2; _i += 1)
                {
                    if (G.mp_duel_pick[_i] == 255)
                    {
                        G.mp_duel_pick[_i] = irandom(2);
                    }
                    G.mp_duel_wpn[_i] = G.mp_duel_offer[G.mp_duel_pick[_i]];
                    mp_duel_apply_weapon(G.mp_pl[_i], G.mp_duel_wpn[_i]);
                }
                mp_duel_set_local_loadout(G.mp_duel_wpn[0]);
                mp_duel_place();
                G.mp_duel_phase = 2;
                G.mp_duel_t = G.mp_dc_count;
            }
            break;
        case 2:
            if (G.mp_duel_t <= 0)
            {
                G.mp_duel_phase = 3;
                G.mp_duel_t = G.mp_dc_fight;
                G.mp_duel_round_t = 0;
            }
            break;
        case 3:
            G.mp_duel_round_t += 1;
            _f = clamp((G.mp_duel_round_t - G.mp_dc_shrink0) / max(1, G.mp_dc_shrink1 - G.mp_dc_shrink0), 0, 1);
            G.mp_duel_aw = lerp(G.mp_dc_aw0, G.mp_dc_aw1, _f);
            G.mp_duel_ah = lerp(G.mp_dc_ah0, G.mp_dc_ah1, _f);
            if (G.mp_duel_hp[0] <= 0 || G.mp_duel_hp[1] <= 0 || G.mp_duel_t <= 0)
            {
                G.mp_duel_winner = 255;
                if (G.mp_duel_hp[0] > G.mp_duel_hp[1])
                {
                    G.mp_duel_winner = 0;
                }
                if (G.mp_duel_hp[1] > G.mp_duel_hp[0])
                {
                    G.mp_duel_winner = 1;
                }
                if (G.mp_duel_winner != 255)
                {
                    G.mp_duel_score[G.mp_duel_winner] += 1;
                }
                G.mp_duel_phase = 4;
                G.mp_duel_t = G.mp_dc_end;
                PS(98);
                show_debug_message("GURT duel: round " + string(G.mp_duel_round) + " winner " + string(G.mp_duel_winner) + " hp " + string(G.mp_duel_hp[0]) + "/" + string(G.mp_duel_hp[1]));
            }
            break;
        case 4:
            if (G.mp_duel_t <= 0)
            {
                if (G.mp_duel_score[0] >= G.mp_dc_win || G.mp_duel_score[1] >= G.mp_dc_win)
                {
                    G.mp_duel_phase = 5;
                    G.mp_duel_t = G.mp_dc_match;
                    G.mp_duel_winner = G.mp_duel_score[1] > G.mp_duel_score[0];
                }
                else
                {
                    mp_duel_new_round();
                }
            }
            break;
        case 5:
            if (G.mp_duel_t <= 0)
            {
                mp_duel_exit();
            }
            break;
    }
    return 1;
}
