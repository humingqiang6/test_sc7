! Fortran function to calculate the square root
real function my_sqrt(x)
    implicit none
    real, intent(in) :: x
    
    ! Calculate the square root using Newton's method
    real :: guess, new_guess
    integer :: iterations
    
    ! Check if the input is non-negative
    if (x < 0.0) then
        print *, 'Error: Cannot calculate square root of negative number'
        my_sqrt = -1.0  ! Return an error value
        return
    end if
    
    if (x == 0.0) then
        my_sqrt = 0.0
        return
    end if
    
    ! Initial guess
    guess = x / 2.0
    
    ! Newton's method iterations
    do iterations = 1, 20
        new_guess = 0.5 * (guess + x / guess)
        
        ! Check for convergence
        if (abs(new_guess - guess) < 1.0e-7) then
            my_sqrt = new_guess
            return
        end if
        
        guess = new_guess
    end do
    
    ! If not converged, return the best approximation
    my_sqrt = guess
end function my_sqrt

! Example program to test the function
program test_sqrt
    implicit none
    real :: input_val, result
    real, external :: my_sqrt
    
    ! Test with a few values
    input_val = 25.0
    result = my_sqrt(input_val)
    print *, 'Square root of ', input_val, ' is ', result
    
    input_val = 16.0
    result = my_sqrt(input_val)
    print *, 'Square root of ', input_val, ' is ', result
    
    input_val = 2.0
    result = my_sqrt(input_val)
    print *, 'Square root of ', input_val, ' is ', result
end program test_sqrt