function mp_client_draw_end() {
    if (G.mp_c_ctx != id)
    {
        return 0;
    }
    G.ready_walk = G.mp_c_s_rw;
    G.ready_shot = G.mp_c_s_rs;
    G.dir_shot = G.mp_c_s_ds;
    G.current_weapon = G.mp_c_s_cw;
    if (id != G.mp_me || !G.mp_c_predict)
    {
        speed = 0;
    }
    G.mp_c_ctx = -1;
}
