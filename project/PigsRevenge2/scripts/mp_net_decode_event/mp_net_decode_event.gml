function mp_net_decode_event() {
    var _bf = argument0;
    var _t = argument1;
    var _size = argument2;
    var _len = -1;
    switch (_t)
    {
        case 48:
            _len = 9;
            break;
        case 49:
            _len = 10;
            break;
        case 50:
            _len = 9;
            break;
        case 51:
            _len = 6;
            break;
        case 52:
            _len = 9;
            break;
        case 53:
            _len = 10;
            break;
        case 54:
        case 55:
            _len = 5;
            break;
        case 56:
        case 58:
            _len = 1;
            break;
        case 57:
            _len = 4;
            break;
    }
    if (_len < 0 || (buffer_tell(_bf) + _len) > _size)
    {
        return 0;
    }
    var _pl = -1;
    var _x = 0;
    var _y = 0;
    var _a = 0;
    var _b = 0;
    var _c = 0;
    var _d = 0;
    switch (_t)
    {
        case 48:
            _pl = buffer_read(_bf, buffer_u8);
            _a = buffer_read(_bf, buffer_u8);
            _x = buffer_read(_bf, buffer_s16);
            _y = buffer_read(_bf, buffer_s16);
            _b = (buffer_read(_bf, buffer_u16) * 360) / 65536;
            _c = buffer_read(_bf, buffer_u8);
            break;
        case 49:
            _b = buffer_read(_bf, buffer_u16);
            _x = buffer_read(_bf, buffer_s16);
            _y = buffer_read(_bf, buffer_s16);
            _a = buffer_read(_bf, buffer_u16);
            _c = buffer_read(_bf, buffer_u8);
            _d = buffer_read(_bf, buffer_u8) / 50;
            G.mp_ev_eid = _b;
            G.mp_ev_reward = _a;
            G.mp_ev_data = _c;
            break;
        case 50:
            _b = buffer_read(_bf, buffer_u16);
            _x = buffer_read(_bf, buffer_s16);
            _y = buffer_read(_bf, buffer_s16);
            _a = buffer_read(_bf, buffer_u16);
            _c = buffer_read(_bf, buffer_u8);
            break;
        case 51:
            _pl = buffer_read(_bf, buffer_u8);
            _a = buffer_read(_bf, buffer_u8);
            _x = buffer_read(_bf, buffer_s16);
            _y = buffer_read(_bf, buffer_s16);
            break;
        case 52:
            _a = buffer_read(_bf, buffer_u32);
            _x = buffer_read(_bf, buffer_s16);
            _y = buffer_read(_bf, buffer_s16);
            _b = buffer_read(_bf, buffer_u8);
            break;
        case 53:
            _a = buffer_read(_bf, buffer_u32);
            _b = buffer_read(_bf, buffer_u8);
            _pl = buffer_read(_bf, buffer_u8);
            _x = buffer_read(_bf, buffer_s16);
            _y = buffer_read(_bf, buffer_s16);
            break;
        case 54:
        case 55:
            _pl = buffer_read(_bf, buffer_u8);
            _x = buffer_read(_bf, buffer_s16);
            _y = buffer_read(_bf, buffer_s16);
            break;
        case 56:
            _a = buffer_read(_bf, buffer_u8);
            G.got_medal = _a;
            G.is_win = 1;
            break;
        case 57:
            _x = buffer_read(_bf, buffer_s16);
            _y = buffer_read(_bf, buffer_s16);
            G.mp_status = "Обидва гравці загинули";
            break;
        case 58:
            _a = buffer_read(_bf, buffer_u8);
            G.mp_on = 0;
            G.mp_ready = 0;
            G.mp_ls_wait_ready = 0;
            if (G.mp_role == 2)
            {
                G.mp_state = 2;
            }
            G.mp_status = "Підключено до хоста";
            mp_net_send_loadout();
            break;
    }
    if (_pl == 255)
    {
        _pl = -1;
    }
    mp_net_rx_push(_t, _pl, _x, _y, _a, _b, _c, _d);
    return 1;
}
