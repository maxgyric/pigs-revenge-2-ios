function mp_net_send_lobby() {
    if (G.mp_role != 1 || G.mp_sock < 0)
    {
        return 0;
    }
    var _bf = G.mp_buf;
    buffer_seek(_bf, buffer_seek_start, 0);
    buffer_write(_bf, buffer_u8, 16);
    buffer_write(_bf, buffer_u8, G.mp_state == 3);
    buffer_write(_bf, buffer_u8, clamp(G.mp_head[0], 0, 255));
    buffer_write(_bf, buffer_u8, clamp(G.mp_head[1], 0, 255));
    buffer_write(_bf, buffer_u8, G.mp_ready);
    buffer_write(_bf, buffer_u16, max(0, G.mp_level));
    buffer_write(_bf, buffer_string, "Gurt Revenge");
    buffer_write(_bf, buffer_u8, G.mp_mode);
    network_send_packet(G.mp_sock, _bf, buffer_tell(_bf));
    return 1;
}
