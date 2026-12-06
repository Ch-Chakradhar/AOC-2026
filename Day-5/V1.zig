const std = @import("std");

const _append = struct { x: u8 };
const _mult = struct { x: u8 };
const _div = struct { x: u8 };
const _replace = struct { x: u8, y: u8 };

const Ops = union(enum) { append: _append, mult: _mult, div: _div, replace: _replace, oct, bksp };

fn toOctalDigits(n: u32) u32 {
    var val = n;
    var result: u32 = 0;
    var place: u32 = 1;

    while (val > 0) {
        result += (val % 8) * place;
        val /= 8;
        if (val == 0) break;
        place *= 10;
    }

    return result;
}

fn replaceDigit(a: u32, b: u8, c: u8) u32 {
    if (a == 0) return if (b == 0) c else 0;

    var val = a;
    var result: u32 = 0;
    var place: u32 = 1;

    while (val > 0) {
        const digit = val % 10;
        const new_digit: u32 = if (digit == b) c else digit;
        result += new_digit * place;
        val /= 10;
        if (val == 0) break;
        place *= 10;
    }

    return result;
}

fn comp(prev: u32, cur: Ops) u32 {
    return switch (cur) {
        .mult => |*m| prev * m.x,
        .append => |*a| 10 * prev + a.x,
        .div => |*d| prev / d.x,
        .oct => toOctalDigits(prev),
        .bksp => prev / 10,
        .replace => |*r1| replaceDigit(prev, r1.x, r1.y),
    };
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    var stdin_buf: [1024]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(init.io, &stdin_buf);
    const stdin = &stdin_reader.interface;
    var ops_set = std.AutoHashMap(Ops, void).init(allocator);
    defer ops_set.deinit();
    while (true) {
        var c = stdin.takeByte() catch {
            break;
        };
        var buf: std.ArrayList(u8) = .empty;
        defer buf.deinit(allocator);
        if (c == '[') {
            c = try stdin.takeByte();
            while (c != ']') {
                try buf.append(allocator, c);
                c = try stdin.takeByte();
            }
            switch (buf.items[0]) {
                '0'...'9' => {
                    var it = std.mem.splitSequence(u8, buf.items, "->");
                    const v1 = try std.fmt.parseInt(u8, it.first(), 10);
                    const next = it.next();
                    if (next) |val| {
                        const v2 = try std.fmt.parseInt(u8, val, 10);
                        try ops_set.put(Ops{ .replace = _replace{ .x = v1, .y = v2 } }, {});
                    } else {
                        try ops_set.put(Ops{ .append = _append{ .x = v1 } }, {});
                    }
                },
                '*' => {
                    const v1 = try std.fmt.parseInt(u8, buf.items[1..], 10);
                    try ops_set.put(Ops{ .mult = _mult{ .x = v1 } }, {});
                },
                '/' => {
                    const v1 = try std.fmt.parseInt(u8, buf.items[1..], 10);
                    try ops_set.put(Ops{ .div = _div{ .x = v1 } }, {});
                },
                'o' => {
                    try ops_set.put(Ops{ .oct = {} }, {});
                },
                'b' => {
                    try ops_set.put(Ops{ .bksp = {} }, {});
                },
                else => {},
            }
        }
    }
    var res_set = std.AutoHashMap(u32, void).init(allocator);
    defer res_set.deinit();
    try res_set.put(0, {});
    var it1 = ops_set.keyIterator();
    while (it1.next()) |k1| {
        const res1: u32 = comp(0, k1.*);
        try res_set.put(res1, {});

        var it2 = ops_set.keyIterator();
        while (it2.next()) |k2| {
            const res2 = comp(res1, k2.*);
            try res_set.put(res2, {});

            var it3 = ops_set.keyIterator();
            while (it3.next()) |k3| {
                const res3 = comp(res2, k3.*);
                try res_set.put(res3, {});
            }
        }
    }
    var res: u32 = 0;
    var it = res_set.keyIterator();
    while (it.next()) |n| {
        res += n.*;
    }
    std.debug.print("{d}\n", .{res});
}
