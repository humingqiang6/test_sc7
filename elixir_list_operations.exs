# Crear una lista de ejemplo
lista_original = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Filtrar los números pares
lista_filtrada = Enum.filter(lista_original, fn x -> rem(x, 2) == 0 end)

# Mapear para elevar al cuadrado los números filtrados
lista_mapeada = Enum.map(lista_filtrada, fn x -> x * x end)

# Mostrar los resultados
IO.puts("Lista original: #{inspect(lista_original)}")
IO.puts("Lista filtrada (números pares): #{inspect(lista_filtrada)}")
IO.puts("Lista mapeada (cuadrados de números pares): #{inspect(lista_mapeada)}")