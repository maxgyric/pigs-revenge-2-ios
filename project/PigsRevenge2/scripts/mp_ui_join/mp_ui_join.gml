function mp_ui_join() {
    var _mpui_addr = argument0;
    if (!mp_ui_cmd(6, 0))
    {
        exit;
    }
    mp_ip = argument0;
    mp_peer_name = "";
    mp_ui_phase = 2;
    mp_ui_join_t = current_time;
    mp_ui_join_addr = argument0;
    mp_ui_notice = "";
}
