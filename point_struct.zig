// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    z: f64 = 0.0,  // по умолчанию z = 0.0
};

// Функция для создания новой точки
fn createPoint(x: f64, y: f64, z: f64) Point {
    return Point{ .x = x, .y = y, .z = z };
}

// Функция для вывода информации о точке
fn printPoint(point: Point) void {
    std.debug.print("Point({d}, {d}, {d})\n", .{ point.x, point.y, point.z });
}

const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 4.2, .z = 1.8 };
    
    // Выводим информацию о точке
    printPoint(point);
    
    // Создаем точку с помощью функции
    var point2 = createPoint(10.0, 20.0, 30.0);
    printPoint(point2);
    
    // Сохраняем точку в файл
    const file = std.fs.cwd().createFile("random_point_data.zig", .{}) catch |err| {
        print("Error creating file: {}\n", .{err});
        return;
    };
    defer file.close();
    
    // Записываем данные точки в файл
    file.writeAll("Point Data:\n") catch |err| {
        print("Error writing to file: {}\n", .{err});
        return;
    };
    
    // Форматируем и записываем координаты точки
    const output = try std.fmt.allocPrint(std.heap.page_allocator, 
        "x: {d}\ny: {d}\nz: {d}\n", 
        .{ point.x, point.y, point.z });
    defer std.heap.page_allocator.free(output);
    
    file.writeAll(output) catch |err| {
        print("Error writing to file: {}\n", .{err});
        return;
    };
    
    print("Point data saved to file.\n", .{});
}