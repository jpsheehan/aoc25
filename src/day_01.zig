const std = @import("std");
const run_test = @import("common.zig").run_test;

test {
    try run_test(u64, "day_01_test_00.txt", day1a, 3);
}

test {
    try run_test(u64, "day_01_test_01.txt", day1a, 1182);
}

pub fn day1a(stdin: *std.io.Reader) !u64 {
    var password: usize = 0;
    var current: i64 = 50;

    while (stdin.takeDelimiterExclusive('\n')) |line| {

        // skip over empty lines
        if (line.len == 0) {
            break;
        }
        try stdin.discardAll(1);

        const direction = line[0];
        const number_str = line[1..];

        const coeff: i64 = switch (direction) {
            'L' => -1,
            'R' => 1,
            else => {
                std.debug.print("error: invalid character encountered\n", .{});
                std.process.exit(1);
            },
        };

        const number = try std.fmt.parseInt(i64, number_str, 10);

        current += number * coeff;
        if (@mod(current, 100) == 0) {
            password += 1;
        }
    } else |err| switch (err) {
        error.EndOfStream => {},
        else => return err,
    }
    return password;
}

test {
    try run_test(u64, "day_01_test_00.txt", day1b, 6);
}

test {
    try run_test(u64, "day_01_test_01.txt", day1b, 6907);
}

fn day1b(stdin: *std.io.Reader) !u64 {
    var password: usize = 0;
    var current: i64 = 50;

    while (stdin.takeDelimiterExclusive('\n')) |line| {

        // skip over empty lines
        if (line.len == 0) {
            break;
        }
        try stdin.discardAll(1);

        const direction = line[0];
        const number_str = line[1..];

        const coeff: i64 = switch (direction) {
            'L' => -1,
            'R' => 1,
            else => {
                std.debug.print("error: invalid character encountered\n", .{});
                std.process.exit(1);
            },
        };

        const number = try std.fmt.parseInt(u32, number_str, 10);
        const full_turns: usize = @divFloor(number, 100);
        const partial_clicks = @mod(number, 100);
        password += full_turns;

        const previous = current;
        const previous_lo = @divFloor(previous, 100) * 100;
        const previous_hi = previous_lo + 100;

        current += partial_clicks * coeff;
        if ((current <= previous_lo and previous != previous_lo) or (current >= previous_hi and previous != previous_hi)) {
            password += 1;
        }
    } else |err| switch (err) {
        error.EndOfStream => {},
        else => return err,
    }

    return password;
}
