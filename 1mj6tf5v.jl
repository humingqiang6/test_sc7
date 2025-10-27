# 创建一个矩阵并进行转置操作
println("创建一个3x3矩阵并进行转置操作")

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("转置后的矩阵:")
println(transposed_matrix)

# 创建另一个随机矩阵进行演示
println("\n创建一个2x4随机矩阵并进行转置操作")
random_matrix = rand(1:10, 2, 4)
println("原始矩阵:")
println(random_matrix)

# 使用 ' 进行转置操作 (这是Julia中转置的另一种方式)
transposed_random = random_matrix'

println("转置后的矩阵:")
println(transposed_random)