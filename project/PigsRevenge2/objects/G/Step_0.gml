if (control_type_shot == 2)
{
    if (instance_exists(enemy) && instance_exists(player))
    {
        p = instance_nearest(x, y, player);
        if (G.mp_on && instance_exists(G.mp_me))
        {
            p = G.mp_me;
        }
        e = instance_nearest(p.x, p.y, enemy);
        dir_shot = point_direction(p.x, p.y, e.x, e.y);
        if ((G.WPN[G.current_weapon, 9] == 1 || G.WPN[G.current_weapon, 9] == 2 || G.WPN[G.current_weapon, 9] == 3) && G.WPN[G.current_weapon, 0] != 4)
        {
            ready_shot = 1;
        }
        else if (point_distance(p.x, p.y, e.x, e.y) < 150)
        {
            ready_shot = 1;
        }
        else
        {
            ready_shot = 0;
        }
        if (point_distance(p.x, p.y, e.x, e.y) > CW)
        {
            ready_shot = 0;
        }
    }
    else
    {
        ready_shot = 0;
    }
}
if (sounds)
{
    var play_fire_loop = 0;
    var play_chain_loop = 0;
    if (instance_exists(projectile))
    {
        var count = instance_number(projectile);
        for (var i = 0; i < count; i++)
        {
            var bb = instance_find(projectile, i).type;
            if (bb == 8)
            {
                play_fire_loop = 1;
                i = count + 1;
            }
            if (bb == 9)
            {
                play_chain_loop = 1;
                i = count + 1;
            }
        }
    }
    if (play_fire_loop && !audio_is_playing(__A(12)))
    {
        audio_play_sound(__A(12), 1, false);
        if (!start_sound_flame)
        {
            PS(13);
            start_sound_flame = 1;
        }
    }
    if (!play_fire_loop)
    {
        start_sound_flame = 0;
        audio_stop_sound(__A(12));
    }
    if (play_chain_loop && !audio_is_playing(__A(10)))
    {
        audio_play_sound(__A(10), 1, false);
        if (!start_sound_flame)
        {
            PS(11);
            start_sound_chain = 1;
        }
    }
    if (!play_chain_loop)
    {
        start_sound_chain = 0;
        audio_stop_sound(__A(10));
    }
}
if (!sounds)
{
    if (audio_is_playing(__A(13)) || audio_is_playing(__A(12)) || audio_is_playing(__A(9)) || audio_is_playing(__A(10)) || audio_is_playing(__A(11)))
    {
        audio_stop_sound(__A(13));
        audio_stop_sound(__A(12));
        audio_stop_sound(__A(9));
        audio_stop_sound(__A(10));
        audio_stop_sound(__A(11));
    }
}
if (combo > 0)
{
    combo--;
}
else
{
    combo_x = 0;
}
for (var i = 0; i < 4; i++)
{
    var cnt_start = i * 7;
    var cnt_end = cnt_start + 7;
    if (i != 0)
    {
        cnt_end += 7;
        cnt_start += 7;
    }
    else
    {
        cnt_end += 7;
    }
    for (var k = cnt_start; k < cnt_end; k++)
    {
        if (weapon_avaible[k] && weapon_slot[i] == -1)
        {
            weapon_slot[i] = k;
        }
    }
}
if (expa >= expa_next_level)
{
    expa -= expa_next_level;
    level_up_x = 1;
    hero_level++;
    repeat (3)
    {
        PS(93);
    }
    audio_stop_sound(__A(91));
    audio_stop_sound(__A(90));
    audio_stop_sound(__A(89));
    audio_stop_sound(__A(88));
    expa_next_level *= 1.2;
    expa_next_level = ceil(expa_next_level);
}
if (check_ach)
{
    check_ach = 0;
    for (var i = 0; i < __c_array_length_1d(ach_map); i++)
    {
        if (ach_map[i])
        {
            continue;
        }
        var gotit = 0;
        switch (i)
        {
            case 0:
                if (frags > 99)
                {
                    gotit = 1;
                }
                break;
            case 1:
                if (total_time > 3600)
                {
                    gotit = 1;
                }
                break;
            case 2:
                if (play_level > 99)
                {
                    gotit = 1;
                }
                break;
            case 3:
                if (hero_level > 19)
                {
                    gotit = 1;
                }
                break;
            case 4:
                if (M == 11)
                {
                    gotit = 1;
                }
                break;
            case 5:
                if (play_level > 999)
                {
                    gotit = 1;
                }
                break;
            case 6:
                if (total_time > 36000)
                {
                    gotit = 1;
                }
                break;
            case 7:
                if (frags > 1999)
                {
                    gotit = 1;
                }
                break;
            case 8:
                if (control_type_shot == 2)
                {
                    gotit = 1;
                }
                break;
            case 9:
                if (hero_level > 99)
                {
                    gotit = 1;
                }
                break;
            case 11:
                if (total_time > 360000)
                {
                    gotit = 1;
                }
                break;
            case 12:
                if (gold > 0)
                {
                    gotit = 1;
                }
                break;
            case 13:
                if (hero_level > 499)
                {
                    gotit = 1;
                }
                break;
            case 14:
                if (frags > 499999)
                {
                    gotit = 1;
                }
                break;
            case 19:
                if (frags > 999999)
                {
                    gotit = 1;
                }
                break;
            case 16:
                gotit = 1;
                for (var k = 0; k < __c_array_height_2d(dress_avaible); k++)
                {
                    if (!dress_avaible[k, 0])
                    {
                        gotit = 0;
                    }
                }
                break;
            case 15:
                gotit = 1;
                for (var k = 0; k < __c_array_height_2d(hat_avaible); k++)
                {
                    if (!hat_avaible[k, 0])
                    {
                        gotit = 0;
                    }
                }
                break;
            case 17:
                gotit = 1;
                for (var k = 0; k < __c_array_length_1d(dress_avaible); k++)
                {
                    if (!weapon_avaible[k])
                    {
                        gotit = 0;
                    }
                }
                break;
            case 18:
                bought = 0;
                for (var k = 0; k < 35; k++)
                {
                    for (var q = 0; q < 4; q++)
                    {
                        bought += UW_map[k, q];
                    }
                }
                if (bought > 491)
                {
                    gotit = 1;
                }
                break;
        }
        ach_map[i] = gotit;
    }
}
if (quest_id == 0 && play_level == 0 && M == 12)
{
    var FF = quest_v[6];
    if (FF == 30 && quest_v[1] == 0)
    {
        hint_time = 80;
        hint_mess = 154;
        hint_a = 0;
        quest_v[1] = 1;
    }
    if (FF == 160 && quest_v[2] == 0)
    {
        hint_time = 200;
        hint_mess = 153;
        hint_a = 0;
        quest_v[2] = 1;
    }
    if (FF == 350 && quest_v[3] == 0)
    {
        hint_time = 100;
        hint_mess = 156;
        hint_a = 0;
        quest_v[3] = 1;
    }
    if (FF == 500 && quest_v[4] == 0)
    {
        hint_time = 150;
        hint_mess = 155;
        hint_a = 0;
        quest_v[4] = 1;
    }
}
if (quest_id == 0 && play_level == 1 && M == 12)
{
    if (F == 30 && quest_v[1] == 0)
    {
        hint_time = 100;
        hint_mess = 157;
        hint_a = 0;
    }
    if (F == 200)
    {
        hint_time = 100;
        hint_mess = 159;
        hint_a = 0;
    }
    if (F == 340)
    {
        hint_time = 100;
        hint_mess = 160;
        hint_a = 0;
    }
}
if ((quest_id == 1 || quest_id == 2) && play_level < 7 && M == 12)
{
    if (F == 30)
    {
        hint_time = 100;
        hint_mess = 158;
        hint_a = 0;
    }
}
if (quest_id == 0 && !(G.mp_on && G.mp_role == 2))
{
    var shit_add = play_level * 3;
    if (shit_add > 600)
    {
        shit_add = 600;
    }
    if (quest_f == 0)
    {
        quest_v[0] = 50 + shit_add;
        quest_v[1] = 0;
        quest_v[2] = 0;
        quest_v[3] = 0;
        quest_v[4] = 0;
        quest_v[5] = 0;
        quest_v[6] = 0;
    }
    if (M == 12)
    {
        quest_v[6]++;
    }
    if (quest_v[0] <= 0 && is_win == 0)
    {
        is_win = 1;
        if (battle_time < 80)
        {
            got_medal = 2;
        }
        else if (battle_time < 120)
        {
            got_medal = 1;
        }
        else
        {
            battle_time = 0;
        }
    }
    quest_f++;
}
if (quest_id == 1 && !(G.mp_on && G.mp_role == 2))
{
    if (quest_f == 1)
    {
        quest_v[0] = __c_instance_create(room_width / 2, room_height / 2, enemy);
        var boss = quest_v[0];
        with (boss)
        {
            sprite[0] = G.enemy_sprite_3;
            sprite[1] = G.enemy_sprite_3a;
            sw = (sprite_get_width(__S(sprite[0])) / 2) * scale;
            sh = (sprite_get_height(__S(sprite[0])) / 2) * scale;
            image_speed = sprite_get_number(__S(sprite[0])) / 10;
        }
        boss.hp_start *= 60;
        boss.hp = boss.hp_start;
        boss.prev_hp = boss.hp;
        boss.reward *= 5;
        boss.scale *= 1.8;
        boss.color = make_color_rgb(255, 50, 50);
        boss.imboss = 1;
        boss.sw *= 1.5;
        boss.sh *= 1.5;
    }
    if (quest_f > 1)
    {
        if (quest_v[0] == -1 && is_win == 0)
        {
            is_win = 1;
            switch (battle_damage_get)
            {
                case 0:
                    got_medal = 2;
                    break;
                case 1:
                    got_medal = 1;
                    break;
                default:
                    got_medal = 0;
                    break;
            }
        }
    }
    quest_f++;
}
if (quest_id == 2 && !(G.mp_on && G.mp_role == 2))
{
    var shit_add = ceil(play_level / 5);
    if (shit_add > 45)
    {
        shit_add = 45;
    }
    if (quest_f == 0)
    {
        quest_v[0] = 40 + shit_add;
    }
    if (battle_time > quest_v[0] && is_win == 0)
    {
        is_win = 1;
        switch (battle_damage_get)
        {
            case 0:
                got_medal = 2;
                break;
            case 1:
                got_medal = 1;
                break;
            default:
                got_medal = 0;
                break;
        }
    }
    quest_f++;
}
if (trans_type != 0)
{
    if (trans_step == 0)
    {
        switch (trans_type)
        {
            case 1:
                __c_iap_acquire("add.gold.10", "");
                break;
            case 2:
                __c_iap_acquire("add.gold.3", "");
                break;
            case 3:
                __c_iap_acquire("add.gold.1", "");
                break;
        }
        trans_step = 1;
    }
    if (trans_step == 99)
    {
        trans_step = 0;
        trans_type = 0;
    }
}
aver_fps = lerp(aver_fps, fps, 0.1);
if (M == 12)
{
    for (var i = 0; i < 5; i++)
    {
        if (pwrup[i] > 0)
        {
            pwrup[i]--;
        }
    }
}
if (M != 0)
{
    var MM = 97;
    if (!audio_is_playing(__A(MM)) && !audio_is_paused(__A(MM)))
    {
        audio_play_sound(__A(MM), 1, true);
    }
    if (((M == 12 || M == 13) || !G.music) && audio_is_playing(__A(MM)))
    {
        audio_pause_sound(__A(MM));
    }
    else
    {
        audio_resume_sound(__A(MM));
    }
}
if (adm_money)
{
    if (money < 999999)
    {
        money = 999999;
    }
    if (gold < 999999)
    {
        gold = 999999;
    }
}
if (adm_god)
{
    with (player)
    {
        if (hp < 3)
        {
            hp = 3;
        }
    }
}
if (adm_ammo)
{
    with (player)
    {
        if (ammo_in_slot[G.selected_slot] < G.WPN[G.current_weapon, 5])
        {
            ammo_in_slot[G.selected_slot] = G.WPN[G.current_weapon, 5];
        }
        reloading_time = -1;
    }
}
if (adm_onehit)
{
    with (enemy)
    {
        if (hp < hp_start)
        {
            hp = -1;
        }
    }
}
if (adm_freeze && M == 12)
{
    if (pwrup[3] < 30)
    {
        pwrup[3] = 30;
    }
}
if (adm_msg_t > 0)
{
    adm_msg_t -= 1;
}
if (adm_reset > 0)
{
    adm_reset -= 1;
}
var _mi = 0;
var _mj = 0;
var _mn = 0;
var _mport_sep = 0;
var _mraw_ip = "";
var _mraw_port = 6510;
var _mprops = 0;
var _v = 0;
var _mp = -1;
var _mflags = 0;
var _mrw = 0;
var _mdw = 0;
var _mwm = 0;
var _mkx = 0;
var _mpick = -1;
var _mky = 0;
for (_mi = 0; _mi < mp_rq_n; _mi += 1)
{
    mp_rx_type[_mi] = mp_rq_type[_mi];
    mp_rx_pl[_mi] = mp_rq_pl[_mi];
    mp_rx_x[_mi] = mp_rq_x[_mi];
    mp_rx_y[_mi] = mp_rq_y[_mi];
    mp_rx_a[_mi] = mp_rq_a[_mi];
    mp_rx_b[_mi] = mp_rq_b[_mi];
    mp_rx_c[_mi] = mp_rq_c[_mi];
    mp_rx_d[_mi] = mp_rq_d[_mi];
}
mp_rx_n = mp_rq_n;
mp_rq_n = 0;
mp_rx_frame += 1;
if (mp_role == 2)
{
    mp_sn_lerp = clamp((current_time - mp_sn_t) / max(1, mp_sn_dt), 0, 1);
}
if (mp_role == 1)
{
    mp_net_flush();
}
switch (mp_cmd)
{
    case 1:
        if (mp_state == 0)
        {
            mp_server = -1;
            for (_mi = 0; _mi < 4 && mp_server < 0; _mi += 1)
            {
                mp_server = network_create_server(0, 6510 + (_mi * 10), 1);
                if (mp_server >= 0)
                {
                    mp_port = 6510 + (_mi * 10);
                }
            }
            if (mp_server < 0)
            {
                mp_status = "Не вдалося відкрити порти 6510-6540";
                mp_server = -1;
            }
            else
            {
                mp_role = 1;
                mp_state = 1;
                mp_ready = 0;
                mp_head[1] = 255;
                mp_status = "Хост: очікую гравця";
                mp_bcast = network_create_socket(network_socket_udp);
                if (mp_udp < 0)
                {
                    mp_udp = network_create_socket_ext(1, mp_dport);
                }
            }
        }
        break;
    case 2:
        if (mp_udp < 0)
        {
            mp_udp = network_create_socket_ext(1, mp_dport);
        }
        if (mp_udp < 0)
        {
            mp_status = "Порт пошуку зайнятий";
            mp_udp = -1;
        }
        else
        {
            mp_status = "Пошук хостів...";
        }
        break;
    case 3:
        mp_ip_req = get_string_async("IP хоста (ip[:порт]):", mp_ip);
        break;
    case 4:
        if (mp_sock >= 0)
        {
            mp_net_flush();
            buffer_seek(mp_buf, buffer_seek_start, 0);
            buffer_write(mp_buf, buffer_u8, 5);
            buffer_write(mp_buf, buffer_u8, 0);
            network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
            network_destroy(mp_sock);
        }
        if (mp_server >= 0)
        {
            network_destroy(mp_server);
        }
        if (mp_udp >= 0)
        {
            network_destroy(mp_udp);
        }
        if (mp_bcast >= 0)
        {
            network_destroy(mp_bcast);
        }
        mp_sock = -1;
        mp_server = -1;
        mp_udp = -1;
        mp_bcast = -1;
        mp_role = 0;
        mp_on = 0;
        mp_state = 0;
        mp_ping = -1;
        mp_rtt = -1;
        mp_ready = 0;
        mp_found_n = 0;
        mp_peer_ip = "";
        mp_ls_wait_ready = 0;
        mp_tx_n = 0;
        mp_status = "MP вимкнено";
        break;
    case 5:
    case 6:
        if (mp_cmd == 5 && mp_found_n > 0)
        {
            _mraw_ip = mp_found_ip[0];
            _mraw_port = mp_found_port[0];
        }
        else
        {
            _mraw_ip = mp_ip;
            _mport_sep = string_pos(":", _mraw_ip);
            if (_mport_sep > 0)
            {
                _mraw_port = real(string_digits(string_copy(_mraw_ip, _mport_sep + 1, string_length(_mraw_ip) - _mport_sep)));
                _mraw_ip = string_copy(_mraw_ip, 1, _mport_sep - 1);
            }
            else
            {
                _mraw_port = mp_join_port;
            }
        }
        if (mp_state == 0)
        {
            mp_sock = network_create_socket(network_socket_tcp);
            network_set_config(network_config_connect_timeout, 4000);
            if (mp_sock < 0 || network_connect(mp_sock, _mraw_ip, _mraw_port) < 0)
            {
                if (mp_sock >= 0)
                {
                    network_destroy(mp_sock);
                }
                mp_sock = -1;
                mp_status = "Не вдалося підключитись до " + _mraw_ip + ":" + string(_mraw_port);
            }
            else
            {
                mp_join_port = _mraw_port;
                mp_role = 2;
                mp_state = 2;
                mp_ready = 0;
                mp_peer_ip = _mraw_ip;
                mp_last_rx = current_time;
                mp_ping_t = 0;
                mp_status = "Перевірка версії...";
                buffer_seek(mp_buf, buffer_seek_start, 0);
                buffer_write(mp_buf, buffer_u8, 1);
                buffer_write(mp_buf, buffer_u8, mp_ver);
                buffer_write(mp_buf, buffer_string, "client");
                network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
            }
        }
        break;
    case 7:
        if (mp_role == 2 && mp_sock >= 0)
        {
            mp_head[1] = clamp(mp_cmd_value, 0, 2);
            buffer_seek(mp_buf, buffer_seek_start, 0);
            buffer_write(mp_buf, buffer_u8, 17);
            buffer_write(mp_buf, buffer_u8, mp_head[1]);
            network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
            mp_net_send_loadout();
        }
        else if (mp_role == 1)
        {
            mp_head[0] = clamp(mp_cmd_value, 0, 2);
            mp_lo_head[0] = mp_head[0];
            mp_net_send_lobby();
        }
        break;
    case 8:
    case 13:
        if (mp_role == 2 && mp_sock >= 0)
        {
            mp_ready = mp_cmd == 8;
            if (mp_ready)
            {
                mp_net_send_loadout();
            }
            buffer_seek(mp_buf, buffer_seek_start, 0);
            buffer_write(mp_buf, buffer_u8, 18);
            buffer_write(mp_buf, buffer_u8, mp_ready);
            network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
        }
        break;
    case 9:
        if (mp_role == 1)
        {
            mp_level = max(0, mp_cmd_value);
            mp_net_send_lobby();
        }
        break;
    case 11:
        mp_net_send_loadout();
        break;
    case 10:
        if (mp_role == 1 && mp_sock >= 0 && mp_ready)
        {
            mp_level = max(0, mp_cmd_value);
            play_level = mp_level;
            ds_map_clear(mp_pw_seen);
            mp_peer_level_ready = 0;
            mp_level_go = 0;
            mp_level_t0 = current_time;
            mp_in_t[1] = 0;
            mp_in_rw[1] = 0;
            mp_in_rs[1] = 0;
            mp_in_reload[1] = 0;
            mp_in_slotchg[1] = 0;
            mp_net_flush();
            GameInit();
            mp_on = 1;
            mp_state = 3;
            mp_status = "Рівень почався";
            buffer_seek(mp_buf, buffer_seek_start, 0);
            buffer_write(mp_buf, buffer_u8, 20);
            buffer_write(mp_buf, buffer_u16, mp_level);
            buffer_write(mp_buf, buffer_u8, map_type);
            buffer_write(mp_buf, buffer_u8, quest_id);
            _v = 0;
            if (is_array(quest_v))
            {
                _v = quest_v[0];
            }
            else
            {
                _v = quest_v;
            }
            buffer_write(mp_buf, buffer_s16, clamp(_v, -32768, 32767));
            buffer_write(mp_buf, buffer_u8, weath_t);
            buffer_write(mp_buf, buffer_u8, weath_time);
            buffer_write(mp_buf, buffer_u8, enemy_sprite_0);
            buffer_write(mp_buf, buffer_u8, enemy_sprite_0a);
            buffer_write(mp_buf, buffer_u8, enemy_sprite_1);
            buffer_write(mp_buf, buffer_u8, enemy_sprite_1a);
            buffer_write(mp_buf, buffer_u8, enemy_sprite_2);
            buffer_write(mp_buf, buffer_u8, enemy_sprite_2a);
            buffer_write(mp_buf, buffer_u8, enemy_sprite_3);
            buffer_write(mp_buf, buffer_u8, enemy_sprite_3a);
            for (_mi = 0; _mi < 2; _mi += 1)
            {
                _mp = mp_pl[_mi];
                if (_mp < 0 || !instance_exists(_mp))
                {
                    _mp = instance_find(player, _mi);
                }
                if (instance_exists(_mp))
                {
                    buffer_write(mp_buf, buffer_s16, _mp.x);
                    buffer_write(mp_buf, buffer_s16, _mp.y);
                }
                else
                {
                    buffer_write(mp_buf, buffer_s16, ((room_width / 2) + (_mi * 120)) - 60);
                    buffer_write(mp_buf, buffer_s16, room_height / 2);
                }
                buffer_write(mp_buf, buffer_u8, clamp(mp_head[_mi], 0, 255));
                if (_mi == 0)
                {
                    buffer_write(mp_buf, buffer_u8, selected_dress);
                    buffer_write(mp_buf, buffer_u8, selected_hat);
                }
                else
                {
                    buffer_write(mp_buf, buffer_u8, clamp(mp_lo_dress[1], 0, 255));
                    buffer_write(mp_buf, buffer_u8, clamp(mp_lo_hat[1], 0, 255));
                }
            }
            _mprops = instance_number(prop);
            buffer_write(mp_buf, buffer_u16, _mprops);
            with (prop)
            {
                buffer_write(G.mp_buf, buffer_s16, x);
                buffer_write(G.mp_buf, buffer_s16, y);
                buffer_write(G.mp_buf, buffer_u16, __SR(sprite_index));
                buffer_write(G.mp_buf, buffer_u8, image_index);
                buffer_write(G.mp_buf, buffer_u8, depth < 0);
            }
            network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
            mp_last_snapshot = current_time - 50;
        }
        break;
    case 12:
        if (mp_role == 1)
        {
            if (mp_sock >= 0 && mp_on)
            {
                mp_net_emit(58, -1, 0, 0, clamp(mp_cmd_value, 0, 1), 0, 0);
                mp_net_flush();
            }
            mp_on = 0;
            mp_ready = 0;
            if (mp_server >= 0)
            {
                mp_state = 1;
            }
            mp_status = "Хост: лобі";
            mp_net_send_lobby();
        }
        break;
}
mp_cmd = 0;
if (mp_sock >= 0 && (current_time - mp_ping_t) >= 1000)
{
    mp_ping_t = current_time;
    buffer_seek(mp_buf, buffer_seek_start, 0);
    buffer_write(mp_buf, buffer_u8, 2);
    buffer_write(mp_buf, buffer_f64, get_timer() / 1000);
    network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
}
if (mp_sock >= 0 && (current_time - mp_last_rx) > 5000)
{
    mp_net_peer_lost(4);
}
if (mp_state == 1 && mp_sock < 0 && mp_bcast >= 0 && (current_time - mp_bc_t) >= 1000)
{
    mp_bc_t = current_time;
    buffer_seek(mp_buf, buffer_seek_start, 0);
    buffer_write(mp_buf, buffer_string, "GURT|Gurt Revenge|" + string(mp_port) + "|" + mp_token + "|" + string(mp_ver));
    network_send_broadcast(mp_bcast, mp_dport, mp_buf, buffer_tell(mp_buf));
}
_mn = 0;
for (_mi = 0; _mi < mp_found_n; _mi += 1)
{
    if ((current_time - mp_found_t[_mi]) < 5000)
    {
        mp_found_ip[_mn] = mp_found_ip[_mi];
        mp_found_name[_mn] = mp_found_name[_mi];
        mp_found_port[_mn] = mp_found_port[_mi];
        mp_found_t[_mn] = mp_found_t[_mi];
        _mn += 1;
    }
}
mp_found_n = _mn;
if (mp_on && mp_role != 0 && !is_win)
{
    if (!mp_ctw_forced)
    {
        mp_ctw_forced = 1;
        mp_ctw_saved = control_type_walk;
    }
    control_type_walk = 0;
}
else if (mp_ctw_forced)
{
    mp_ctw_forced = 0;
    control_type_walk = mp_ctw_saved;
}
if (mp_role == 2 && mp_sock >= 0 && mp_ls_wait_ready && mp_state == 3)
{
    mp_ls_wait_ready = 0;
    buffer_seek(mp_buf, buffer_seek_start, 0);
    buffer_write(mp_buf, buffer_u8, 21);
    network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
}
if (mp_role == 2 && mp_on && mp_sock >= 0)
{
    _mrw = ready_walk;
    _mdw = dir_walk;
    _mwm = 1;
    if (ctl_new)
    {
        _mwm = walk_mag;
    }
    if (control_type_walk == 1)
    {
        _mkx = ((keyboard_check(ord("D")) - keyboard_check(ord("A"))) + keyboard_check(ord("E")) + keyboard_check(ord("C"))) - keyboard_check(ord("Q")) - keyboard_check(ord("Z"));
        _mky = ((keyboard_check(ord("W")) - keyboard_check(ord("S"))) + keyboard_check(ord("Q")) + keyboard_check(ord("E"))) - keyboard_check(ord("Z")) - keyboard_check(ord("C"));
        _mrw = _mkx != 0 || _mky != 0;
        if (_mrw)
        {
            _mdw = point_direction(0, 0, _mkx, -_mky);
        }
        _mwm = 1;
    }
    else if (control_type_walk == 2)
    {
        _mkx = device_get_tilt_y() * 4;
        _mky = (-0.5 + clamp(device_get_tilt_z(), 0, 1)) * 4;
        _mrw = abs(device_get_tilt_y()) >= 0.2 || abs(-0.5 + clamp(device_get_tilt_z(), 0, 1)) > 0.35;
        if (_mrw)
        {
            _mdw = point_direction(0, 0, _mkx, -_mky);
        }
        _mwm = clamp(point_distance(0, 0, _mkx, _mky) / 2, 0, 1);
    }
    buffer_seek(mp_buf, buffer_seek_start, 0);
    buffer_write(mp_buf, buffer_u8, 32);
    mp_input_seq = (mp_input_seq + 1) % 65536;
    buffer_write(mp_buf, buffer_u16, mp_input_seq);
    _mflags = 0;
    if (_mrw)
    {
        _mflags += 1;
    }
    if (ready_shot)
    {
        _mflags += 2;
    }
    if (mp_tx_reload)
    {
        _mflags += 4;
    }
    if (mp_tx_last_sel >= 0 && mp_tx_last_sel != selected_slot)
    {
        _mflags += 8;
    }
    mp_tx_reload = 0;
    mp_tx_last_sel = selected_slot;
    buffer_write(mp_buf, buffer_u8, _mflags);
    buffer_write(mp_buf, buffer_u16, ((round((_mdw * 65536) / 360) % 65536) + 65536) % 65536);
    buffer_write(mp_buf, buffer_u8, clamp(round(_mwm * 255), 0, 255));
    buffer_write(mp_buf, buffer_u16, ((round((dir_shot * 65536) / 360) % 65536) + 65536) % 65536);
    buffer_write(mp_buf, buffer_u8, clamp(selected_slot, 0, 3));
    network_send_packet(mp_sock, mp_buf, buffer_tell(mp_buf));
}
if (mp_role == 2 && mp_on && !mp_client_module && mp_sn_n > 0)
{
    for (_mi = 0; _mi < 2; _mi += 1)
    {
        _mp = mp_pl[_mi];
        if (_mp < 0 || !instance_exists(_mp))
        {
            _mp = instance_find(player, _mi);
        }
        if (instance_exists(_mp) && mp_sn_p_exists[_mi])
        {
            _mp.x = lerp(mp_sn_p_px[_mi], mp_sn_p_x[_mi], mp_sn_lerp);
            _mp.y = lerp(mp_sn_p_py[_mi], mp_sn_p_y[_mi], mp_sn_lerp);
            _mp.hp = mp_sn_p_hp[_mi];
            _mp.xscale = mp_sn_p_xscale[_mi];
            _mp.immune = mp_sn_p_immune[_mi];
            _mp.downed = mp_sn_p_downed[_mi];
            _mp.mp_downed = mp_sn_p_downed[_mi];
            _mp.mp_revive_t = mp_sn_p_revive[_mi];
            _mp.revive = mp_sn_p_revive[_mi];
        }
    }
}
if (mp_role == 1 && mp_on && mp_in_t[1] > 0 && (current_time - mp_in_t[1]) > 500)
{
    mp_in_rw[1] = 0;
    mp_in_rs[1] = 0;
}
if (mp_role == 1 && mp_on && mp_peer_level_ready == 0 && (current_time - mp_level_t0) > 10000)
{
    mp_peer_level_ready = 2;
    mp_level_go = 1;
    mp_status = "Гравець не відповідає, гра почалась без нього";
}
if (mp_role == 1 && mp_ev_type > 0)
{
    if (mp_ev_type == 48)
    {
        mp_net_emit(48, mp_ev_pl, mp_ev_x, mp_ev_y, mp_ev_weapon, mp_ev_dir, mp_ev_data);
    }
    else if (mp_ev_type == 49)
    {
        mp_net_emit(49, -1, mp_ev_x, mp_ev_y, mp_ev_reward, mp_ev_eid, mp_ev_data);
    }
    else if (mp_ev_type == 51)
    {
        mp_net_emit(51, mp_ev_pl, mp_ev_x, mp_ev_y, mp_ev_data, 0, 0);
    }
    else
    {
        mp_net_emit(mp_ev_type, mp_ev_pl, mp_ev_x, mp_ev_y, mp_ev_data, 0, 0);
    }
    mp_ev_type = 0;
}
if (mp_role == 1 && mp_on && mp_sock >= 0)
{
    with (o_powerup)
    {
        if (!ds_map_exists(G.mp_pw_seen, id))
        {
            ds_map_add(G.mp_pw_seen, id, picked);
            mp_net_emit(52, -1, x, y, id, type, 0);
        }
        else if (picked && !ds_map_find_value(G.mp_pw_seen, id))
        {
            ds_map_replace(G.mp_pw_seen, id, 1);
            _v = -1;
            _mpick = instance_nearest(x, y, player);
            if (instance_exists(_mpick))
            {
                if (_mpick == G.mp_pl[0])
                {
                    _v = 0;
                }
                else if (_mpick == G.mp_pl[1])
                {
                    _v = 1;
                }
            }
            mp_net_emit(53, _v, x, y, id, type, 0);
        }
        else if (!picked && ds_map_find_value(G.mp_pw_seen, id))
        {
            ds_map_replace(G.mp_pw_seen, id, 0);
            mp_net_emit(52, -1, x, y, id, type, 0);
        }
    }
    if ((current_time - mp_last_snapshot) >= 50 && (M == 12 || M == 13) && mp_state == 3)
    {
        mp_last_snapshot += 50;
        if ((current_time - mp_last_snapshot) > 100)
        {
            mp_last_snapshot = current_time;
        }
        mp_net_snapshot_send();
    }
}
if (mp_dbg >= 1 && (current_time - mp_dbg_t) >= 1000)
{
    mp_dbg_t = current_time;
    show_debug_message("[MPNET] role " + string(mp_role) + " state " + string(mp_state) + " on " + string(mp_on) + " rtt " + string(round(mp_rtt)) + " sn/s tx " + string(mp_stat_tx_sn - mp_dbg_tx_sn0) + " rx " + string(mp_stat_rx_sn - mp_dbg_rx_sn0) + " ev/s tx " + string(mp_stat_tx_ev - mp_dbg_tx_ev0) + " rx " + string(mp_stat_rx_ev - mp_dbg_rx_ev0) + " en " + string(mp_sn_en) + " wn " + string(mp_sn_wn) + " p0 " + string(mp_sn_p_x[0]) + "," + string(mp_sn_p_y[0]) + " p1 " + string(mp_sn_p_x[1]) + "," + string(mp_sn_p_y[1]) + " go " + string(mp_level_go) + " st " + mp_status);
    mp_dbg_tx_sn0 = mp_stat_tx_sn;
    mp_dbg_rx_sn0 = mp_stat_rx_sn;
    mp_dbg_tx_ev0 = mp_stat_tx_ev;
    mp_dbg_rx_ev0 = mp_stat_rx_ev;
}
if (G.mp_on && G.mp_role == 1 && !G.mp_duel_on)
{
    mp_fighter_check_round_end();
}
if (G.mp_duel_on)
{
    mp_duel_step();
}
mp_client_step();
mp_fighter_session_watch();
var _mpui_step0 = 0;
var _hs = 0;
var _was_joined = 0;
if (mp_ui_phase == 0)
{
    if (mp_role == 1 && mp_state >= 1)
    {
        mp_ui_phase = 1;
    }
    else if (mp_role == 2 && mp_sock >= 0)
    {
        mp_ui_phase = 2;
        mp_ui_join_t = current_time;
        mp_ui_join_addr = mp_ip;
    }
}
switch (mp_ui_phase)
{
    case 4:
        if (mp_cmd == 0)
        {
            if (mp_role == 1)
            {
                mp_ui_phase = 1;
                mp_ui_peer = 0;
                mp_ui_lvl_init = 0;
                if (M == mp_ui_menu)
                {
                    mp_ui_goto(mp_ui_lobby);
                }
            }
            else
            {
                mp_ui_phase = 0;
                mp_ui_notify("Не вдалося створити гру: " + mp_status);
            }
        }
        break;
    case 1:
        if (mp_role != 1)
        {
            mp_ui_phase = 0;
            mp_ui_peer = 0;
            if (M == mp_ui_lobby)
            {
                mp_ui_goto(mp_ui_menu);
            }
        }
        else if (mp_sock >= 0 && !mp_ui_peer)
        {
            mp_ui_peer = 1;
            mp_ui_info = "Гравець приєднався";
            mp_ui_info_t = current_time;
        }
        else if (mp_sock < 0 && mp_ui_peer)
        {
            mp_ui_peer = 0;
            mp_ready = 0;
            mp_ui_info = "Гравець від'єднався. Очікуємо нового гравця...";
            mp_ui_info_t = current_time;
        }
        break;
    case 2:
        _hs = mp_role == 2 && mp_sock >= 0 && (mp_status == "Підключено до хоста" || mp_peer_name != "" || mp_state == 3);
        if (_hs)
        {
            mp_ui_phase = 3;
            mp_ui_notice = "";
            if (M == mp_ui_menu)
            {
                mp_ui_goto(mp_ui_lobby);
            }
            if (mp_head[1] == 255 || mp_head[1] == mp_head[0])
            {
                mp_ui_cmd(7, (mp_head[0] + 1) % 3);
            }
        }
        else if (mp_role != 2 || mp_sock < 0)
        {
            mp_ui_phase = 0;
            mp_ui_notify(mp_ui_lost_text(0));
            if (M == mp_ui_lobby)
            {
                mp_ui_goto(mp_ui_menu);
            }
        }
        else if ((current_time - mp_ui_join_t) > 9000)
        {
            mp_ui_cmd(4, 0);
            mp_ui_phase = 0;
            mp_ui_notify(mp_ui_lost_text(0));
        }
        break;
    case 3:
        if (mp_role != 2 || mp_sock < 0)
        {
            mp_ui_phase = 0;
            _was_joined = 1;
            mp_ui_notify(mp_ui_lost_text(1));
        }
        break;
}
if (_was_joined && M != mp_ui_menu)
{
    if (M == mp_ui_lobby)
    {
        mp_ui_goto(mp_ui_menu);
    }
    else
    {
        NextMenu(mp_ui_menu);
    }
}
if (mp_ui_phase == 1 && !mp_ui_lvl_init)
{
    mp_ui_lvl_init = 1;
    mp_ui_lvl_max = mp_ui_level_max();
    if (mp_level < 0 || mp_level > mp_ui_lvl_max || !mp_ui_lvl_set)
    {
        if (mp_ui_cmd(9, min(mp_ui_level_next(), mp_ui_lvl_max)))
        {
            mp_ui_lvl_set = 1;
        }
        else
        {
            mp_ui_lvl_init = 0;
        }
    }
}
if (M == mp_ui_lobby && mp_role == 0 && mp_ui_phase == 0)
{
    mp_ui_goto(mp_ui_menu);
}
if (mp_on && mp_state == 3 && (mp_role == 1 || mp_role == 2))
{
    if (M == mp_ui_lobby || M == mp_ui_menu || M == 9 || M == 10 || M == 11)
    {
        mp_ui_enter_battle();
    }
}
