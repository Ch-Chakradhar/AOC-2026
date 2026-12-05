const std = @import("std");

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    var list: std.ArrayList(i32) = .empty;
    defer list.deinit(allocator);
    try list.append(allocator, 10);
    try list.append(allocator, 30);
    try list.append(allocator, 10);
    std.debug.print("Length: {d}\n", .{list.items.len});
    var str: std.ArrayList(u8) = .empty;
    defer str.deinit(allocator);
    try str.appendSlice(allocator, "hello");
    std.debug.print("HEllo {s}\n", .{str.items});
    for (0..list.items.len) |idx| {
        std.debug.print("{d}: Item {d}\n", .{ idx, list.items[idx] });
    }
}
