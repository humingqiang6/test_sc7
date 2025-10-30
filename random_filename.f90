program read_write_random
    implicit none
    integer, parameter :: max_len = 256
    character(len=max_len) :: input_file, output_file, record
    integer :: input_unit, output_unit, io_status, i
    character(len=1), parameter, dimension(62) :: chars = [ &
        ('a', i=97,122), ('A', i=65,90), ('0', i=48,57)]
    integer :: seed_size
    integer, allocatable :: seed(:)
    real :: rand_val
    integer :: char_index
    
    ! Get input filename from user
    write(*,*) 'Enter input filename:'
    read(*,'(A)') input_file
    
    ! Open input file
    open(newunit=input_unit, file=trim(input_file), status='old', iostat=io_status)
    if (io_status /= 0) then
        write(*,*) 'Error: Could not open input file ', trim(input_file)
        stop
    end if
    
    ! Generate random filename
    call random_seed(size=seed_size)
    allocate(seed(seed_size))
    call system_clock(count=seed(1))
    call random_seed(put=seed)
    
    output_file = 'output_'
    do i = 1, 8  ! Add 8 random characters
        call random_number(rand_val)
        char_index = int(rand_val * size(chars)) + 1
        if (char_index > size(chars)) char_index = size(chars)
        output_file = trim(output_file) // chars(char_index)
    end do
    output_file = trim(output_file) // '.txt'
    
    write(*,*) 'Writing to: ', trim(output_file)
    
    ! Open output file
    open(newunit=output_unit, file=trim(output_file), status='replace', iostat=io_status)
    if (io_status /= 0) then
        write(*,*) 'Error: Could not create output file ', trim(output_file)
        close(input_unit)
        stop
    end if
    
    ! Copy data from input to output
    do
        read(input_unit, '(A)', iostat=io_status) record
        if (io_status /= 0) exit
        write(output_unit, '(A)') trim(record)
    end do
    
    ! Close files
    close(input_unit)
    close(output_unit)
    
    write(*,*) 'Data copied successfully to ', trim(output_file)
    
end program read_write_random