__compat_init();
xscale = 1;
blinker = 0;
timer = 0;
walk_time = 0;
footstep = 0;
hp = 3;
immune = 30;
wait_next_shot = 0;
for (var i = 0; i < 4; i++)
{
    if (G.weapon_slot[i] != -1)
    {
        ammo_in_slot[i] = G.WPN[G.weapon_slot[i], 5];
    }
    else
    {
        ammo_in_slot[i] = 0;
    }
}
selected_slot = 0;
reloading_time = 0;
shot_second = 0;
last_shot_time = 999;
sound_isplayed = 0;
event_shot = 0;
show_ammo = 0;
PS(G.WPN[G.current_weapon, 14]);
mp_idx = -1;
mp_downed = 0;
mp_revive_t = 0;
mp_revive_near = 0;
downed = 0;
revive = 0;
mp_down_x = x;
mp_down_y = y;
mp_head_id = 0;
mp_head_spr = 70;
mp_eyes_spr = 65;
mp_mouth_spr = 71;
mp_dress_spr = G.dress_avaible[G.selected_dress, 1];
mp_hat_id = G.selected_hat;
mp_hat_spr = G.hat_avaible[G.selected_hat, 1];
mp_is_puppet = 0;
mp_test_bot = 0;
mp_pl_rw = 0;
mp_pl_dw = 0;
mp_pl_wm = 0;
mp_pl_rs = 0;
mp_pl_ds = 0;
mp_pl_cw = G.current_weapon;
mp_pl_sel = G.selected_slot;
mp_pl_slot[0] = -1;
mp_pl_slot[1] = -1;
mp_pl_slot[2] = -1;
mp_pl_slot[3] = -1;
mp_pl_uw[0, 0] = 0;
mpc_bn = 0;
mpc_bx[2] = x;
mpc_by[2] = y;
mpc_bt[2] = 0;
mpc_look = 0;
mpc_cw = 0;
mpc_spd = 0;
mpc_hsp = 0;
mpc_vsp = 0;
mpc_vdir = 0;
mpc_shot_n = 0;
mpc_shot_w = 0;
mpc_shot_dir = 0;
mpc_hurt_t = 0;
