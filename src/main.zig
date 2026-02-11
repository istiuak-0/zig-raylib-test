const std = @import("std");
const rl = @import("raylib");

fn drawButton(rect: rl.Rectangle, text: [:0]const u8) bool {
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

pub fn main() !void {
    var screenWidth: i32 = 800;
    var screenHeight: i32 = 600;

    var flags = rl.ConfigFlags{};
    flags.window_resizable = true;

    rl.setConfigFlags(flags);
    rl.initWindow(screenWidth, screenHeight, "Raylib Application");
    defer rl.closeWindow();
    rl.setTargetFPS(60);

    var counter: i32 = 0;

    while (!rl.windowShouldClose()) {
        screenWidth = rl.getScreenWidth();
        screenHeight = rl.getScreenHeight();

        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(rl.Color{ .r = 30, .g = 30, .b = 36, .a = 255 });

        rl.drawRectangle(0, 0, screenWidth, 50, rl.Color{ .r = 45, .g = 45, .b = 52, .a = 255 });

        rl.drawText("My Zig Desktop App", 20, 15, 20, rl.Color.white);

        rl.drawRectangle(0, 50, 200, screenHeight - 50, rl.Color{ .r = 38, .g = 38, .b = 44, .a = 255 });

        rl.drawText("Menu", 20, 70, 18, rl.Color.light_gray);
        rl.drawText("Dashboard", 20, 110, 16, rl.Color.gray);
        rl.drawText("Settings", 20, 140, 16, rl.Color.gray);
        rl.drawText("About", 20, 170, 16, rl.Color.gray);

        rl.drawRectangle(210, 60, screenWidth - 230, screenHeight - 80, rl.Color{ .r = 50, .g = 50, .b = 60, .a = 255 });

        rl.drawText("Welcome!", 230, 80, 28, rl.Color.white);
        rl.drawText("This is a simple application UI built with Raylib + Zig.", 230, 120, 18, rl.Color.light_gray);
        rl.drawCircle(300, 250, 40, rl.Color.orange);
        rl.drawRectangle(380, 210, 120, 80, rl.Color.green);
        rl.drawLine(540, 210, 650, 290, rl.Color.red);

        // ===== Button =====
        if (drawButton(
            rl.Rectangle{ .x = 230, .y = 320, .width = 160, .height = 45 },
            "Click Me",
        )) {
            counter += 1;
        }

        // counter text
        var buf: [64]u8 = undefined;
        const msg = std.fmt.bufPrintZ(&buf, "Clicked: {}", .{counter}) catch "error";
        rl.drawText(msg, 230, 380, 20, rl.Color.yellow);
    }
}
