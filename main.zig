// Импортируем структуру Point из другого файла
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point: x = {}, y = {}\n", .{self.x, self.y});
    }
};

pub fn main() !void {
    // Создаем точку
    const myPoint = Point{ .x = 10.5, .y = 20.3 };
    
    // Выводим информацию о точке
    myPoint.print();
    
    // Сохраняем информацию о точке в файл со случайным именем
    const randomFileName = "point_data_abc123xyz.txt"; // В реальной ситуации имя генерировалось бы случайно
    const file = try std.fs.cwd().createFile(randomFileName, .{});
    defer file.close();
    
    try file.writeAll("Point coordinates:\n");
    try file.print("x: {d}\ny: {d}\n", .{myPoint.x, myPoint.y});
}

const std = @import("std");