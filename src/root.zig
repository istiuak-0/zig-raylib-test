const rl = @import("raylib");

pub fn drawButton(rect: rl.Rectangle, text: [:0]const u8) bool {
    const mouse = rl.getMousePosition();
    const hovered = rl.checkCollisionPointRec(mouse, rect);

    // colors
    const normal = rl.Color{ .r = 70, .g = 130, .b = 180, .a = 255 };
    const hover = rl.Color{ .r = 90, .g = 150, .b = 210, .a = 255 };
    const press = rl.Color{ .r = 50, .g = 110, .b = 160, .a = 255 };

    var color = normal;

    if (hovered) {
        if (rl.isMouseButtonDown(rl.MouseButton.left))
            color = press
        else
            color = hover;
    }

    rl.drawRectangleRec(rect, color);

    // center text
    const font_size: i32 = 18;
    const text_width = rl.measureText(text, font_size);
    rl.drawText(
        text,
        @intFromFloat(rect.x + rect.width / 2 - @as(f32, @floatFromInt(text_width)) / 2),
        @intFromFloat(rect.y + rect.height / 2 - font_size / 2),
        font_size,
        rl.Color.white,
    );

    return hovered and rl.isMouseButtonReleased(rl.MouseButton.left);
}
