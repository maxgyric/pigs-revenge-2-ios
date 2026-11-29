function mp_ui_level_max() {
    var _best = 0;
    ini_open("S");
    for (var _i = 0; _i < max_levels; _i += 1)
    {
        if (ini_read_real("LEV", "L" + string(_i), 0) != 0)
        {
            _best = _i;
        }
    }
    ini_close();
    return _best;
}
