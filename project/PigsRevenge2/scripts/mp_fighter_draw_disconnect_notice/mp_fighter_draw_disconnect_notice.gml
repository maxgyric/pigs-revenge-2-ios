function mp_fighter_draw_disconnect_notice() {
    if (G.mp_disconnect_notice > 0)
    {
        draw_set_font(F0);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_alpha(clamp(G.mp_disconnect_notice / 30, 0, 1));
        draw_set_colour(c_black);
        draw_rectangle(0, CH - (40 * A), W, CH + (40 * A), false);
        draw_set_colour(c_red);
        draw_text_transformed(CW, CH, G.mp_disconnect_text, A, A, 0);
        draw_set_colour(c_white);
        draw_set_alpha(1);
    }
}
