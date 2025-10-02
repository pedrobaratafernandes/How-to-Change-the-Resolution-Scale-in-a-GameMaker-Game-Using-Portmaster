function scr_resize()
{
    cur_width = max(1, display_get_width());
    cur_height = max(1, display_get_height());
    var ratio = cur_width / cur_height;
    __view_set(e__VW.WView, 0, 683);
    __view_set(e__VW.HView, 0, __view_get(e__VW.WView, 0) / ratio);
    __view_set(e__VW.WPort, 0, __view_get(e__VW.WView, 0));
    __view_set(e__VW.HPort, 0, __view_get(e__VW.HView, 0));
    view_enabled = 1;
    __view_set(e__VW.Visible, 0, 1);
    global.monitorW = cur_width;
    global.monitorH = cur_height;
    global.Xoffset = (global.monitorW - 1920) * 0.5;
    global.Yoffset = (global.monitorH - 1080) * 0.5;
    surface_resize(application_surface, display_get_width(), display_get_height());
}

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
