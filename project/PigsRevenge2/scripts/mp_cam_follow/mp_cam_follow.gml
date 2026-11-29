function mp_cam_follow() {
    var _mc_i = argument0;
    if (!instance_exists(_mc_i))
    {
        return 0;
    }
    camera_set_view_pos(view_camera[0], clamp(_mc_i.x - (camera_get_view_width(view_camera[0]) / 2), 0, max(0, room_width - camera_get_view_width(view_camera[0]))), camera_get_view_y(view_camera[0]));
    camera_set_view_pos(view_camera[0], camera_get_view_x(view_camera[0]), clamp(_mc_i.y - (camera_get_view_height(view_camera[0]) / 2), 0, max(0, room_height - camera_get_view_height(view_camera[0]))));
    return 1;
}
