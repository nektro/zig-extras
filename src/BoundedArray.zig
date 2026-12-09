const std = @import("std");
const string = []const u8;
const extras = @import("./lib.zig");

pub fn BoundedArray(N: usize, T: type) type {
    return struct {
        buf: [N]T,
        len: usize,

        pub const empty: @This() = .{
            .buf = undefined,
            .len = 0,
        };

        pub fn init(buf: []const u8) @This() {
            var self: @This() = .empty;
            @memcpy(&self.buf[0..buf.len], buf);
            self.len = buf.len;
            return self;
        }

        pub fn slice(self: *const @This()) []const T {
            return self.buf[0..self.len];
        }

        pub fn mutable(self: *@This()) []T {
            return self.buf[0..self.len];
        }

        pub fn rest(self: *@This()) []T {
            return self.buf[self.len..];
        }

        pub fn append(self: *@This(), input: []const T) void {
            @memcpy(self.rest()[0..input.len], input);
            self.len += input.len;
        }
    };
}
