program leer_guardar_aleatorio
    implicit none
    character(len=100) :: entrada_nombre = 'datos_entrada.txt'
    character(len=100) :: salida_nombre
    integer :: entrada_unit = 10
    integer :: salida_unit = 20
    character(len=1000) :: linea
    integer :: i, ios
    real :: r
    integer, parameter :: nombre_long = 12
    character(len=1) :: caracteres(62) = [ &
        ('a', i=1,26), ('A', i=1,26), ('0', i=1,10)]
    
    ! Inicializar la semilla para números aleatorios
    call random_seed()
    
    ! Definir caracteres posibles para el nombre aleatorio
    do i = 1, 26
        caracteres(i) = char(ichar('a') + i - 1)
    end do
    do i = 27, 52
        caracteres(i) = char(ichar('A') + i - 27)
    end do
    do i = 53, 62
        caracteres(i) = char(ichar('0') + i - 53)
    end do
    
    ! Generar nombre aleatorio para el archivo de salida
    write(*,*) 'Generando nombre aleatorio para el archivo de salida...'
    salida_nombre = 'archivo_'
    do i = 8, nombre_long
        call random_number(r)
        salida_nombre(i:i) = caracteres(int(r * 62) + 1)
    end do
    salida_nombre(nombre_long+1:) = '.txt'
    
    write(*,*) 'Nombre del archivo de entrada: ', trim(entrada_nombre)
    write(*,*) 'Nombre del archivo de salida: ', trim(salida_nombre)
    
    ! Abrir archivo de entrada
    open(unit=entrada_unit, file=trim(entrada_nombre), status='old', iostat=ios)
    if (ios /= 0) then
        write(*,*) 'Error: No se pudo abrir el archivo de entrada: ', trim(entrada_nombre)
        stop
    end if
    
    ! Abrir archivo de salida
    open(unit=salida_unit, file=trim(salida_nombre), status='replace', iostat=ios)
    if (ios /= 0) then
        write(*,*) 'Error: No se pudo crear el archivo de salida: ', trim(salida_nombre)
        close(entrada_unit)
        stop
    end if
    
    ! Leer y escribir línea por línea
    write(*,*) 'Leyendo y escribiendo datos...'
    do
        read(entrada_unit, '(A)', iostat=ios) linea
        if (ios /= 0) exit  ! Fin del archivo o error
        write(salida_unit, '(A)') trim(linea)
    end do
    
    ! Cerrar archivos
    close(entrada_unit)
    close(salida_unit)
    
    write(*,*) 'Proceso completado. Datos copiados a: ', trim(salida_nombre)

end program leer_guardar_aleatorio