function mp_ui_lost_text() {
    var _mpui_lost = "";
    var _fresh = mp_disc_t != 0 && mp_disc_t >= mp_ui_join_t;
    if ((_fresh && mp_disc_reason == 1) || string_pos("сумісн", mp_status) > 0)
    {
        return "Різні версії гри. Встановіть однакову збірку на обидва телефони.";
    }
    if (_fresh && mp_disc_reason == 2)
    {
        return "У цій грі вже є другий гравець.";
    }
    if (!argument0)
    {
        if (string_pos("Не вдалося", mp_status) > 0)
        {
            return "Не вдалося підключитися до " + mp_ui_join_addr + ". Перевірте IP і чи створено гру.";
        }
        return "Господар не відповідає (" + mp_ui_join_addr + ").";
    }
    if (_fresh && mp_disc_reason == 0)
    {
        return "Господар вийшов з гри.";
    }
    if (string_pos("Хост завершив", mp_status) > 0)
    {
        return "Господар вийшов з гри.";
    }
    return "З'єднання з господарем розірвано.";
}
