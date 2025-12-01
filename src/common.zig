const std = @import("std");

pub fn run_test(comptime T: type, filename: []const u8, func: *const fn (reader: *std.io.Reader) anyerror!T, expected: T) !void {
    var dir = try std.fs.cwd().openDir("test_data", .{});
    defer dir.close();

    const file = try dir.openFile(filename, .{ .mode = .read_only });
    defer file.close();

    var file_buffer: [1024]u8 = undefined;
    var file_reader = file.reader(&file_buffer);
    const input = &file_reader.interface;

    const actual = try func(input);

    try std.testing.expectEqual(expected, actual);
}
