if (G.mp_on && G.mp_role == 2)
{
    exit;
}
if (G.mp_on && G.mp_role == 1)
{
    my_target = mp_fighter_nearest_alive(x, y);
    exit;
}
if (instance_exists(player))
{
    my_target = instance_nearest(x, y, player);
}
else
{
    alarm[0] = 10;
}
