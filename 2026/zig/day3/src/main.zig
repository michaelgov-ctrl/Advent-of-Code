const std = @import("std");

const tree = '#';

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const gpa = init.gpa;

    const file = try std.Io.Dir.cwd().openFile(
        io,
        "input.txt",
        .{},
    );
    defer file.close(io);

    var file_buffer: [4096]u8 = undefined;
    var reader = file.reader(io, &file_buffer);

    var compressed: std.ArrayList([]usize) = .empty;
    defer {
        for (compressed.items) |row| {
            gpa.free(row);
        }

        compressed.deinit(gpa);
    }

    while (try reader.interface.takeDelimiter('\n')) |line| {
        const row = std.mem.trimEnd(
            u8,
            line,
            "\r",
        );

        var temp: std.ArrayList(usize) = .empty;
        errdefer temp.deinit(gpa);

        for (row, 0..) |r, j| {
            if (r == tree) {
                try temp.append(gpa, j);
            }
        }

        try compressed.ensureUnusedCapacity(gpa, 1);
        compressed.appendAssumeCapacity(try temp.toOwnedSlice(gpa));
    }

    var ret: u64 = 0;
    for (0..compressed.items.len -| 1) |top| {
        for (0..compressed.items[top].len -| 1) |left| {
            for (left + 1..compressed.items[top].len) |right| {
                const topLeft = compressed.items[top][left];
                const topRight = compressed.items[top][right];

                for (top + 1..compressed.items.len) |bottom| {
                    if (std.mem.findScalar(usize, compressed.items[bottom], topLeft) != null and
                        std.mem.findScalar(usize, compressed.items[bottom], topRight) != null and
                        topRight - topLeft == bottom - top)
                    {
                        ret += 1;
                    }
                }
            }
        }
    }

    std.debug.print("problem 1: {d}\n", .{ret});
}
