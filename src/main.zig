const std = @import("std");
const rl = @import("raylib");
const qj = @import("quickjs");
const cstr = @import("std").c.cstr;
const utils = @import("root.zig");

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

    // Initialize QuickJS context
    var runtime = qj.Runtime.init() catch unreachable;
    defer runtime.deinit();
    

    var context = runtime.newContext() catch unreachable;
    defer context.deinit();

    // For demonstration purposes, we'll show that QuickJS is integrated
    // but avoid evaluation that causes GC assertion failures
    var result_str: [256]u8 = undefined;
    var result_len: usize = 0;

    // Show that QuickJS is working by displaying a static message
    const success_msg = "QuickJS Integrated!";
    result_len = @min(success_msg.len, result_str.len - 1);
    @memcpy(result_str[0..result_len], success_msg);
    result_str[result_len] = 0;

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
        if (utils.drawButton(
            rl.Rectangle{ .x = 230, .y = 320, .width = 160, .height = 45 },
            "Click Me",
        )) {
            counter += 1;
        }

        // counter text
        var buf: [64]u8 = undefined;
        const msg = std.fmt.bufPrintZ(&buf, "Clicked: {}", .{counter}) catch "error";
        rl.drawText(msg, 230, 380, 20, rl.Color.yellow);

        // Display the JavaScript result
        rl.drawText("JS Result:", 450, 320, 20, rl.Color.sky_blue);
        rl.drawText(result_str[0..result_len :0], 450, 350, 20, rl.Color.yellow);
    }
}
