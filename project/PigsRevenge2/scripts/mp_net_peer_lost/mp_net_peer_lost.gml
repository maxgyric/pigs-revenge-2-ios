function mp_net_peer_lost() {
    var _r = argument0;
    var _battle = G.mp_on;
    if (G.mp_sock >= 0)
    {
        network_destroy(G.mp_sock);
    }
    G.mp_sock = -1;
    G.mp_ping = -1;
    G.mp_rtt = -1;
    G.mp_on = 0;
    G.mp_ready = 0;
    G.mp_ls_wait_ready = 0;
    G.mp_disc_reason = _r;
    G.mp_disc_t = current_time;
    G.mp_tx_n = 0;
    buffer_seek(G.mp_tx_buf, buffer_seek_start, 0);
    buffer_write(G.mp_tx_buf, buffer_u8, 63);
    buffer_write(G.mp_tx_buf, buffer_u8, 0);
    if (G.mp_role == 2)
    {
        G.mp_role = 0;
        G.mp_state = 0;
        if (_r == 0)
        {
            G.mp_status = "Хост завершив гру";
        }
        else if (_r == 1)
        {
            G.mp_status = "Версія хоста не сумісна";
        }
        else if (_r == 2)
        {
            G.mp_status = "Хост зайнятий іншим гравцем";
        }
        else
        {
            G.mp_status = "З'єднання з хостом розірвано";
        }
    }
    else
    {
        if (G.mp_server >= 0)
        {
            G.mp_state = 1;
        }
        else
        {
            G.mp_state = 0;
            G.mp_role = 0;
        }
        if (_r == 0)
        {
            G.mp_status = "Гравець вийшов";
        }
        else if (_r == 1)
        {
            G.mp_status = "Несумісні версії протоколу";
        }
        else
        {
            G.mp_status = "Гравець від'єднався";
        }
    }
    if (G.mp_dbg >= 1)
    {
        show_debug_message("[MPNET] peer lost reason " + string(_r) + " battle " + string(_battle));
    }
    mp_net_rx_push(5, -1, 0, 0, _r, _battle, 0, 0);
    return 0;
}
