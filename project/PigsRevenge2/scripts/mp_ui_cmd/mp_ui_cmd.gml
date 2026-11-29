function mp_ui_cmd() {
    var _mpui_cmd = argument0;
    if (mp_cmd != 0)
    {
        return 0;
    }
    mp_cmd = argument0;
    mp_cmd_value = argument1;
    return 1;
}
