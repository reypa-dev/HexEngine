const std = @import("std");

// Custom Modules
const app = @import("app.zig");

pub fn main() !void {
    // General Purpose Allocator
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer gpa.deinit();
    const allocator = gpa.allocator();

    try app.run(allocator, 800, 800);
}
