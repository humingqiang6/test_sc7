# Function to solve quadratic equations of the form ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Check if 'a' is zero (not a quadratic equation)
    if a == 0
        if b == 0
            if c == 0
                return "Infinite solutions (all x satisfy the equation)"
            else
                return "No solution (inconsistent equation)"
            end
        else
            # Linear equation bx + c = 0
            return [-c / b]
        end
    end
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        # One real solution (repeated root)
        x = -b / (2*a)
        return [x]
    else
        # Two complex solutions
        sqrt_neg_discriminant = sqrt(-discriminant)
        real_part = -b / (2*a)
        imag_part = sqrt_neg_discriminant / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return [x1, x2]
    end
end

# Example usage:
# println(solve_quadratic(1, -5, 6))  # Should return [3.0, 2.0]
# println(solve_quadratic(1, 0, 1))   # Should return complex solutions
# println(solve_quadratic(1, -2, 1))  # Should return [1.0] (repeated root)