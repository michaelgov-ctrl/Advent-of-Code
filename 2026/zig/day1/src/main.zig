const std = @import("std");

const NumberOccurence = struct {
    num: i64,
    occurence: i64 = 0,
};

fn byOccurenceAsc(_: void, a: NumberOccurence, b: NumberOccurence) bool {
    return a.occurence < b.occurence;
}

fn byOccurenceDesc(_: void, a: NumberOccurence, b: NumberOccurence) bool {
    return a.occurence > b.occurence;
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const gpa = init.gpa;
    const arena = init.arena.allocator();

    const file = try std.Io.Dir.cwd().openFile(
        io,
        "input.txt",
        .{},
    );
    defer file.close(io);

    var file_buffer: [4096]u8 = undefined;
    var reader = file.reader(io, &file_buffer);

    var map = std.StringHashMap(i64).init(gpa);
    defer map.deinit();

    while (try reader.interface.takeDelimiter('\n')) |line| {
        const trimmed = std.mem.trimEnd(
            u8,
            line,
            "\r",
        );

        const gop = try map.getOrPut(trimmed);
        if (!gop.found_existing) {
            gop.key_ptr.* = try arena.dupe(u8, trimmed);
            gop.value_ptr.* = 0;
        }

        gop.value_ptr.* += 1;
    }

    var occurences = try gpa.alloc(NumberOccurence, map.count());
    defer gpa.free(occurences);

    var iter = map.iterator();
    var i: usize = 0;
    while (iter.next()) |entry| {
        occurences[i] = .{
            .num = try std.fmt.parseInt(
                i64,
                entry.key_ptr.*,
                10,
            ),
            .occurence = entry.value_ptr.*,
        };

        i += 1;
    }

    std.mem.sort(
        NumberOccurence,
        occurences,
        {},
        byOccurenceDesc,
    );

    i = 0;
    var problemOneResult: i64 = 1;
    var problemTwoResult: i64 = 1;
    while (i < 3) : (i += 1) {
        problemOneResult *= occurences[i].num;
        problemTwoResult *= occurences[occurences.len - 1 - i].num;
    }

    std.debug.print(
        "problem 1: {d}\nproblem 2: {d}\n",
        .{ problemOneResult, problemTwoResult },
    );
}
