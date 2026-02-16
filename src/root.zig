const std = @import("std");
const c = @cImport({
    @cInclude("arrayfire.h");
});

pub fn print_version() !void {
    var major: c_int = 0;
    var minor: c_int = 0;
    var patch: c_int = 0;

    _ = c.af_get_version(&major, &minor, &patch);

    std.debug.print("ArrayFire v{d}.{d}.{d}\n", .{ major, minor, patch });
}
