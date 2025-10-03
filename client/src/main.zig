const std = @import("std");

pub fn main() !void {
    const address = std.net.Address.initIp4(.{ 127, 0, 0, 1 }, 6767);

    var stream = try std.net.tcpConnectToAddress(address);
    defer stream.close();

    var buffer: [1028]u8 = undefined;
    var reader: std.net.Stream.Reader = stream.reader(&buffer);
    const receiv_stream: std.net.Stream = reader.getStream();
    const n = try receiv_stream.read(&buffer);
    std.debug.print("Got from server: {s}\n", .{buffer[0..n]});
}
