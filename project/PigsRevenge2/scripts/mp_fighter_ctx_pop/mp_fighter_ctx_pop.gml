function mp_fighter_ctx_pop() {
    var _mp_player = argument0;
    if (!G.mp_on || G.mp_role != 1 || !G.mp_ctx_active || G.mp_ctx_owner != _mp_player)
    {
        return 0;
    }
    _mp_player.mp_pl_rw = G.ready_walk;
    _mp_player.mp_pl_dw = G.dir_walk;
    _mp_player.mp_pl_wm = G.walk_mag;
    _mp_player.mp_pl_rs = G.ready_shot;
    _mp_player.mp_pl_ds = G.dir_shot;
    _mp_player.mp_pl_cw = G.current_weapon;
    _mp_player.mp_pl_sel = G.selected_slot;
    G.ready_walk = G.mp_ctx_rw;
    G.dir_walk = G.mp_ctx_dw;
    G.walk_mag = G.mp_ctx_wm;
    G.ready_shot = G.mp_ctx_rs;
    G.dir_shot = G.mp_ctx_ds;
    G.current_weapon = G.mp_ctx_cw;
    G.selected_slot = G.mp_ctx_sel;
    G.weapon_slot = G.mp_ctx_slots;
    G.UW_map = G.mp_ctx_uw;
    G.selected_dress = G.mp_ctx_dress;
    G.selected_hat = G.mp_ctx_hat;
    G.mp_ctx_active = 0;
}
