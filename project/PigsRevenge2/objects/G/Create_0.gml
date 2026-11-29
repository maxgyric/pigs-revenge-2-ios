__compat_init();
draw_set_font(F0);
SA(0);
W = __c_win_w();
H = __c_win_h();
CW = W / 2;
CH = H / 2;
W1 = W * 0.333334;
W2 = W * 0.666667;
H1 = H * 0.333334;
H2 = H * 0.666667;
A = (H / 574) * UI_SCALE;
_Sin = 0;
_Sout = 1;
_S = 0;
TReady = 0;
AllowPress = 1;
M = 0;
V = 0;
F = 0;
L = 0;
NextMenuAfterLoading = 0;
F_b = 0;
V_b = 0;
part_b = 0;
game_active = 0;
map_type = 0;
map_visible = 1;
map_props = 0;
map_micro = 0;
start_walk = 0;
start_shot = 0;
dir_walk = 0;
dir_shot = 0;
device_walk = -1;
device_shot = -1;
ready_shot = 0;
ready_walk = 0;
v_keys_maked = 0;
v_keys = 0;
ini_open("S");
sounds = ini_read_real("_", "sounds", 1);
music = ini_read_real("_", "music", 1);
control_type_walk = ini_read_real("_", "control_type_walk", 0);
control_type_shot = ini_read_real("_", "control_type_shot", 0);
money = ini_read_real("_", "money", 0);
gold = ini_read_real("_", "gold", 0);
frags = ini_read_real("_", "frags", 0);
expa = ini_read_real("_", "expa", 0);
expa_next_level = ini_read_real("_", "expa_levelnext", 50);
total_time = ini_read_real("_", "timetotal", 0);
hero_level = ini_read_real("_", "hero_level", 0);
selected_dress = ini_read_real("_", "currnet_dress", 0);
selected_hat = ini_read_real("_", "current_hat", 0);
for (var i = 0; i < 10; i++)
{
    dress_avaible[i, 0] = ini_read_real("_", "dress_avaible_" + string(i), 0);
}
for (var i = 0; i < 8; i++)
{
    hat_avaible[i, 0] = ini_read_real("_", "hat_avaible_" + string(i), 0);
}
for (var i = 0; i < 20; i++)
{
    ach_map[i] = ini_read_real("_", "ach" + string(i), 0);
}
dress_avaible[0, 0] = 1;
hat_avaible[0, 0] = 1;
gamelang = ini_read_real("_", "lang", 0);
LangLoad(gamelang);
selected_stage = ini_read_real("_", "selected_stage", 0);
max_levels = 2000;
play_level = 0;
ini_close();
if (os_type == os_windows)
{
    control_type_shot = 1;
}
start_sound_chain = 0;
start_sound_flame = 0;
combo = 0;
combo_x = 0;
is_win = 0;
level_up_x = 0;
check_ach = 1;
aver_fps = 30;
hint_time = 0;
hint_mess = 0;
hint_a = 0;
randomize();
WPN = 0;
WeaponAdd(0, "Bat", 10, 0, 2, 1, 10, 0, 84, 0, 0, 0, 190, 48, -1, 7);
WeaponAdd(1, "Axe", 1500, 0, 4, 1, 20, 0, 85, 0, 0, 0, 240, 48, -1, 10);
WeaponAdd(2, "Machete", 3000, 0, 2, 1, 5, 0, 86, 0, 0, 0, 180, 48, -1, 5);
WeaponAdd(3, "Sword", 4500, 0, 5, 1, 15, 0, 87, 0, 0, 0, 280, 48, -1, 4);
WeaponAdd(4, "Chainsaw", 40000, 0, 2, 300, 2, 90, 88, 2, 0, -4, 175, 34, 11, 3);
WeaponAdd(5, "Cool sword", 0, 1, 50, 1, 15, 0, 89, 0, 0, 0, 220, 37, -1, 4);
WeaponAdd(6, "Magic finger", 0, 1, 35, 1, 10, 0, 90, 4, 0, 0, 200, 48, -1, 15);
WeaponAdd(7, "Classic gun", 1000, 0, 3, 14, 9, 40, 91, 1, 0, 8, 110, 4, 23, 4);
WeaponAdd(8, "Blue pistol", 5000, 0, 3, 20, 7, 50, 92, 1, 0, 8, 115, 5, 23, 4);
WeaponAdd(9, "Fast pistol", 15000, 0, 4, 40, 5, 60, 93, 1, 0, 8, 110, 36, 23, 4);
WeaponAdd(10, "Revenger", 24000, 0, 7, 14, 15, 80, 94, 1, 0, 8, 133, 32, 20, 6);
WeaponAdd(11, "Gold guy", 0, 5, 20, 14, 9, 50, 95, 1, 0, 8, 133, 32, 20, 8);
WeaponAdd(12, "Blackpower", 31000, 0, 9, 12, 12, 60, 96, 1, 0, 12, 150, 41, 24, 7);
WeaponAdd(13, "Super pistol", 0, 2, 45, 10, 15, 30, 97, 1, 0, 8, 150, 42, 23, 10);
WeaponAdd(14, "Shorty", 150, 0, 4, 4, 8, 70, 98, 1, 0, 6, 180, 27, 25, 1);
WeaponAdd(15, "Crusher", 12000, 0, 2, 8, 30, 45, 99, 2, 0, 8, 210, 33, 40, 1);
WeaponAdd(16, "Elephant", 15000, 0, 40, 10, 30, 100, 100, 2, 0, 8, 190, 7, 20, 8);
WeaponAdd(17, "Super crusher", 50000, 0, 1, 20, 6, 40, 101, 2, 0, 12, 190, 28, 16, 1);
WeaponAdd(18, "BIG MASTER", 0, 2, 10, 8, 20, 50, 102, 2, 0, 8, 148, 46, 26, 2);
WeaponAdd(19, "Killer", 80000, 0, 40, 5, 30, 120, 103, 2, 0, 8, 230, 14, 20, 10);
WeaponAdd(20, "Destroyer", 0, 4, 100, 24, 20, 40, 104, 2, 0, 12, 140, 14, 24, 8);
WeaponAdd(21, "Tiny gun", 25000, 0, 2, 30, 3, 30, 105, 2, 0, 12, 150, 15, 26, 1);
WeaponAdd(22, "Classic boy", 40000, 0, 4, 30, 4, 50, 106, 2, 0, 10, 190, 38, 26, 1);
WeaponAdd(23, "Fast maniac", 50000, 0, 2, 20, 2, 30, 107, 3, 0, 6, 128, 49, 26, 1);
WeaponAdd(24, "Old friend", 80000, 0, 5, 30, 4, 50, 108, 2, 0, 9, 230, 29, 17, 2);
WeaponAdd(25, "Sand avenger", 90000, 0, 7, 30, 5, 60, 109, 2, 0, 10, 190, 45, 26, 2);
WeaponAdd(26, "Momentum", 150000, 0, 4, 100, 2, 150, 110, 2, 0, 9, 230, 39, 21, 1);
WeaponAdd(27, "Blue death", 0, 4, 10, 30, 4, 40, 111, 3, 0, 12, 128, 47, 26, 4);
WeaponAdd(28, "Balista", 70000, 0, 25, 10, 10, 60, 112, 3, 0, 12, 108, 31, 19, 1);
WeaponAdd(29, "Boomer", 60000, 0, 100, 10, 20, 60, 113, 3, 0, 4, 150, 35, 22, 1);
WeaponAdd(30, "Monster gun", 500000, 0, 4, 100, 2, 150, 114, 2, 0, -7, 210, 39, 21, 1);
WeaponAdd(31, "Exploder", 500000, 0, 100, 1, 50, 60, 115, 2, 0, 10, 128, 43, 22, 1);
WeaponAdd(32, "Firebug", 750000, 0, 1, 100, 3, 120, 116, 2, 0, 4, 145, 34, 21, 0.1);
WeaponAdd(33, "Blaster", 0, 6, 30, 20, 5, 40, 117, 2, 0, 8, 125, 30, 18, 2);
WeaponAdd(34, "Super blaster", 0, 6, 90, 10, 10, 60, 118, 2, 0, 8, 140, 44, 18, 5);
ini_open("S");
current_weapon = ini_read_real("weapons", "current_weapon", 0);
for (var i = 0; i < __c_array_height_2d(WPN); i++)
{
    weapon_avaible[WPN[i, 0]] = ini_read_real("weapons", "w_" + string(i), 0);
}
for (var i = 0; i < 4; i++)
{
    weapon_slot[i] = ini_read_real("weapons", "slot_" + string(i), -1);
}
weapon_avaible[0] = 1;
if (weapon_slot[0] == -1)
{
    weapon_slot[0] = 0;
}
weapon_avaible[14] = 1;
if (weapon_slot[1] == -1)
{
    weapon_slot[1] = 14;
}
selected_slot = ini_read_real("weapons", "selected_slot", 0);
for (var i = 0; i < __c_array_height_2d(WPN); i++)
{
    for (var k = 0; k < 4; k++)
    {
        UW_map[i, k] = ini_read_real("weapons_", "upgrade_Weapon_N" + string(i) + "_Upgrade_N" + string(k), 0);
    }
}
ini_close();
battle_kills = 0;
battle_time = 0;
battle_money = 0;
battle_damage_get = 0;
got_medal = 0;
if (os_type == os_windows)
{
    window_set_size(display_get_width() - 500, display_get_height() - 400);
    window_set_position(200, 200);
}
for (var i = 0; i < __c_array_height_2d(dress_avaible); i++)
{
    var sp = 73;
    switch (i)
    {
        case 0:
            sp = 73;
            break;
        case 1:
            sp = 187;
            break;
        case 2:
            sp = 188;
            break;
        case 3:
            sp = 189;
            break;
        case 4:
            sp = 190;
            break;
        case 5:
            sp = 191;
            break;
        case 6:
            sp = 192;
            break;
        case 7:
            sp = 193;
            break;
        case 8:
            sp = 194;
            break;
        case 9:
            sp = 195;
            break;
    }
    dress_avaible[i, 1] = sp;
}
for (var i = 0; i < __c_array_height_2d(hat_avaible); i++)
{
    var sp = 196;
    switch (i)
    {
        case 0:
            sp = 196;
            break;
        case 1:
            sp = 196;
            break;
        case 2:
            sp = 197;
            break;
        case 3:
            sp = 198;
            break;
        case 4:
            sp = 199;
            break;
        case 5:
            sp = 200;
            break;
        case 6:
            sp = 201;
            break;
        case 7:
            sp = 202;
            break;
    }
    hat_avaible[i, 1] = sp;
}
cutscene_show = 0;
cutscene_f = 0;
cutscene_type = 0;
cutscene_v = 0;
Init("56d8596204b016442647f071", "16c476dc9c63d76b6fdf315c73f61649a170897c");
quest_id = 0;
quest_v = 0;
quest_f = 0;
quest_data = 0;
enemy_sprite_0 = 139;
enemy_sprite_0a = 140;
enemy_sprite_1 = 141;
enemy_sprite_1a = 142;
enemy_sprite_2 = 143;
enemy_sprite_2a = 144;
enemy_sprite_3 = 157;
enemy_sprite_3a = 158;
weath_t = 0;
weath_f = 0;
weath_v = 0;
weath_time = 0;
trans_type = 0;
trans_step = 0;
trans_mess = 0;
trans_timeout = 0;
pwrup[0] = 0;
pwrup[1] = 0;
pwrup[2] = 0;
pwrup[3] = 0;
pwrup[4] = 0;
adm_open = 0;
adm_money = 0;
adm_god = 0;
adm_ammo = 0;
adm_onehit = 0;
adm_freeze = 0;
adm_fps = 0;
adm_lev = 0;
adm_reset = 0;
adm_msg = "";
adm_msg_t = 0;
adm_has_ctl = 0;
adm_has_mp = 0;
ctl_R = 70;
ctl_dz_walk = 10;
ctl_dz_shot = 15;
ctl_min_speed = 0.35;
ctl_tap_ms = 200;
ctl_tap_move = 12;
ctl_burst_ms = 300;
ctl_assist_deg = 8;
ctl_assist_pull = 0.7;
ctl_walk_zone = 0.45;
ctl_shot_zone = 0.5;
ini_open("S");
ctl_new = ini_read_real("_", "gurt_ctl_new", 1);
ctl_assist = ini_read_real("_", "gurt_ctl_assist", 1);
ini_close();
walk_mag = 0;
ctl_wbx = 0;
ctl_wby = 0;
ctl_wsx = 0;
ctl_wsy = 0;
ctl_sbx = 0;
ctl_sby = 0;
ctl_ssx = 0;
ctl_ssy = 0;
ctl_s_t0 = 0;
ctl_s_px = 0;
ctl_s_py = 0;
ctl_s_moved = 0;
ctl_burst_end = 0;
ctl_burst_target = -4;
ctl_aiming = 0;
adm_has_ctl = 1;
mp_ver = 1;
mp_port = 6510;
mp_dport = 6511;
mp_state = 0;
mp_role = 0;
mp_on = 0;
mp_server = -1;
mp_sock = -1;
mp_udp = -1;
mp_bcast = -1;
mp_bc_t = 0;
mp_token = string(irandom(999999));
mp_my_ip = "";
mp_peer_ip = "";
mp_peer_name = "";
mp_ping = -1;
mp_rtt = -1;
mp_ping_t = 0;
mp_last_rx = 0;
mp_last_input = 0;
mp_last_snapshot = 0;
mp_snapshot_seq = 0;
mp_host_seq = 0;
mp_input_seq = 0;
mp_cmd = 0;
mp_cmd_value = 0;
mp_ip = "10.0.2.2";
mp_join_port = 6510;
mp_ip_req = -1;
mp_status = "MP вимкнено";
mp_found_n = 0;
mp_found_ip[0] = "";
mp_found_name[0] = "";
mp_found_port[0] = 6510;
mp_found_t[0] = 0;
mp_buf = buffer_create(512, buffer_grow, 1);
mp_head[0] = 0;
mp_head[1] = 255;
mp_ready = 0;
mp_level = 0;
mp_pl[0] = -1;
mp_pl[1] = -1;
mp_me = -1;
mp_lo_head[0] = 0;
mp_lo_head[1] = 255;
mp_lo_dress[0] = 0;
mp_lo_dress[1] = 0;
mp_lo_hat[0] = 0;
mp_lo_hat[1] = 0;
mp_lo_sel[0] = 0;
mp_lo_sel[1] = 0;
mp_in_rw[0] = 0;
mp_in_rw[1] = 0;
mp_in_dw[0] = 0;
mp_in_dw[1] = 0;
mp_in_wm[0] = 0;
mp_in_wm[1] = 0;
mp_in_rs[0] = 0;
mp_in_rs[1] = 0;
mp_in_ds[0] = 0;
mp_in_ds[1] = 0;
mp_in_sel[0] = 0;
mp_in_sel[1] = 0;
mp_in_reload[0] = 0;
mp_in_reload[1] = 0;
mp_in_t[0] = 0;
mp_in_t[1] = 0;
mp_lo_w[0, 0] = -1;
mp_lo_w[0, 1] = -1;
mp_lo_w[0, 2] = -1;
mp_lo_w[0, 3] = -1;
mp_lo_w[1, 0] = -1;
mp_lo_w[1, 1] = -1;
mp_lo_w[1, 2] = -1;
mp_lo_w[1, 3] = -1;
for (var _mi = 0; _mi < 2; _mi += 1)
{
    for (var _mj = 0; _mj < 4; _mj += 1)
    {
        mp_lo_uw[_mi, _mj] = 0;
    }
    for (var _mj = 0; _mj < 16; _mj += 1)
    {
        mp_lo_uw[_mi, _mj] = 0;
    }
    for (var _mj = 0; _mj < 4; _mj += 1)
    {
        mp_lo_w[_mi, _mj] = -1;
    }
    mp_target_x[_mi] = 0;
    mp_target_y[_mi] = 0;
    mp_target_dir[_mi] = 0;
    mp_target_hp[_mi] = 0;
    mp_target_flags[_mi] = 0;
    mp_target_revive[_mi] = 0;
    mp_target_weapon[_mi] = 0;
    mp_target_sel[_mi] = 0;
    mp_target_ammo[_mi] = 0;
    mp_target_reload[_mi] = 0;
    mp_start_x[_mi] = 0;
    mp_start_y[_mi] = 0;
    mp_snap_px[_mi] = 0;
    mp_snap_py[_mi] = 0;
    mp_snap_pd[_mi] = 0;
}
mp_host_time = 0;
mp_enemy_spr[0] = 0;
mp_event_shot_pl = 0;
mp_event_shot_weapon = 0;
mp_event_shot_dir = 0;
mp_event_shot_x = 0;
mp_event_shot_y = 0;
mp_event_shot_second = 0;
mp_event_pl = 0;
mp_event_data = 0;
mp_ev_type = 0;
mp_ev_pl = 0;
mp_ev_weapon = 0;
mp_ev_x = 0;
mp_ev_y = 0;
mp_ev_dir = 0;
mp_ev_reward = 0;
mp_ev_eid = 0;
mp_ev_pid = 0;
mp_ev_data = 0;
mp_next_eid = 1;
mp_eid[0] = -1;
mp_eid[1] = -1;
mp_snap_x[0] = 0;
mp_snap_x[1] = 0;
mp_snap_y[0] = 0;
mp_snap_y[1] = 0;
mp_snap_t = 0;
mp_snap_lerp = 0;
mp_snap_eid_n = 0;
mp_snap_eid[0] = -1;
mp_snap_eid[1] = -1;
mp_prop_x[0] = 0;
mp_prop_y[0] = 0;
mp_prop_spr[0] = 0;
mp_prop_frame[0] = 0;
mp_prop_depth[0] = 0;
mp_interp_ms = 100;
mp_loadout_pending = 0;
adm_has_mp = 1;
mp_client_module = 0;
mp_dbg = 1;
mp_dbg_t = 0;
mp_stat_tx_ev = 0;
mp_stat_rx_ev = 0;
mp_stat_rx_sn = 0;
mp_stat_tx_sn = 0;
mp_dbg_tx_ev0 = 0;
mp_dbg_rx_ev0 = 0;
mp_dbg_rx_sn0 = 0;
mp_dbg_tx_sn0 = 0;
mp_disc_reason = 0;
mp_disc_t = 0;
mp_peer_level_ready = 0;
mp_level_go = 0;
mp_level_t0 = 0;
mp_ls_pending = 0;
mp_ls_wait_ready = 0;
mp_ctw_forced = 0;
mp_ctw_saved = 0;
mp_tx_reload = 0;
mp_tx_rt0 = -999;
mp_tx_last_sel = -1;
mp_in_slotchg[0] = 0;
mp_in_slotchg[1] = 0;
mp_tx_buf = buffer_create(1024, buffer_grow, 1);
mp_tx_n = 0;
buffer_write(mp_tx_buf, buffer_u8, 63);
buffer_write(mp_tx_buf, buffer_u8, 0);
mp_rq_n = 0;
mp_rx_n = 0;
mp_rx_frame = 0;
for (var _mq = 0; _mq < 4; _mq += 1)
{
    mp_rq_type[_mq] = 0;
    mp_rq_pl[_mq] = -1;
    mp_rq_x[_mq] = 0;
    mp_rq_y[_mq] = 0;
    mp_rq_a[_mq] = 0;
    mp_rq_b[_mq] = 0;
    mp_rq_c[_mq] = 0;
    mp_rq_d[_mq] = 0;
    mp_rx_type[_mq] = 0;
    mp_rx_pl[_mq] = -1;
    mp_rx_x[_mq] = 0;
    mp_rx_y[_mq] = 0;
    mp_rx_a[_mq] = 0;
    mp_rx_b[_mq] = 0;
    mp_rx_c[_mq] = 0;
    mp_rx_d[_mq] = 0;
}
mp_sn_n = 0;
mp_sn_seq = 0;
mp_sn_host_t = 0;
mp_sn_t = 0;
mp_sn_rx_t = 0;
mp_sn_dt = 50;
mp_sn_lerp = 1;
mp_sn_new = 0;
mp_sn_battle_time = 0;
mp_sn_kills = 0;
mp_sn_money = 0;
mp_sn_quest_id = 0;
mp_sn_quest_f = 0;
for (var _mq = 0; _mq < 7; _mq += 1)
{
    mp_sn_quest_v[_mq] = 0;
}
for (var _mq = 0; _mq < 5; _mq += 1)
{
    mp_sn_pwrup[_mq] = 0;
}
mp_sn_is_win = 0;
mp_sn_got_medal = 0;
mp_sn_defeat = 0;
mp_sn_v3 = 0;
mp_sn_go = 0;
for (var _mq = 0; _mq < 2; _mq += 1)
{
    mp_sn_p_exists[_mq] = 0;
    mp_sn_p_flags[_mq] = 0;
    mp_sn_p_x[_mq] = 0;
    mp_sn_p_y[_mq] = 0;
    mp_sn_p_px[_mq] = 0;
    mp_sn_p_py[_mq] = 0;
    mp_sn_p_hsp[_mq] = 0;
    mp_sn_p_vsp[_mq] = 0;
    mp_sn_p_look[_mq] = 0;
    mp_sn_p_xscale[_mq] = 1;
    mp_sn_p_rw[_mq] = 0;
    mp_sn_p_dw[_mq] = 0;
    mp_sn_p_wm[_mq] = 0;
    mp_sn_p_rs[_mq] = 0;
    mp_sn_p_ds[_mq] = 0;
    mp_sn_p_hp[_mq] = 0;
    mp_sn_p_immune[_mq] = 0;
    mp_sn_p_downed[_mq] = 0;
    mp_sn_p_revive[_mq] = 0;
    mp_sn_p_shot2[_mq] = 0;
    mp_sn_p_cw[_mq] = -1;
    mp_sn_p_sel[_mq] = 0;
    mp_sn_p_ammo[_mq] = 0;
    mp_sn_p_rt[_mq] = -1;
    mp_sn_p_rel[_mq] = 0;
}
mp_sn_en = 0;
mp_sn_e_eid[0] = 0;
mp_sn_e_new[0] = 0;
mp_sn_e_spr0[0] = 0;
mp_sn_e_spr1[0] = 0;
mp_sn_e_x[0] = 0;
mp_sn_e_y[0] = 0;
mp_sn_e_px[0] = 0;
mp_sn_e_py[0] = 0;
mp_sn_e_lx[0] = 0;
mp_sn_e_ly[0] = 0;
mp_sn_e_flags[0] = 0;
mp_sn_e_goback[0] = 0;
mp_sn_e_xscale[0] = 1;
mp_sn_e_frame[0] = 0;
mp_sn_e_scale[0] = 0.7;
mp_sn_e_boss[0] = 0;
mp_sn_e_hp[0] = 1;
mp_sn_e_flame[0] = 0;
mp_sn_e_flame_start[0] = 0;
mp_sn_e_map = ds_map_create();
mp_sn_e_lmap = ds_map_create();
mp_sn_wn = 0;
mp_sn_w_pid[0] = 0;
mp_sn_w_x[0] = 0;
mp_sn_w_y[0] = 0;
mp_sn_w_type[0] = 0;
mp_sn_w_picked[0] = 0;
mp_sn_w_map = ds_map_create();
mp_pw_seen = ds_map_create();
mp_prop_n = 0;
for (var _mq = 0; _mq < 8; _mq += 1)
{
    mp_enemy_spr[_mq] = 0;
}
mp_ctx_active = 0;
mp_ctx_owner = -1;
mp_test_local = 0;
mp_test_pending = 0;
mp_overlay = 0;
mp_leave_req = 0;
mp_fighter_evt_count = 0;
mp_fighter_evt_head = 0;
mp_next_eid = 1;
mp_defeat_spawned = 0;
mp_win_sent = 0;
mp_lose_t = 0;
mp_bot_idle = 0;
mp_sess_live = 0;
mp_sess_role = 0;
mp_post_battle = 0;
mp_disconnect_notice = 0;
mp_disconnect_text = "";
mp_last_client_kill_eid = -1;
walk_mag = 0;
mp_mode = 0;
mp_duel_on = 0;
mp_duel_saved = 0;
mp_duel_keep_lvl = -1;
mp_duel_phase = 0;
mp_duel_t = 0;
mp_duel_round = 0;
mp_duel_round_t = 0;
mp_duel_winner = 255;
mp_duel_aw = 1400;
mp_duel_ah = 900;
mp_duel_cl_exit = -1;
mp_duel_cl_round = -1;
mp_duel_mypick = 255;
mp_duel_pool_n = 0;
for (var _mpd_i = 0; _mpd_i < 2; _mpd_i++)
{
    mp_duel_score[_mpd_i] = 0;
    mp_duel_hp[_mpd_i] = 100;
    mp_duel_hp_prev[_mpd_i] = 100;
    mp_duel_pick[_mpd_i] = 255;
    mp_duel_wpn[_mpd_i] = 0;
    mp_duel_flash[_mpd_i] = 0;
}
for (var _mpd_i = 0; _mpd_i < 3; _mpd_i++)
{
    mp_duel_offer[_mpd_i] = 0;
}
mp_duel_cfg();
mp_c_predict = 1;
mp_client_module = 1;
mp_c_delay = 100;
mp_c_off = 0;
mp_c_off_ok = 0;
mp_c_tick = 0;
mp_c_emap = ds_map_create();
mp_c_dead = ds_map_create();
mp_c_ctx = -1;
mp_c_s_rw = 0;
mp_c_s_rs = 0;
mp_c_s_ds = 0;
mp_c_s_cw = 0;
mp_c_hk = 0;
for (var _mpc_k = 0; _mpc_k < 32; _mpc_k += 1)
{
    mp_c_hx[_mpc_k] = 0;
    mp_c_hy[_mpc_k] = 0;
    mp_c_ht[_mpc_k] = -100000;
}
mp_c_debug = 1;
mp_c_dbg_t = 0;
mp_c_snaps = 0;
mp_c_events = 0;
mp_ui_main_menu = 3;
mp_ui_menu = 20;
mp_ui_lobby = 21;
mp_ui_phase = 0;
mp_ui_peer = 0;
mp_ui_hs = 0;
mp_ui_join_t = 0;
mp_ui_join_addr = "";
mp_ui_ip_req = -1;
mp_ui_notice = "";
mp_ui_notice_t = 0;
mp_ui_info = "";
mp_ui_info_t = 0;
mp_ui_tap = 0;
mp_ui_input_ok = 0;
mp_ui_lvl_max = 0;
mp_ui_lvl_init = 0;
mp_ui_lvl_set = 0;
mp_disc_t = 0;
mp_disc_reason = 0;
