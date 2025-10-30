// Función que devuelve el máximo de dos números
fn max(a: i32, b: i32) i32 {
    return if (a > b) a else b;
}

// Ejemplo de uso
pub fn main() void {
    const resultado = max(5, 3);
    std.debug.print("El máximo es: {}\n", .{resultado});
}

const std = @import("std");