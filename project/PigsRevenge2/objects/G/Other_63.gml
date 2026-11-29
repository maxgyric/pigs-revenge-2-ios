if (ds_map_find_value(async_load, "id") == mp_ip_req)
{
    mp_ip_req = -1;
    if (ds_map_find_value(async_load, "status"))
    {
        mp_ip = string(ds_map_find_value(async_load, "result"));
        if (mp_ip != "")
        {
            mp_cmd = 6;
        }
    }
}
var _mpui_async63 = 0;
if (ds_map_find_value(async_load, "id") == mp_ui_ip_req)
{
    mp_ui_ip_req = -1;
    if (ds_map_find_value(async_load, "status"))
    {
        var _mpui_address = string_replace_all(string(ds_map_find_value(async_load, "result")), " ", "");
        if (_mpui_address != "")
        {
            mp_ui_join(_mpui_address);
        }
    }
}
