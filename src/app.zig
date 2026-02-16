const std = @import("std");
const rl = @import("raylib");

// Custom Modules
const grid = @import("spatial/grid.zig");

pub fn run(allocator: std.mem.Allocator, width: comptime_int, height: comptime_int) !void {
    const screenWidth = width;
    const screenHeight = height;

    rl.initWindow(screenWidth, screenHeight, "HexEngine");
    defer rl.closeWindow();

    rl.setTargetFPS(60);

    // Main game loop
    while (!rl.windowShouldClose()) {
        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(.white);

        rl.drawText("Congrats! You created your first window!", 190, 200, 20, .light_gray);
    }
}
