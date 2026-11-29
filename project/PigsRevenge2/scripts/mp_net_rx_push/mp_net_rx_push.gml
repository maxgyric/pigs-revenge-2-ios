function mp_net_rx_push() {
    var _n = G.mp_rq_n;
    if (_n >= 512)
    {
        return 0;
    }
    G.mp_rq_type[_n] = argument0;
    G.mp_rq_pl[_n] = argument1;
    G.mp_rq_x[_n] = argument2;
    G.mp_rq_y[_n] = argument3;
    G.mp_rq_a[_n] = argument4;
    G.mp_rq_b[_n] = argument5;
    G.mp_rq_c[_n] = argument6;
    G.mp_rq_d[_n] = argument7;
    G.mp_rq_n = _n + 1;
    G.mp_stat_rx_ev += 1;
    if (G.mp_dbg >= 2)
    {
        show_debug_message("[MPNET] rx ev " + string(argument0) + " pl " + string(argument1) + " a " + string(argument4) + " b " + string(argument5));
    }
    return 1;
}
