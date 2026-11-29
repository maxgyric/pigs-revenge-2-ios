function mp_net_send_loadout() {
    if (G.mp_role != 2 || G.mp_sock < 0)
    {
        return 0;
    }
    var _w = -1;
    G.mp_lo_head[1] = G.mp_head[1];
    G.mp_lo_dress[1] = G.selected_dress;
    G.mp_lo_hat[1] = G.selected_hat;
    G.mp_lo_sel[1] = G.selected_slot;
    var _bf = G.mp_buf;
    buffer_seek(_bf, buffer_seek_start, 0);
    buffer_write(_bf, buffer_u8, 19);
    buffer_write(_bf, buffer_u8, clamp(G.mp_lo_head[1], 0, 255));
    buffer_write(_bf, buffer_u8, clamp(G.mp_lo_dress[1], 0, 255));
    buffer_write(_bf, buffer_u8, clamp(G.mp_lo_hat[1], 0, 255));
    buffer_write(_bf, buffer_u8, clamp(G.mp_lo_sel[1], 0, 3));
    for (var _i = 0; _i < 4; _i += 1)
    {
        _w = G.weapon_slot[_i];
        G.mp_lo_w[1, _i] = _w;
        if (_w < 0)
        {
            buffer_write(_bf, buffer_u8, 255);
        }
        else
        {
            buffer_write(_bf, buffer_u8, _w);
        }
        for (var _j = 0; _j < 4; _j += 1)
        {
            if (_w >= 0)
            {
                G.mp_lo_uw[1, (_i * 4) + _j] = G.UW_map[_w, _j];
            }
            else
            {
                G.mp_lo_uw[1, (_i * 4) + _j] = 0;
            }
            buffer_write(_bf, buffer_u8, clamp(G.mp_lo_uw[1, (_i * 4) + _j], 0, 255));
        }
    }
    network_send_packet(G.mp_sock, _bf, buffer_tell(_bf));
    return 1;
}
