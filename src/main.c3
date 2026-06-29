module raylib_demo;

struct Color
{
    char r;
    char g;
    char b;
    char a;
}

extern fn void init_window(CInt width, CInt height, ZString title) @cname("InitWindow");
extern fn void close_window() @cname("CloseWindow");
extern fn bool window_should_close() @cname("WindowShouldClose");
extern fn void set_target_fps(CInt fps) @cname("SetTargetFPS");
extern fn void begin_drawing() @cname("BeginDrawing");
extern fn void end_drawing() @cname("EndDrawing");
extern fn void clear_background(Color color) @cname("ClearBackground");
extern fn void draw_text(ZString text, CInt pos_x, CInt pos_y, CInt font_size, Color color) @cname("DrawText");

const Color RAYWHITE = { 245, 245, 245, 255 };
const Color DARKGRAY = { 80, 80, 80, 255 };

fn void main()
{
    init_window(800, 450, "raylib + C3 + nobs");
    defer close_window();

    set_target_fps(60);

    while (!window_should_close())
    {
        begin_drawing();
        clear_background(RAYWHITE);
        draw_text("Hello from raylib and C3!", 220, 200, 28, DARKGRAY);
        end_drawing();
    }
}
