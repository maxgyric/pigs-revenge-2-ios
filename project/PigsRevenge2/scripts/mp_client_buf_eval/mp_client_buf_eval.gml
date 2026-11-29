function mp_client_buf_eval() {
    var _mpc_rt = argument0;
    var _mpc_f = 0;
    if (mpc_bn <= 0)
    {
        return 0;
    }
    if (mpc_bn == 1 || _mpc_rt >= mpc_bt[2])
    {
        x = mpc_bx[2];
        y = mpc_by[2];
        return 0;
    }
    if (_mpc_rt >= mpc_bt[1])
    {
        _mpc_f = (_mpc_rt - mpc_bt[1]) / max(1, mpc_bt[2] - mpc_bt[1]);
        x = lerp(mpc_bx[1], mpc_bx[2], _mpc_f);
        y = lerp(mpc_by[1], mpc_by[2], _mpc_f);
        return 0;
    }
    if (mpc_bn >= 3 && _mpc_rt >= mpc_bt[0])
    {
        _mpc_f = (_mpc_rt - mpc_bt[0]) / max(1, mpc_bt[1] - mpc_bt[0]);
        x = lerp(mpc_bx[0], mpc_bx[1], _mpc_f);
        y = lerp(mpc_by[0], mpc_by[1], _mpc_f);
        return 0;
    }
    if (mpc_bn >= 3)
    {
        x = mpc_bx[0];
        y = mpc_by[0];
    }
    else
    {
        x = mpc_bx[1];
        y = mpc_by[1];
    }
}
