function mp_ui_level_next() {
    var _best = 0;
    var _next = -1;
    var _st = 0;
    ini_open("S");
    for (var _i = 0; _i < max_levels; _i += 1)
    {
        _st = ini_read_real("LEV", "L" + string(_i), 0);
        if (_i == 0 && _st == 0)
        {
            _st = 1;
        }
        if (_st != 0)
        {
            _best = _i;
        }
        if (_st == 1 && _next < 0)
        {
            _next = _i;
        }
    }
    ini_close();
    if (_next < 0)
    {
        _next = _best;
    }
    return _next;
}
