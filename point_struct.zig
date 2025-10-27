const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;
const Random = std.Random;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры Point
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var file_name_buffer: [32]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_data_{}.txt", .{std.time.milliTimestamp()});
    
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Point coordinates:\nx: {}\ny: {}", .{ point.x, point.y }));
    
    print("Point data saved to {s}\n", .{file_name});
}