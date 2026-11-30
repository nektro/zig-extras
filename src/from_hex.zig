const std = @import("std");
const string = []const u8;
const extras = @import("./lib.zig");
const digits = "0123456789abcdef";

const alphabet = blk: {
    var data: [256]u16 = @splat(0);
    for (0..16) |m| {
        for (0..16) |n| {
            data[(m * 16 + n)] = @bitCast([2]u8{ digits[m], digits[n] });
        }
    }
    const result = data;
    break :blk result;
};

pub fn from_hex(array: anytype) [array.len / 2]u8 {
    var result: [array.len / 2]u8 = undefined;
    for (0..array.len / 2) |i| result[i] = @intCast(std.mem.indexOfScalar(u16, &alphabet, @bitCast(@as(*const [2]u8, array[i * 2 ..][0..2]).*)).?);
    return result;
}

test {
    try std.testing.expectEqualSlices(
        u8,
        &.{ 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x30 },
        &from_hex("3132333435363738393031323334353637383930"),
    );
}
test {
    for (0..256) |i| {
        try std.testing.expectEqualStrings(&.{@intCast(i)}, &from_hex([2]u8{ digits[i / 16], digits[i % 16] }));
    }
}
