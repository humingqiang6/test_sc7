const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var seed: u64 = @bitCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var random = prng.random();
    
    var filename: [16]u8 = undefined;
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&filename) |*byte| {
        byte.* = chars[random.uintAtMost(usize, chars.len - 1)];
    }
    
    // Добавляем расширение к файлу
    var file_with_ext = std.ArrayList(u8).init(std.heap.page_allocator);
    defer file_with_ext.deinit();
    try file_with_ext.appendSlice(&filename);
    try file_with_ext.appendSlice(".txt");
    
    const file = try std.fs.cwd().createFile(file_with_ext.items, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point coordinates:\n");
    try file.print("x: {d}\n", .{point.x});
    try file.print("y: {d}\n", .{point.y});
    
    std.debug.print("Point data saved to file: {s}\n", .{file_with_ext.items});
}