const std = @import("std");

pub fn main() !void {
    const address: std.net.Address = .initIp4(.{ 127, 0, 0, 1 }, 6767);

    var server: std.net.Server = try address.listen(.{ .reuse_address = true });
    defer server.deinit();

    while (true) {
        const connection: std.net.Server.Connection = try server.accept();
        defer connection.stream.close();
        try connection.stream.writeAll("Hello, ttchef!");
    }
}
