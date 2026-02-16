const std = @import("std");
const zigfire = @import("zigfire");

pub fn main() !void {
    try zigfire.print_version();
}
