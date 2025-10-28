// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Функция для создания экземпляра точки
pub fn createPoint(x: f32, y: f32) Point {
    return Point{ .x = x, .y = y };
}

// Функция для вывода информации о точке
pub fn printPoint(point: Point) void {
    std.debug.print("Point: x = {}, y = {}\n", .{point.x, point.y});
}

const std = @import("std");