// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// Zero-Dependency Zig 0.17.0 Native Verifier for Q_d (d = 2..6), Height-3 Twins (Q6A/Q6B),
// and Quadirectional 4-Sector Yang-Baxter Conduit Braiding.

const std = @import("std");

pub const UtElem = struct {
    d: u8,
    k: u8,
    u_mask: u32,
    v_mask: u32,

    pub fn eql(a: UtElem, b: UtElem) bool {
        return a.d == b.d and a.k == b.k and a.u_mask == b.u_mask and a.v_mask == b.v_mask;
    }

    pub fn op(self: UtElem, y: UtElem) UtElem {
        if (self.k == y.k) return self;
        const d_shift: u5 = @intCast(self.d);
        const dmask: u32 = (@as(u32, 1) << d_shift) - 1;
        const xfu: u32 = self.u_mask | (@as(u32, 1) << @as(u5, @intCast(self.k)));
        const xfv: u32 = self.v_mask | (@as(u32, 1) << @as(u5, @intCast(self.k + 1)));
        const yfu: u32 = y.u_mask | (@as(u32, 1) << @as(u5, @intCast(y.k)));
        const yfv: u32 = y.v_mask | (@as(u32, 1) << @as(u5, @intCast(y.k + 1)));

        if (self.k < y.k) {
            if ((@popCount(xfv & yfu) & 1) != 0) {
                const above: u32 = dmask & ~((@as(u32, 1) << @as(u5, @intCast(self.k + 2))) - 1);
                return .{ .d = self.d, .k = self.k, .u_mask = self.u_mask, .v_mask = (self.v_mask ^ yfv) & above };
            }
            return self;
        } else {
            if ((@popCount(yfv & xfu) & 1) != 0) {
                const below: u32 = (@as(u32, 1) << @as(u5, @intCast(self.k))) - 1;
                return .{ .d = self.d, .k = self.k, .u_mask = (self.u_mask ^ yfu) & below, .v_mask = self.v_mask };
            }
            return self;
        }
    }
};

const Q6A: [6][6]u8 = .{
    .{ 0, 0, 1, 1, 2, 3 },
    .{ 1, 1, 0, 0, 3, 2 },
    .{ 3, 3, 2, 2, 0, 1 },
    .{ 2, 2, 3, 3, 1, 0 },
    .{ 5, 5, 5, 5, 4, 4 },
    .{ 4, 4, 4, 4, 5, 5 },
};

const Q6B: [6][6]u8 = .{
    .{ 0, 0, 1, 1, 2, 3 },
    .{ 1, 1, 0, 0, 3, 2 },
    .{ 3, 3, 2, 2, 1, 0 },
    .{ 2, 2, 3, 3, 0, 1 },
    .{ 5, 5, 5, 5, 4, 4 },
    .{ 4, 4, 4, 4, 5, 5 },
};

fn verifyQd(comptime d: u8) !usize {
    const n: usize = (@as(usize, d) - 1) * (@as(usize, 1) << @as(u5, @intCast(d - 2)));
    var elems: [n]UtElem = undefined;
    var idx: usize = 0;
    var k: u8 = 0;
    while (k < d - 1) : (k += 1) {
        const u_lim: u32 = @as(u32, 1) << @as(u5, @intCast(k));
        const v_lim: u32 = @as(u32, 1) << @as(u5, @intCast(d - 2 - k));
        var u: u32 = 0;
        while (u < u_lim) : (u += 1) {
            var v: u32 = 0;
            while (v < v_lim) : (v += 1) {
                elems[idx] = .{ .d = d, .k = k, .u_mask = u, .v_mask = v << @as(u5, @intCast(k + 2)) };
                idx += 1;
            }
        }
    }
    try std.testing.expectEqual(n, idx);

    var tbl: [n][n]usize = undefined;
    for (0..n) |i| {
        for (0..n) |j| {
            const p = elems[i].op(elems[j]);
            var found: usize = n;
            for (0..n) |m| {
                if (elems[m].eql(p)) {
                    found = m;
                    break;
                }
            }
            try std.testing.expect(found < n);
            tbl[i][j] = found;
        }
    }

    for (0..n) |x| {
        try std.testing.expectEqual(x, tbl[x][x]);
        for (0..n) |y| {
            try std.testing.expectEqual(x, tbl[tbl[x][y]][y]);
            try std.testing.expectEqual(y, tbl[y][tbl[y][x]]);
            if (elems[x].k == elems[y].k) {
                try std.testing.expectEqual(x, tbl[x][y]);
            }
            for (0..n) |z| {
                try std.testing.expectEqual(tbl[tbl[x][y]][z], tbl[tbl[x][z]][tbl[y][z]]);
            }
        }
    }

    // Exact (d-1)-reductivity DP
    var reach: [n][n]bool = undefined;
    for (0..n) |i| for (0..n) |j| {
        reach[i][j] = true;
    };
    for (0..(d - 1)) |_| {
        var next: [n][n]bool = undefined;
        for (0..n) |i| for (0..n) |j| {
            next[i][j] = false;
        };
        for (0..n) |x| {
            for (0..n) |y| {
                if (!reach[x][y]) continue;
                for (0..n) |a| {
                    next[tbl[a][x]][tbl[a][y]] = true;
                }
            }
        }
        reach = next;
    }
    for (0..n) |x| {
        for (0..n) |y| {
            if (reach[x][y]) try std.testing.expectEqual(x, y);
        }
    }
    return n;
}

fn verifyQuadYbeQ3() !void {
    // 4 elements of Q_3 x 4 QuadSectors = 16 states; verify R12 R23 R12 = R23 R12 R23 over all 16^3 = 4096 triples!
    const q3 = [4][4]u8{
        .{ 0, 0, 1, 1 },
        .{ 1, 1, 0, 0 },
        .{ 3, 3, 2, 2 },
        .{ 2, 2, 3, 3 },
    };
    const Pair = struct { x: u8, s: u8 };
    const braid = struct {
        fn run(a: Pair, b: Pair) struct { Pair, Pair } {
            if (a.s == b.s) {
                return .{ b, .{ .x = q3[a.x][b.x], .s = a.s } };
            }
            return .{ b, a };
        }
    }.run;

    for (0..16) |ia| {
        const a: Pair = .{ .x = @intCast(ia & 3), .s = @intCast(ia >> 2) };
        for (0..16) |ib| {
            const b: Pair = .{ .x = @intCast(ib & 3), .s = @intCast(ib >> 2) };
            for (0..16) |ic| {
                const c: Pair = .{ .x = @intCast(ic & 3), .s = @intCast(ic >> 2) };
                // LHS = R12 (R23 (R12 (a, b, c)))
                const l1 = braid(a, b);
                const l2 = braid(l1[1], c);
                const l3 = braid(l1[0], l2[0]);
                const lhs = .{ l3[0], l3[1], l2[1] };
                // RHS = R23 (R12 (R23 (a, b, c)))
                const r1 = braid(b, c);
                const r2 = braid(a, r1[0]);
                const r3 = braid(r2[1], r1[1]);
                const rhs = .{ r2[0], r3[0], r3[1] };
                try std.testing.expectEqual(lhs[0].x, rhs[0].x);
                try std.testing.expectEqual(lhs[0].s, rhs[0].s);
                try std.testing.expectEqual(lhs[1].x, rhs[1].x);
                try std.testing.expectEqual(lhs[1].s, rhs[1].s);
                try std.testing.expectEqual(lhs[2].x, rhs[2].x);
                try std.testing.expectEqual(lhs[2].s, rhs[2].s);
            }
        }
    }
}

test "Q_2 through Q_6 unbounded reductivity and quasi-triviality" {
    try std.testing.expectEqual(@as(usize, 1), try verifyQd(2));
    try std.testing.expectEqual(@as(usize, 4), try verifyQd(3));
    try std.testing.expectEqual(@as(usize, 12), try verifyQd(4));
    try std.testing.expectEqual(@as(usize, 32), try verifyQd(5));
    try std.testing.expectEqual(@as(usize, 80), try verifyQd(6));
}

test "Height-3 twins Q6A vs Q6B exact separation" {
    for (0..6) |x| {
        try std.testing.expectEqual(@as(u8, @intCast(x)), Q6A[x][x]);
        try std.testing.expectEqual(@as(u8, @intCast(x)), Q6B[x][x]);
        for (0..6) |y| {
            try std.testing.expectEqual(@as(u8, @intCast(x)), Q6A[Q6A[x][y]][y]);
            for (0..6) |z| {
                try std.testing.expectEqual(Q6A[Q6A[x][y]][z], Q6A[Q6A[x][z]][Q6A[y][z]]);
                try std.testing.expectEqual(Q6B[Q6B[x][y]][z], Q6B[Q6B[x][z]][Q6B[y][z]]);
            }
        }
    }
    try std.testing.expect(Q6B[Q6B[0][4]][4] != 0);
}

test "Quadirectional 4-sector Q_3 YBE across all 4096 triples" {
    try verifyQuadYbeQ3();
}

pub fn main() !void {
    const s2 = try verifyQd(2);
    const s3 = try verifyQd(3);
    const s4 = try verifyQd(4);
    const s5 = try verifyQd(5);
    const s6 = try verifyQd(6);
    try verifyQuadYbeQ3();
    std.debug.print(
        "{{\"engine\":\"zig-0.17\",\"qd_sizes\":[{d},{d},{d},{d},{d}],\"quad_ybe_triples\":4096,\"all_passed\":true}}\n",
        .{ s2, s3, s4, s5, s6 },
    );
}
