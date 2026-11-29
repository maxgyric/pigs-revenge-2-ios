function mp_net_flush() {
    var _bf = G.mp_tx_buf;
    if (G.mp_tx_n > 0 && G.mp_sock >= 0)
    {
        var _end = buffer_tell(_bf);
        buffer_seek(_bf, buffer_seek_start, 1);
        buffer_write(_bf, buffer_u8, G.mp_tx_n);
        network_send_packet(G.mp_sock, _bf, _end);
    }
    G.mp_tx_n = 0;
    buffer_seek(_bf, buffer_seek_start, 0);
    buffer_write(_bf, buffer_u8, 63);
    buffer_write(_bf, buffer_u8, 0);
    return 0;
}
