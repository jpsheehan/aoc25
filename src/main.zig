const std = @import("std");

pub fn main() !void {
    std.debug.print("Run the tests with\n\n\ttime zig build test --color off -Doptimize=ReleaseFast\n", .{});
}
