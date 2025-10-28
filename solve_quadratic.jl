function solve_quadratic(a, b, c)
    """
    Решает квадратное уравнение вида ax^2 + bx + c = 0
    Возвращает кортеж из двух корней (x1, x2), которые могут быть комплексными
    """
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    # Вычисляем корни
    sqrt_discriminant = sqrt(complex(discriminant))  # Используем complex(), чтобы обработать отрицательный дискриминант
    x1 = (-b + sqrt_discriminant) / (2*a)
    x2 = (-b - sqrt_discriminant) / (2*a)
    
    return (x1, x2)
end

# Пример использования:
# a = 1; b = -5; c = 6  # для уравнения x^2 - 5x + 6 = 0
# roots = solve_quadratic(a, b, c)
# println("Корни уравнения: ", roots)