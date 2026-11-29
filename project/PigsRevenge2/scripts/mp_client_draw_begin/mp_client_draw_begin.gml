function mp_client_draw_begin() {
    if (!G.mp_on || G.mp_role != 2 || G.mp_c_ctx != -1)
    {
        return 0;
    }
    G.mp_c_ctx = id;
    G.mp_c_s_rw = G.ready_walk;
    G.mp_c_s_rs = G.ready_shot;
    G.mp_c_s_ds = G.dir_shot;
    G.mp_c_s_cw = G.current_weapon;
    if (id != G.mp_me)
    {
        G.ready_walk = 0;
        G.ready_shot = 0;
        G.dir_shot = mpc_look;
        G.current_weapon = mpc_cw;
    }
    if (id != G.mp_me || !G.mp_c_predict)
    {
        speed = mpc_spd;
        direction = mpc_vdir;
    }
    if (mpc_shot_n > 0)
    {
        G.current_weapon = mpc_shot_w;
        G.dir_shot = mpc_shot_dir;
        G.ready_walk = 0;
        event_shot = 1;
        mpc_shot_n = 0;
    }
}
