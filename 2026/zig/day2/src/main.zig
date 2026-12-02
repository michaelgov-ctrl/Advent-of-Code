const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const gpa = init.gpa;

    const instructions = try std.Io.Dir.cwd().readFileAlloc(
        io,
        "input.txt",
        gpa,
        .unlimited,
    );
    defer gpa.free(instructions);

    std.debug.print(
        "problem 1: {d}\nproblem 2: {d}\n",
        .{
            problem1(instructions),
            problem2(instructions),
        },
    );
}

const waypoint_count: u8 = 6;
const waypoints: [256]?u8 = blk: {
    var table: [256]?u8 = @splat(null);

    table['r'] = 0;
    table['o'] = 1;
    table['y'] = 2;
    table['g'] = 3;
    table['b'] = 4;
    table['v'] = 5;

    break :blk table;
};

const waypointMaxDistances: [256]?u8 = blk: {
    var table: [256]?u8 = @splat(null);

    table['r'] = 0;
    table['o'] = 5;
    table['y'] = 4;
    table['g'] = 3;
    table['b'] = 2;
    table['v'] = 1;

    break :blk table;
};

fn problem1(instructions: []u8) i64 {
    var ret: i64 = 0;
    var current: u8 = 'r';
    for (instructions) |instruction| {
        ret += calculateDistance(current, instruction);
        current = instruction;
    }

    return ret;
}

fn problem2(instructions: []u8) i64 {
    std.mem.sort(
        u8,
        instructions,
        {},
        byMaxDistance,
    );

    return problem1(instructions);
}

fn calculateDistance(a: u8, b: u8) u8 {
    const ai = waypoints[a].?;
    const bi = waypoints[b].?;

    const ret = (bi + waypoint_count - ai) % waypoint_count;

    return if (ret == 0) waypoint_count else ret;
}

fn byMaxDistance(_: void, a: u8, b: u8) bool {
    return waypointMaxDistances[a].? > waypointMaxDistances[b].?;
}
