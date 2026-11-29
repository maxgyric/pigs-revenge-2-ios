function mp_client_buf_push() {
    var _mpc_t = argument0;
    var _mpc_x = argument1;
    var _mpc_y = argument2;
    if (mpc_bn <= 0 || point_distance(mpc_bx[2], mpc_by[2], _mpc_x, _mpc_y) > 250)
    {
        for (var _mpc_k = 0; _mpc_k < 3; _mpc_k += 1)
        {
            mpc_bx[_mpc_k] = _mpc_x;
            mpc_by[_mpc_k] = _mpc_y;
            mpc_bt[_mpc_k] = _mpc_t;
        }
        mpc_bn = 1;
        return 0;
    }
    if (_mpc_t <= mpc_bt[2])
    {
        mpc_bx[2] = _mpc_x;
        mpc_by[2] = _mpc_y;
        return 0;
    }
    mpc_bx[0] = mpc_bx[1];
    mpc_by[0] = mpc_by[1];
    mpc_bt[0] = mpc_bt[1];
    mpc_bx[1] = mpc_bx[2];
    mpc_by[1] = mpc_by[2];
    mpc_bt[1] = mpc_bt[2];
    mpc_bx[2] = _mpc_x;
    mpc_by[2] = _mpc_y;
    mpc_bt[2] = _mpc_t;
    mpc_bn = min(3, mpc_bn + 1);
}
