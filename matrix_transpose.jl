# 创建一个矩阵并执行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 执行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 也可以使用 ' 来执行转置操作
transposed_matrix_alt = matrix'

println("\n使用 ' 操作符转置后的矩阵:")
println(transposed_matrix_alt)

# 创建一个随机矩阵并转置
random_matrix = rand(3, 4)
println("\n随机矩阵 (3x4):")
println(random_matrix)

random_transposed = transpose(random_matrix)
println("\n转置后的随机矩阵 (4x3):")
println(random_transposed)