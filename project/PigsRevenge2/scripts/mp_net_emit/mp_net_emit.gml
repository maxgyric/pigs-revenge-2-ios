function mp_net_emit() {
    var _t = argument[0];
    if (is_string(_t))
    {
        switch (_t)
        {
            case "SHOT":
                _t = 48;
                break;
            case "KILL":
                _t = 49;
                break;
            case "HIT":
                _t = 50;
                break;
            case "HURT":
                _t = 51;
                break;
            case "PW_SPAWN":
                _t = 52;
                break;
            case "PW_PICK":
                _t = 53;
                break;
            case "DOWN":
                _t = 54;
                break;
            case "REVIVED":
                _t = 55;
                break;
            case "WIN":
                _t = 56;
                break;
            case "LOSE":
                _t = 57;
                break;
            case "LEVEL_END":
                _t = 58;
                break;
            default:
                _t = 0;
                break;
        }
    }
    if (_t < 48 || _t > 58 || G.mp_role != 1 || G.mp_sock < 0)
    {
        return 0;
    }
    if (!G.mp_on && _t != 58)
    {
        return 0;
    }
    var _pl = argument[1];
    var _x = clamp(round(argument[2]), -32768, 32767);
    var _y = clamp(round(argument[3]), -32768, 32767);
    var _a = argument[4];
    var _b = argument[5];
    var _c = argument[6];
    var _d = 1;
    if (argument_count > 7)
    {
        _d = argument[7];
    }
    else if (_t == 49 && object_index == enemy)
    {
        _d = scale;
    }
    if (_pl < 0 || _pl > 254)
    {
        _pl = 255;
    }
    var _bf = G.mp_tx_buf;
    buffer_write(_bf, buffer_u8, _t);
    switch (_t)
    {
        case 48:
            buffer_write(_bf, buffer_u8, _pl);
            buffer_write(_bf, buffer_u8, clamp(_a, 0, 255));
            buffer_write(_bf, buffer_s16, _x);
            buffer_write(_bf, buffer_s16, _y);
            buffer_write(_bf, buffer_u16, ((round((_b * 65536) / 360) % 65536) + 65536) % 65536);
            buffer_write(_bf, buffer_u8, clamp(_c, 0, 255));
            break;
        case 49:
            buffer_write(_bf, buffer_u16, clamp(_b, 0, 65535));
            buffer_write(_bf, buffer_s16, _x);
            buffer_write(_bf, buffer_s16, _y);
            buffer_write(_bf, buffer_u16, clamp(round(_a), 0, 65535));
            buffer_write(_bf, buffer_u8, _c != 0);
            buffer_write(_bf, buffer_u8, clamp(round(_d * 50), 0, 255));
            break;
        case 50:
            buffer_write(_bf, buffer_u16, clamp(_b, 0, 65535));
            buffer_write(_bf, buffer_s16, _x);
            buffer_write(_bf, buffer_s16, _y);
            buffer_write(_bf, buffer_u16, clamp(round(_a), 0, 65535));
            buffer_write(_bf, buffer_u8, _c != 0);
            break;
        case 51:
            buffer_write(_bf, buffer_u8, _pl);
            buffer_write(_bf, buffer_u8, clamp(round(_a), 0, 255));
            buffer_write(_bf, buffer_s16, _x);
            buffer_write(_bf, buffer_s16, _y);
            break;
        case 52:
            buffer_write(_bf, buffer_u32, max(0, _a));
            buffer_write(_bf, buffer_s16, _x);
            buffer_write(_bf, buffer_s16, _y);
            buffer_write(_bf, buffer_u8, clamp(_b, 0, 255));
            break;
        case 53:
            buffer_write(_bf, buffer_u32, max(0, _a));
            buffer_write(_bf, buffer_u8, clamp(_b, 0, 255));
            buffer_write(_bf, buffer_u8, _pl);
            buffer_write(_bf, buffer_s16, _x);
            buffer_write(_bf, buffer_s16, _y);
            break;
        case 54:
        case 55:
            buffer_write(_bf, buffer_u8, _pl);
            buffer_write(_bf, buffer_s16, _x);
            buffer_write(_bf, buffer_s16, _y);
            break;
        case 56:
        case 58:
            buffer_write(_bf, buffer_u8, clamp(_a, 0, 255));
            break;
        case 57:
            buffer_write(_bf, buffer_s16, _x);
            buffer_write(_bf, buffer_s16, _y);
            break;
    }
    G.mp_tx_n += 1;
    G.mp_stat_tx_ev += 1;
    if (G.mp_dbg >= 2)
    {
        show_debug_message("[MPNET] tx ev " + string(_t) + " pl " + string(_pl) + " a " + string(_a) + " b " + string(_b));
    }
    if (G.mp_tx_n >= 255 || buffer_tell(_bf) > 1400)
    {
        mp_net_flush();
    }
    return 1;
}
