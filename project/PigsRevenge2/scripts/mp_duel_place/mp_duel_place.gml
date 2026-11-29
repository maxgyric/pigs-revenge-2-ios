function mp_duel_place() {
    var _i = 0;
    var _p = -1;
    for (_i = 0; _i < 2; _i += 1)
    {
        G.mp_duel_hp[_i] = G.mp_dc_hp;
        _p = G.mp_pl[_i];
        if (instance_exists(_p))
        {
            _p.x = (room_width / 2) + (((_i == 0) ? -1 : 1) * G.mp_dc_aw0 * 0.36);
            _p.y = room_height / 2;
            _p.speed = 0;
            _p.hp = 3;
            _p.immune = 0;
            _p.mp_downed = 0;
            _p.downed = 0;
            _p.mp_revive_t = 0;
            _p.revive = 0;
        }
    }
    return 1;
}
