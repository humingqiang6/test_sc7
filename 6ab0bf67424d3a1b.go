package main

import (
	"fmt"
)

func main() {
	// Crear un slice vacío
	slice := []int{}

	// Agregar elementos al slice
	slice = append(slice, 1)
	slice = append(slice, 2)
	slice = append(slice, 3)

	// Imprimir el slice resultante
	fmt.Println("Slice resultante:", slice)
}